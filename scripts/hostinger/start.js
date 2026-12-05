#!/usr/bin/env node
/**
 * Entry point for the prebuilt Hostinger bundle (branch `hostinger-dist`).
 * Hostinger runs `node start.js`; this:
 *   1. swaps the build-time NEXT_PUBLIC_WEBAPP_URL for the runtime one if they differ
 *   2. applies pending database migrations (MySQL/MariaDB)
 *   3. seeds / updates the app store table
 *   4. starts the Next.js standalone server
 * Steps 2 and 3 can be skipped with SKIP_DB_MIGRATIONS=1 / SKIP_APP_STORE_SEED=1.
 */
const { execFileSync } = require("node:child_process");
const fs = require("node:fs");
const path = require("node:path");

const root = __dirname;
const webDir = path.join(root, "apps", "web");

function log(message) {
  console.log(`[hostinger-start] ${message}`);
}

function replaceBuiltUrl() {
  const builtUrl = fs.readFileSync(path.join(root, "BUILT_WEBAPP_URL"), "utf8").trim();
  const runtimeUrl = (process.env.NEXT_PUBLIC_WEBAPP_URL || "").replace(/\/$/, "");
  if (!runtimeUrl || runtimeUrl === builtUrl) return;

  log(`Replacing ${builtUrl} with ${runtimeUrl} in the built files`);
  const walk = (dir) => {
    if (!fs.existsSync(dir)) return;
    for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
      const full = path.join(dir, entry.name);
      if (entry.isDirectory()) {
        if (entry.name !== "cache") walk(full);
      } else if (/\.(js|json|html|rsc|body|css|txt|map)$/.test(entry.name)) {
        const content = fs.readFileSync(full, "utf8");
        if (content.includes(builtUrl)) fs.writeFileSync(full, content.split(builtUrl).join(runtimeUrl));
      }
    }
  };
  walk(path.join(webDir, ".next"));
  walk(path.join(webDir, "public"));
  fs.writeFileSync(path.join(root, "BUILT_WEBAPP_URL"), runtimeUrl);
}

/**
 * Hostinger deletes node_modules from the deployed source before `npm install`, so the build ships
 * the standalone server's traced dependencies as `node_modules.bundled` and lists the original
 * paths in node_modules.list (deepest first). Rename them back, parents first.
 */
function restoreBundledNodeModules() {
  const listFile = path.join(root, "node_modules.list");
  if (!fs.existsSync(listFile)) return;
  const paths = fs.readFileSync(listFile, "utf8").split("\n").filter(Boolean).reverse();
  let restored = 0;
  for (const relative of paths) {
    const target = path.join(root, relative);
    const bundled = path.join(path.dirname(target), "node_modules.bundled");
    // Skip if already restored (by an earlier start or a second worker starting at the same time).
    if (!fs.existsSync(bundled) || fs.existsSync(target)) continue;
    try {
      fs.renameSync(bundled, target);
      restored++;
    } catch (error) {
      if (error.code !== "ENOENT" && error.code !== "EEXIST" && error.code !== "ENOTEMPTY") throw error;
    }
  }
  if (restored) log(`Restored ${restored} bundled node_modules folders`);
}

function runNode(args, label) {
  log(label);
  execFileSync(process.execPath, args, { cwd: root, stdio: "inherit", env: process.env });
}

restoreBundledNodeModules();
replaceBuiltUrl();

if (process.env.SKIP_DB_MIGRATIONS !== "1") {
  runNode([path.join(root, "migrate.js")], "Applying database migrations");
}

if (process.env.SKIP_APP_STORE_SEED !== "1") {
  try {
    runNode([path.join(root, "seed-app-store.js")], "Seeding app store");
  } catch (error) {
    // The app still works without a refreshed app list; do not block startup.
    log(`App store seed failed: ${error.message}`);
  }
}

// Next's standalone server binds to HOSTNAME, which Linux shells set to the machine name.
process.env.HOSTNAME = process.env.BIND_HOST || "0.0.0.0";
process.chdir(webDir);
log(`Starting Next.js on port ${process.env.PORT || 3000}`);
require(path.join(webDir, "server.js"));
