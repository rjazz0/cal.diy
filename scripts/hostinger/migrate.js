#!/usr/bin/env node
/**
 * Minimal `prisma migrate deploy` replacement for shared hosting.
 *
 * The Prisma CLI needs a native schema-engine binary that must match the host's OS/OpenSSL,
 * which is not guaranteed on Hostinger's managed Node.js runtime. This applies the SQL files in
 * prisma/migrations with the pure-JS `mariadb` driver and records them in `_prisma_migrations`
 * exactly like Prisma does (same table, same sha256 checksum), so the regular
 * `prisma migrate deploy` keeps working against the same database later.
 *
 * Usage: DATABASE_URL=mysql://user:pass@127.0.0.1:3306/db node migrate.js [migrationsDir]
 */
const crypto = require("node:crypto");
const fs = require("node:fs");
const path = require("node:path");

const mariadb = require("mariadb");

const migrationsDir = path.resolve(process.argv[2] || path.join(__dirname, "prisma", "migrations"));

function connectionOptions() {
  const url = new URL(process.env.DATABASE_URL || "");
  if (!["mysql:", "mariadb:"].includes(url.protocol)) {
    throw new Error("DATABASE_URL must be a mysql:// URL");
  }
  return {
    host: url.hostname || "127.0.0.1",
    port: url.port ? Number(url.port) : 3306,
    user: decodeURIComponent(url.username),
    password: decodeURIComponent(url.password),
    database: decodeURIComponent(url.pathname.replace(/^\//, "")),
    multipleStatements: true,
    allowPublicKeyRetrieval: true,
  };
}

async function main() {
  const conn = await mariadb.createConnection(connectionOptions());
  try {
    await conn.query(`CREATE TABLE IF NOT EXISTS \`_prisma_migrations\` (
      \`id\` VARCHAR(36) NOT NULL,
      \`checksum\` VARCHAR(64) NOT NULL,
      \`finished_at\` DATETIME(3) NULL,
      \`migration_name\` VARCHAR(255) NOT NULL,
      \`logs\` TEXT NULL,
      \`rolled_back_at\` DATETIME(3) NULL,
      \`started_at\` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
      \`applied_steps_count\` INTEGER UNSIGNED NOT NULL DEFAULT 0,
      PRIMARY KEY (\`id\`)
    ) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci`);

    const rows = await conn.query(
      "SELECT migration_name, finished_at, rolled_back_at FROM `_prisma_migrations`"
    );
    const failed = rows.filter((r) => !r.finished_at && !r.rolled_back_at);
    if (failed.length) {
      throw new Error(
        `Migration(s) previously failed and need manual attention: ${failed
          .map((r) => r.migration_name)
          .join(", ")}`
      );
    }
    const applied = new Set(rows.filter((r) => r.finished_at).map((r) => r.migration_name));

    const migrations = fs
      .readdirSync(migrationsDir, { withFileTypes: true })
      .filter((d) => d.isDirectory() && fs.existsSync(path.join(migrationsDir, d.name, "migration.sql")))
      .map((d) => d.name)
      .sort();

    let count = 0;
    for (const name of migrations) {
      if (applied.has(name)) continue;
      const sql = fs.readFileSync(path.join(migrationsDir, name, "migration.sql"), "utf8");
      const checksum = crypto.createHash("sha256").update(sql).digest("hex");
      const id = crypto.randomUUID();
      console.log(`[migrate] applying ${name}`);
      await conn.query(
        "INSERT INTO `_prisma_migrations` (id, checksum, migration_name, started_at, applied_steps_count) VALUES (?, ?, ?, NOW(3), 0)",
        [id, checksum, name]
      );
      try {
        await conn.query(sql);
      } catch (error) {
        await conn.query("UPDATE `_prisma_migrations` SET logs = ? WHERE id = ?", [String(error), id]);
        throw new Error(`Migration ${name} failed: ${error.message}`);
      }
      await conn.query(
        "UPDATE `_prisma_migrations` SET finished_at = NOW(3), applied_steps_count = 1 WHERE id = ?",
        [id]
      );
      count++;
    }
    console.log(count ? `[migrate] applied ${count} migration(s)` : "[migrate] database is up to date");
  } finally {
    await conn.end();
  }
}

main().catch((error) => {
  console.error(`[migrate] ${error.message}`);
  process.exit(1);
});
