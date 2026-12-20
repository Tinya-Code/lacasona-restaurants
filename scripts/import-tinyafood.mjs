#!/usr/bin/env node
/**
 * Import the legacy phpMyAdmin dump into the create-digital-menu v2 fixtures.
 *
 * Source : lacaltnh_tinyaFood.sql  (MySQL/MariaDB, schema v1 — int PKs,
 *          `price_ranges`/`product_prices` as side tables, `restaurants.settings`
 *          as an escaped JSON blob)
 * Target : src/data/api/{menu,settings,combos,promotions,gallery,flyers}.json
 *
 * The SQL is NOT shipped as-is: only information the v2 contract can express is
 * carried over. Mapping decisions (v1 → v2):
 *
 * | v1 table / column            | v2 fixture / field              |
 * |------------------------------|---------------------------------|
 * | restaurants (row + settings) | settings.json (flat + business_hours) |
 * | categories (is_active = 1)   | menu.json → blocks[].categories[] |
 * | products (is_active = 1)     | menu.json → categories[].products[] |
 * | price_ranges                 | product.price_range (embedded, min/max computed) |
 * | combos (is_active = 1)       | combos.json                      |
 * | product_prices (PROMOTION)   | promotions.json                  |
 * | gallery                      | gallery.json                     |
 * | banners (is_active = 1)      | flyers.json                      |
 *
 * Deliberate omissions — v1 data the v2 contract has no home for:
 *   - `users`            → no auth in a static storefront.
 *   - inactive rows      → `is_active = 0` categories/products are dropped.
 *   - `product_prices` whose product is inactive → the promo would advertise a
 *     dish that is not on the menu (v1 row 16 → product 36 "Broaster Mostro").
 *   - integer/UUID PKs   → replaced by slug ids; the SQL keys are never copied.
 *
 * Cloudinary URLs are copied verbatim — they are the only asset host the
 * restaurant actually owns.
 *
 * Usage: node scripts/import-tinyafood.mjs [--dry-run]
 */

import { readFileSync, writeFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
const SQL_PATH = join(ROOT, 'lacaltnh_tinyaFood.sql');
const API_DIR = join(ROOT, 'src/data/api');

const MENU_ROUTE = '/menu-la-casona-manchay';
const PLACEHOLDER_IMAGE = '/placeholder.svg';

/** Kept from the previous fixture: the dump ships `0,0` for geo (no coords). */
const FALLBACK_GEO = { lat: -12.0464, lng: -77.0428 };

const PAYMENT_METHODS = { cash: 'efectivo', card: 'tarjeta', plin: 'plin', yape: 'yape' };

// ---------------------------------------------------------------------------
// SQL parsing
// ---------------------------------------------------------------------------

/** MySQL string literal → JS string (`\'`, `\"`, `\\`, `\n`, `''`). */
function unescapeSql(raw) {
  let out = '';
  for (let i = 0; i < raw.length; i++) {
    const c = raw[i];
    if (c !== '\\') {
      out += c;
      continue;
    }
    const next = raw[++i];
    if (next === 'n') out += '\n';
    else if (next === 't') out += '\t';
    else if (next === 'r') out += '\r';
    else if (next === '0') out += '\0';
    else out += next ?? '';
  }
  return out;
}

function splitFields(tuple) {
  const fields = [];
  let cur = '';
  let inStr = false;
  for (let i = 0; i < tuple.length; i++) {
    const c = tuple[i];
    if (inStr) {
      if (c === '\\') {
        cur += c + (tuple[++i] ?? '');
        continue;
      }
      if (c === "'") {
        if (tuple[i + 1] === "'") {
          cur += "''";
          i++;
          continue;
        }
        inStr = false;
      }
      cur += c;
      continue;
    }
    if (c === "'") {
      inStr = true;
      cur += c;
      continue;
    }
    if (c === ',') {
      fields.push(cur.trim());
      cur = '';
      continue;
    }
    cur += c;
  }
  if (cur.trim()) fields.push(cur.trim());
  return fields;
}

function splitTuples(values) {
  const tuples = [];
  let depth = 0;
  let inStr = false;
  let cur = '';
  for (let i = 0; i < values.length; i++) {
    const c = values[i];
    if (inStr) {
      if (c === '\\') {
        cur += c + (values[++i] ?? '');
        continue;
      }
      if (c === "'") {
        if (values[i + 1] === "'") {
          cur += "''";
          i++;
          continue;
        }
        inStr = false;
      }
      cur += c;
      continue;
    }
    if (c === "'") {
      inStr = true;
      cur += c;
      continue;
    }
    if (c === '(') {
      depth++;
      if (depth === 1) {
        cur = '';
        continue;
      }
    }
    if (c === ')') {
      depth--;
      if (depth === 0) {
        tuples.push(cur);
        continue;
      }
    }
    if (depth >= 1) cur += c;
  }
  return tuples;
}

function toValue(raw) {
  const v = raw.trim();
  if (v.toUpperCase() === 'NULL') return null;
  if (v.startsWith("'") && v.endsWith("'")) return unescapeSql(v.slice(1, -1));
  const n = Number(v);
  return Number.isNaN(n) ? v : n;
}

/** `INSERT INTO \`t\` (\`a\`,\`b\`) VALUES (...), (...);` → `Map<table, row[]>`. */
function parseInserts(sql) {
  const tables = new Map();
  const re = /INSERT INTO `(\w+)` \(([^)]*)\) VALUES\s+([\s\S]*?);\s*(?=\n|$)/g;
  let match;
  while ((match = re.exec(sql)) !== null) {
    const [, table, colList, values] = match;
    const columns = colList.split(',').map((c) => c.trim().replace(/`/g, ''));
    const rows = splitTuples(values).map((tuple) => {
      const fields = splitFields(tuple);
      const row = {};
      columns.forEach((col, i) => {
        row[col] = toValue(fields[i] ?? 'NULL');
      });
      return row;
    });
    tables.set(table, [...(tables.get(table) ?? []), ...rows]);
  }
  return tables;
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

const slugify = (s) =>
  String(s)
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '');

/** "1/2 jarra" → "1/2 Jarra", "jarra" → "Jarra". */
const titleCase = (s) =>
  String(s)
    .split(' ')
    .map((w) => (/[a-záéíóúñ]/i.test(w) ? w[0].toUpperCase() + w.slice(1) : w))
    .join(' ');

const plural = (s) => {
  const lower = s.toLowerCase();
  if (lower === 'unidad') return 'Unidades';
  if (lower.endsWith('s')) return s;
  return `${s}s`;
};

const isTruthyFlag = (v) => v === 1 || v === '1' || v === true;
const num = (v) => Number(v ?? 0);

const writeJson = (name, data, dryRun) => {
  const body = `${JSON.stringify(data, null, 2)}\n`;
  if (dryRun) {
    console.log(`[dry] ${name}: ${body.split('\n').length} lines`);
    return;
  }
  writeFileSync(join(API_DIR, name), body, 'utf8');
  console.log(`wrote src/data/api/${name}`);
};

// ---------------------------------------------------------------------------
// Import
// ---------------------------------------------------------------------------

function build(sql, dryRun) {
  const t = parseInserts(sql);
  const needs = ['restaurants', 'categories', 'products', 'price_ranges', 'combos', 'product_prices', 'gallery', 'banners'];
  for (const name of needs) {
    if (!t.has(name)) throw new Error(`missing INSERT for table \`${name}\``);
  }

  // --- categories (inactive seed rows are dropped) ------------------------
  const activeCategories = t.get('categories').filter((c) => isTruthyFlag(c.is_active));
  const categoryId = new Map(); // v1 uuid → v2 slug id
  const categoryOut = new Map(); // v2 id → category object
  for (const c of activeCategories) {
    const id = `cat-${slugify(c.name)}`;
    if (categoryId.has(c.id)) continue;
    categoryId.set(c.id, id);
    categoryOut.set(id, {
      id,
      name: c.name,
      description: c.description ?? '',
      block_id: c.block_id,
      products: [],
    });
  }

  // --- price ranges → per-product ladders ---------------------------------
  const rangesByProduct = new Map();
  for (const r of t.get('price_ranges')) {
    const list = rangesByProduct.get(r.product_id) ?? [];
    list.push(r);
    rangesByProduct.set(r.product_id, list);
  }

  // --- products ------------------------------------------------------------
  const activeProducts = t.get('products').filter((p) => isTruthyFlag(p.is_active));
  const productById = new Map();
  const usedSlugs = new Set();

  for (const p of activeProducts) {
    const catId = categoryId.get(p.category_id);
    if (!catId) {
      console.warn(`  skip "${p.name}": category ${p.category_id} is inactive/unknown`);
      continue;
    }

    let slug = `p-${slugify(p.name)}`;
    while (usedSlugs.has(slug)) slug += '-2';
    usedSlugs.add(slug);

    const rawRanges = (rangesByProduct.get(p.id) ?? []).slice().sort((a, b) => num(a.price) - num(b.price));
    let priceRange = null;
    let price = num(p.price);

    if (rawRanges.length > 0) {
      const entries = rawRanges.map((r) => {
        const entry = { qty: num(r.quantity), price: num(r.price) };
        if (r.bonus != null && r.bonus !== '') entry.bonus = r.bonus;
        return entry;
      });

      // `entry.label` wins over unit wording (see utils/entry-label.ts). The
      // v1 `unit` only has to become a label when `qty` cannot tell the
      // entries apart (every jarra row ships `quantity = 1`).
      const distinctQty = new Set(entries.map((e) => e.qty)).size > 1;
      const unit = rawRanges[0].unit ? titleCase(rawRanges[0].unit) : null;

      if (!distinctQty && entries.length > 1 && unit) {
        entries.forEach((e, i) => {
          e.label = titleCase(rawRanges[i].unit);
        });
      } else if (unit) {
        priceRange = { units_label: { one: unit, other: plural(unit) } };
      }

      const prices = entries.map((e) => e.price);
      priceRange = {
        id: `pr-${slug.slice(2)}`,
        ...(priceRange ?? {}),
        entries,
        min_price: Math.min(...prices),
        max_price: Math.max(...prices),
      };
      // v1 stores `price = 0` for every ranged product; v2 wants the floor.
      if (price <= 0) price = priceRange.min_price;
    }

    const product = {
      id: slug,
      name: p.name,
      description: p.description ?? '',
      image: {
        url: p.image_url || PLACEHOLDER_IMAGE,
        alt: p.name,
      },
      price,
      price_range: priceRange,
      qty_label: null,
      is_recommended: isTruthyFlag(p.is_recommended),
      is_hidden: false,
      category_id: catId,
    };

    productById.set(p.id, product);
    categoryOut.get(catId).products.push(product);
  }

  // --- menu blocks (block-1 … block-7, only the ones with live categories) -
  const blockOrder = [...new Set(activeCategories.map((c) => c.block_id))].sort((a, b) =>
    a.localeCompare(b, undefined, { numeric: true }),
  );
  const menu = {
    data: {
      blocks: blockOrder.map((blockId) => ({
        id: blockId,
        categories: [...categoryOut.values()].filter((c) => c.block_id === blockId),
      })),
    },
  };

  // --- combos --------------------------------------------------------------
  const combos = {
    data: t
      .get('combos')
      .filter((c) => isTruthyFlag(c.is_active))
      .map((c) => ({
        id: `combo-${slugify(c.name)}`,
        name: c.name,
        description: c.description ?? '',
        image: { url: c.image_url || PLACEHOLDER_IMAGE, alt: c.name },
        price: num(c.price),
        price_before: null,
      })),
  };

  // --- promotions (product_prices → v2 offers) -----------------------------
  const promotions = { data: [] };
  for (const pp of t.get('product_prices')) {
    if (pp.rule_type !== 'PROMOTION') continue;
    const product = productById.get(pp.product_id);
    if (!product) {
      console.warn(`  skip promo "${pp.name}": its product is not on the menu`);
      continue;
    }
    const base = product.price_range ? product.price_range.min_price : product.price;
    promotions.data.push({
      id: `promo-${slugify(pp.name)}`,
      name: pp.name,
      description: pp.description ?? '',
      image: { url: product.image.url, alt: pp.name },
      price: num(pp.price),
      price_before: base > num(pp.price) ? base : null,
      valid_until: pp.end_datetime ? String(pp.end_datetime).slice(0, 10) : null,
    });
  }

  // --- gallery (v1 has no category: group by title) ------------------------
  const gallery = {
    data: t.get('gallery').map((g, index) => ({
      id: `gal-${slugify(g.title)}-${index + 1}`,
      title: g.title,
      category: g.title.toLowerCase().includes('casona') ? 'La Casona' : titleCase(g.title),
      type: 'image',
      url: g.image_url,
      alt: g.title,
      description: g.description ?? '',
    })),
  };

  // --- flyers (v1 banners → delayed promo modal) ---------------------------
  const flyers = {
    enabled: true,
    delay_seconds: 3,
    show_once_per_session: true,
    items: t
      .get('banners')
      .filter((b) => isTruthyFlag(b.is_active))
      .map((b) => ({
        id: `flyer-${slugify(b.title)}`,
        title: b.title.trim(),
        image: b.image_url,
        link: MENU_ROUTE,
        alt: b.title.trim(),
      })),
  };

  // --- settings (restaurants row + its settings JSON blob) -----------------
  const restaurant = t.get('restaurants')[0];
  const legacy = JSON.parse(restaurant.settings);
  const legacyBusiness = legacy.business_config?.business_hours ?? {};
  const legacyWhatsapp = legacy.whatsapp_config ?? {};
  const legacyOrder = legacy.order_config ?? {};
  const legacySocial = legacy.business_config?.social_media ?? {};

  const businessHours = {};
  const DAY_NAME = { mon: 'monday', tue: 'tuesday', wed: 'wednesday', thu: 'thursday', fri: 'friday', sat: 'saturday', sun: 'sunday' };
  for (const [key, dayKey] of Object.entries(DAY_NAME)) {
    const d = legacyBusiness[dayKey];
    if (!d) continue;
    businessHours[key] = { isOpen: Boolean(d.isOpen), open: d.open, close: d.close };
  }

  const address = String(restaurant.address ?? '').replace('Plaza civica', 'Plaza Cívica');
  const firstGalleryImage = gallery.data[0]?.url ?? null;

  const settings = {
    data: {
      name: 'La Casona Manchay',
      language: 'es',
      phone: restaurant.phone ?? '',
      address,
      // v1 ships `0,0`; coordinates were never captured. Kept from the
      // previous fixture until the real ones are provided.
      geo: FALLBACK_GEO,
      whatsapp: {
        message_template: legacyWhatsapp.message_template ?? 'Hola, quisiera hacer un pedido: ',
        contacts: [
          {
            id: 'pedidos',
            label: 'Pedidos',
            country_code: '51',
            number: String(restaurant.phone ?? '').replace(/^\+51/, ''),
            description: 'Atención y pedidos por delivery',
            role: 'orders',
            is_primary: true,
            enabled: true,
            message_template: null,
          },
        ],
      },
      timezone: legacy.business_config?.timezone ?? 'America/Lima',
      currency: legacy.currency ?? 'PEN',
      delivery: {
        enabled: Boolean(legacyOrder.delivery_enabled),
        fee: num(legacyOrder.delivery_fee),
        zones: [],
        // fee 0 + charge true = free delivery (never "no delivery").
        charge_delivery: Boolean(legacyOrder.delivery_enabled),
      },
      payment_methods: (legacyOrder.payment_methods ?? []).map((m) => PAYMENT_METHODS[m] ?? m),
      max_order_quantity: num(legacyOrder.max_order_quantity) || 10,
      social_media: {
        tiktok: legacySocial.tiktok ?? null,
        facebook: legacySocial.facebook ?? null,
        instagram: legacySocial.instagram ?? null,
        google_maps: null,
      },
      google_maps: `https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(address)}`,
      strict_schedule: true,
      business_hours: businessHours,
      tags: [],
      seo: {
        site_name: 'La Casona Manchay',
        title: 'La Casona Manchay',
        description:
          'Pollería en Manchay: pollos a la brasa, combos, alitas, chifa y cocteles. Pide por WhatsApp.',
        keywords: ['pollería manchay', 'pollo a la brasa', 'delivery manchay', 'carta digital'],
        og_image: firstGalleryImage,
        locale: 'es_PE',
      },
    },
  };

  // --- report --------------------------------------------------------------
  const counts = {
    categorias: menu.data.blocks.reduce((n, b) => n + b.categories.length, 0),
    bloques: menu.data.blocks.length,
    productos: menu.data.blocks.reduce((n, b) => n + b.categories.reduce((m, c) => m + c.products.length, 0), 0),
    combos: combos.data.length,
    promociones: promotions.data.length,
    galeria: gallery.data.length,
    flyers: flyers.items.length,
  };
  console.log('import:', JSON.stringify(counts));

  writeJson('menu.json', menu, dryRun);
  writeJson('settings.json', settings, dryRun);
  writeJson('combos.json', combos, dryRun);
  writeJson('promotions.json', promotions, dryRun);
  writeJson('gallery.json', gallery, dryRun);
  writeJson('flyers.json', flyers, dryRun);
}

const dryRun = process.argv.includes('--dry-run');
build(readFileSync(SQL_PATH, 'utf8'), dryRun);
