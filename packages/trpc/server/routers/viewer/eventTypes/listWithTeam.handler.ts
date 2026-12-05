import db from "@calcom/prisma";
import type { TrpcSessionUser } from "../../../types";

type ListWithTeamOptions = {
  ctx: {
    user: Pick<NonNullable<TrpcSessionUser>, "id">;
  };
};

export const listWithTeamHandler = async ({ ctx }: ListWithTeamOptions) => {
  const userId = ctx.user.id;

  // The user's own event types plus event types of teams they are an accepted member of.
  const result = await db.eventType.findMany({
    where: {
      OR: [{ userId }, { team: { members: { some: { userId, accepted: true } } } }],
    },
    select: {
      id: true,
      teamId: true,
      title: true,
      slug: true,
      length: true,
      team: { select: { name: true } },
      owner: { select: { username: true } },
    },
  });

  return result.map((row) => ({
    id: row.id,
    team: row.teamId ? { id: row.teamId, name: row.team?.name || "" } : null,
    title: row.title,
    slug: row.slug,
    length: row.length,
    username: row.teamId ? null : (row.owner?.username ?? null),
  }));
};
