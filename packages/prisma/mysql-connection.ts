export type MySqlConnectionOptions = {
  host: string;
  port: number;
  user: string;
  password: string;
  database: string;
};

/**
 * Parses a `mysql://user:password@host:port/database` URL.
 * The same DATABASE_URL is used by the Prisma CLI (migrations), the Prisma
 * MariaDB driver adapter and Kysely, so it is parsed in one place.
 */
export function parseMySqlUrl(url: string): MySqlConnectionOptions {
  if (!url) {
    // Modules that import the client are evaluated during `next build` (page data collection) with no
    // database configured. The pools connect lazily, so only fail once a query is actually made.
    return { host: "127.0.0.1", port: 3306, user: "", password: "", database: "" };
  }
  const parsed = new URL(url);
  if (!["mysql:", "mariadb:"].includes(parsed.protocol)) {
    throw new Error(`DATABASE_URL must start with mysql:// (got ${parsed.protocol}//)`);
  }
  return {
    // Hostinger: from the hosted app use 127.0.0.1, not "localhost", which can resolve to ::1.
    host: parsed.hostname || "127.0.0.1",
    port: parsed.port ? Number(parsed.port) : 3306,
    user: decodeURIComponent(parsed.username),
    password: decodeURIComponent(parsed.password),
    database: decodeURIComponent(parsed.pathname.replace(/^\//, "")),
  };
}

export function mariaDbPoolConfigFromUrl(
  url: string,
  overrides: { connectionLimit?: number; idleTimeout?: number } = {}
) {
  const options = parseMySqlUrl(url);
  return {
    ...options,
    // Shared hosting caps concurrent connections per database user, so keep the pool small.
    connectionLimit: Number(process.env.DATABASE_CONNECTION_LIMIT) || overrides.connectionLimit || 5,
    idleTimeout: overrides.idleTimeout,
    // MySQL 8 caching_sha2_password over a non-TLS local socket needs the server key.
    allowPublicKeyRetrieval: true,
    // MariaDB stores JSON as LONGTEXT; the driver would parse it into objects, but Prisma's
    // adapter expects the raw JSON text and parses it itself.
    autoJsonMap: false,
  };
}
