import process from "node:process";
import { DeduplicateJoinsPlugin, Kysely, MysqlDialect, ParseJSONResultsPlugin } from "kysely";
import { createPool } from "mysql2";
import { parseMySqlUrl } from "@calcom/prisma/mysql-connection";
import type { Booking, DB } from "./types";

export type { DB, Booking };

const connectionString = process.env.DATABASE_URL ?? "mysql://root:@127.0.0.1:3306/calendso";

const dialect = new MysqlDialect({
  pool: createPool({
    ...parseMySqlUrl(connectionString),
    connectionLimit: Number(process.env.DATABASE_CONNECTION_LIMIT) || 5,
    // Prisma stores DateTime columns in UTC; read them back as UTC too.
    timezone: "Z",
    // Prisma's MySQL Boolean columns are TINYINT(1).
    typeCast(field, next) {
      if (field.type === "TINY" && field.length === 1) {
        const value = field.string();
        return value === null ? null : value === "1";
      }
      return next();
    },
  }),
});

const db = new Kysely<DB>({
  dialect,
  plugins: [new ParseJSONResultsPlugin(), new DeduplicateJoinsPlugin()],
});

export default db;
