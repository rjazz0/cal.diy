import { unstable_cache } from "next/cache";
import { z } from "zod";

import prisma from "@calcom/prisma";

const computeInstallCountsFromDB = async (): Promise<Record<string, number>> => {
  const grouped = await prisma.credential.groupBy({
    by: ["appId"],
    where: { appId: { not: null } },
    _count: { _all: true },
  });
  const mostPopularApps = z
    .array(z.object({ appId: z.string(), installCount: z.number() }))
    .parse(
      grouped
        .map((row) => ({ appId: row.appId, installCount: row._count._all }))
        .sort((a, b) => b.installCount - a.installCount)
    );
  return mostPopularApps.reduce(
    (acc, { appId, installCount }) => {
      acc[appId] = installCount;
      return acc;
    },
    {} as Record<string, number>
  );
};

const getInstallCountPerApp = async (): Promise<Record<string, number>> => {
  return unstable_cache(async () => computeInstallCountsFromDB(), ["app-install-counts"], {
    revalidate: 300,
    tags: ["app-install-counts"],
  })();
};

export default getInstallCountPerApp;
export { computeInstallCountsFromDB };
