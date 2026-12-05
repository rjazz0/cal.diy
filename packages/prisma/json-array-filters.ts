/**
 * MySQL has no array columns, so the former Postgres list columns
 * (App.categories, Webhook.eventTriggers, AccessCode.scopes, Booking.scheduledJobs)
 * are stored as JSON arrays. These helpers replace Prisma's scalar-list filters
 * (`has`, `hasEvery`, `hasSome`) with the JSON equivalents.
 */
export const jsonArrayHas = <T extends string>(value: T) => ({ array_contains: [value] });

export const jsonArrayHasEvery = <T extends string>(values: T[]) => ({ array_contains: values });

/** `hasSome` has no JSON filter equivalent: build an OR of single-value matches on the field. */
export const jsonArrayHasSome = <F extends string, T extends string>(field: F, values: T[]) => ({
  OR: values.map((value) => ({ [field]: jsonArrayHas(value) }) as { [K in F]: { array_contains: T[] } }),
});

/** Reads a JSON array column back as a typed list, tolerating null / legacy values. */
export const fromJsonArray = <T extends string = string>(value: unknown): T[] =>
  Array.isArray(value) ? (value.filter((v) => typeof v === "string") as T[]) : [];

/**
 * Prisma JSON filters take `path` as a string array on Postgres but as a JSONPath
 * string on MySQL (`$.a.b`). Segments are quoted so keys like app slugs with dashes work.
 */
export const jsonPath = (segments: string[]): string =>
  `$${segments.map((segment) => `."${segment.replace(/["\\]/g, (c) => `\\${c}`)}"`).join("")}`;
