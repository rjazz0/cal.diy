#!/usr/bin/env node
/**
 * One-off converter used to turn the upstream PostgreSQL Prisma schema into a
 * MySQL / MariaDB schema that runs on Hostinger web & cloud hosting.
 *
 * Usage: node scripts/hostinger/convert-schema-to-mysql.js packages/prisma/schema.prisma
 *
 * Kept in the repo so the conversion can be re-applied when merging upstream.
 * Rules:
 *  - provider "postgresql" -> "mysql"
 *  - @db.Uuid -> @db.Char(36)
 *  - scalar / enum lists (String[], Enum[]) -> Json (MySQL has no array columns)
 *  - non-indexed String columns -> @db.Text (Postgres `text` has no length limit,
 *    MySQL's default VARCHAR(191) would truncate/error on long values)
 *  - indexed String columns keep VARCHAR(191) unless listed in LONG_INDEXED
 *  - Postgres-only views / trigger-maintained tables that cal.diy never reads are removed
 */
const fs = require("fs");

const file = process.argv[2];
let schema = fs.readFileSync(file, "utf8");

// Indexed columns that can legitimately hold long values.
const LONG_INDEXED = {
  "AccessToken.secret": "@db.VarChar(700)",
  "RefreshToken.secret": "@db.VarChar(700)",
  "Webhook.subscriberUrl": "@db.VarChar(512)",
  "CalendarCache.key": "@db.VarChar(512)",
  "CalendarCacheEvent.iCalUID": "@db.VarChar(512)",
  "CalendarCacheEvent.externalId": "@db.VarChar(512)",
  "SelectedCalendar.externalId": "@db.VarChar(512)",
};
// Indexed columns that hold arbitrary text: TEXT + prefix index.
const TEXT_PREFIX_INDEXED = {
  "NotificationsSubscriptions.subscription": 191,
  "SelectedCalendar.error": 100,
};
const REMOVED_BLOCKS = ["BookingTimeStatus", "BookingDenormalized", "BookingTimeStatusDenormalized"];

schema = schema.replace(/provider\s+=\s+"postgresql"/, 'provider  = "mysql"');
// Hostinger has no connection pooler in front of MySQL, so a separate direct URL is not needed.
schema = schema.replace(/\n\s*directUrl\s*=\s*env\("DATABASE_DIRECT_URL"\)/, "");
// `views` preview feature is no longer needed once the Postgres views are gone.
schema = schema.replace(/\n\s*previewFeatures\s*=\s*\["views"\]/, "");
// Types the JSON columns that replace Postgres list columns (see `/// ![...]` below).
schema = schema.replace(
  /(generator client \{[^}]*\}\n)/,
  // allowAny = true: fields without a `/// ![...]` annotation keep Prisma's JsonValue type
  `$1\ngenerator json {\n  provider = "prisma-json-types-generator"\n  allowAny = true\n}\n`
);

const enumNames = [...schema.matchAll(/^enum (\w+)/gm)].map((m) => m[1]);
const listTypes = new Set(["String", "Int", "BigInt", "Boolean", "DateTime", "Float", "Decimal", ...enumNames]);

const blocks = schema.split(/\n(?=(?:model|view|enum|generator|datasource) )/);
const out = [];
for (let block of blocks) {
  const header = block.match(/^(model|view) (\w+)/);
  if (!header) {
    out.push(block);
    continue;
  }
  const name = header[2];
  if (REMOVED_BLOCKS.includes(name)) continue;

  const indexed = new Set();
  for (const m of block.matchAll(/@@(?:id|unique|index)\(\s*(?:fields:\s*)?\[([^\]]*)\]/g))
    m[1].split(",").forEach((x) => indexed.add(x.trim().replace(/\(.*$/, "")));
  for (const m of block.matchAll(/fields:\s*\[([^\]]*)\]/g))
    m[1].split(",").forEach((x) => indexed.add(x.trim()));

  const lines = block.split("\n").map((line) => {
    line = line.replace(/@db\.Uuid\b/, "@db.Char(36)");

    // Scalar / enum lists -> Json arrays. `/// ![...]` is read by prisma-json-types-generator so the
    // generated client keeps the list type (e.g. number[]) instead of JsonValue.
    const list = line.match(/^(\s+)(\w+)(\s+)(\w+)\[\](.*)$/);
    if (list && listTypes.has(list[4])) {
      const [, indent, field, gap, type, rest] = list;
      const tsType = { String: "string", Int: "number", BigInt: "bigint", Boolean: "boolean", Float: "number" }[type];
      const elementType = tsType || (enumNames.includes(type) ? `import("../enums").${type}` : "string");
      const attrs = rest.replace(/\s*\/\/.*$/, "").trim();
      return `${indent}/// ![${elementType}[]]\n${indent}${field}${gap}Json @default("[]")${attrs ? ` ${attrs}` : ""} // ${type}[] stored as a JSON array (MySQL has no array columns)`;
    }

    const str = line.match(/^(\s+)(\w+)(\s+)String(\??)(\s.*)?$/);
    if (!str) return line;
    const field = str[2];
    const key = `${name}.${field}`;
    let rest = str[5] || "";
    if (/@db\./.test(rest)) return line;
    const commentIdx = rest.indexOf("//");
    const attrs = commentIdx >= 0 ? rest.slice(0, commentIdx) : rest;
    const comment = commentIdx >= 0 ? " " + rest.slice(commentIdx) : "";
    const base = `${str[1]}${field}${str[3]}String${str[4]}${attrs.trimEnd()}`;

    if (LONG_INDEXED[key]) return `${base} ${LONG_INDEXED[key]}${comment}`;
    if (TEXT_PREFIX_INDEXED[key]) return `${base} @db.Text${comment}`;
    const isIndexed = indexed.has(field) || /@id\b|@unique\b/.test(attrs);
    if (isIndexed) return line;
    // MySQL (unlike MariaDB) rejects literal defaults on TEXT columns; short defaulted values stay VARCHAR.
    if (/@default/.test(attrs)) return `${base} @db.VarChar(255)${comment}`;
    return `${base} @db.Text${comment}`;
  });
  block = lines.join("\n");

  // Prefix lengths for TEXT columns used in indexes
  for (const [key, len] of Object.entries(TEXT_PREFIX_INDEXED)) {
    const [model, field] = key.split(".");
    if (model !== name) continue;
    block = block.replace(/@@(index|unique)\(\[([^\]]*)\]/g, (all, kind, fields) => {
      const updated = fields
        .split(",")
        .map((f) => (f.trim() === field ? `${field}(length: ${len})` : f.trim()))
        .join(", ");
      return `@@${kind}([${updated}]`;
    });
  }
  out.push(block);
}

fs.writeFileSync(file, out.join("\n"));
console.log("Converted", file);
