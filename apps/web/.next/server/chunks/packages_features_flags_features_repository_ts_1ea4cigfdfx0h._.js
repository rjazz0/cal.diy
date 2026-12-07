module.exports=[298643,658955,e=>{"use strict";var t=e.i(847856);e.i(427217);var a=e.i(694462);e.s(["f",0,a],658955);var a=a;class r{prismaClient;static featuresCache=null;constructor(e){this.prismaClient=e}clearCache(){r.featuresCache=null}async getAllFeatures(){if(r.featuresCache&&Date.now()<r.featuresCache.expiry)return r.featuresCache.data;let e=await this.prismaClient.feature.findMany({orderBy:{slug:"asc"}});return r.featuresCache={data:e,expiry:Date.now()+3e5},e}async getFeatureFlagMap(){return(await this.getAllFeatures()).reduce((e,t)=>(e[t.slug]=t.enabled,e),{})}async getEnabledTeamFeatures(e){let t=await this.prismaClient.teamFeatures.findMany({where:{teamId:e,enabled:!0},select:{feature:{select:{slug:!0}}}});return t.length?Object.fromEntries(t.map(e=>[e.feature.slug,!0])):null}async checkIfFeatureIsEnabledGlobally(e,a={ttl:3e5}){try{let t=(await this.getAllFeatures()).find(t=>t.slug===e);return!!(t&&t.enabled)}catch(e){throw(0,t.captureException)(e),e}}async checkIfUserHasFeature(e,a){try{let t=await this.prismaClient.userFeatures.findFirst({where:{userId:e,featureId:a},select:{enabled:!0}});if(t)return t.enabled;return await this.checkIfUserBelongsToTeamWithFeature(e,a)}catch(e){throw(0,t.captureException)(e),e}}async checkIfUserHasFeatureNonHierarchical(e,a){try{let t=await this.prismaClient.userFeatures.findFirst({where:{userId:e,featureId:a},select:{enabled:!0}});if(t)return t.enabled;return await this.checkIfUserBelongsToTeamWithFeatureNonHierarchical(e,a)}catch(e){throw(0,t.captureException)(e),e}}async checkIfUserBelongsToTeamWithFeature(e,r){try{let t=a.sql`
        WITH RECURSIVE TeamHierarchy AS (
          -- Start with teams the user belongs to
          SELECT DISTINCT t.id, t.parentId,
            CASE WHEN EXISTS (
              SELECT 1 FROM TeamFeatures tf
              WHERE tf.teamId = t.id AND tf.featureId = ${r} AND tf.enabled = true
            ) THEN true ELSE false END as has_feature
          FROM Team t
          INNER JOIN Membership m ON m.teamId = t.id
          WHERE m.userId = ${e} AND m.accepted = true

          UNION ALL

          -- Recursively get parent teams
          SELECT p.id, p.parentId,
            CASE WHEN EXISTS (
              SELECT 1 FROM TeamFeatures tf
              WHERE tf.teamId = p.id AND tf.featureId = ${r} AND tf.enabled = true
            ) THEN true ELSE false END as has_feature
          FROM Team p
          INNER JOIN TeamHierarchy c ON p.id = c.parentId
          WHERE NOT c.has_feature -- Stop recursion if we found a team with the feature
        )
        SELECT 1
        FROM TeamHierarchy
        WHERE has_feature = true
        LIMIT 1;
      `;return(await this.prismaClient.$queryRaw(t)).length>0}catch(e){throw(0,t.captureException)(e),e}}async checkIfUserBelongsToTeamWithFeatureNonHierarchical(e,r){try{let t=a.sql`
        SELECT 1
        FROM Team t
        INNER JOIN Membership m ON m.teamId = t.id
        WHERE m.userId = ${e}
          AND m.accepted = true
          AND EXISTS (
            SELECT 1
            FROM TeamFeatures tf
            WHERE tf.teamId = t.id
              AND tf.featureId = ${r}
              AND tf.enabled = true
          )
        LIMIT 1;
      `;return(await this.prismaClient.$queryRaw(t)).length>0}catch(e){throw(0,t.captureException)(e),e}}async setUserFeatureState(e){let{userId:a,featureId:r,state:s}=e;try{if("enabled"===s||"disabled"===s){let{assignedBy:t}=e;await this.prismaClient.userFeatures.upsert({where:{userId_featureId:{userId:a,featureId:r}},create:{userId:a,featureId:r,enabled:"enabled"===s,assignedBy:t},update:{enabled:"enabled"===s,assignedBy:t}})}else"inherit"===s&&await this.prismaClient.userFeatures.deleteMany({where:{userId:a,featureId:r}})}catch(e){throw(0,t.captureException)(e),e}}async setTeamFeatureState(e){let{teamId:a,featureId:r,state:s}=e;try{if("enabled"===s||"disabled"===s){let{assignedBy:t}=e;await this.prismaClient.teamFeatures.upsert({where:{teamId_featureId:{teamId:a,featureId:r}},create:{teamId:a,featureId:r,enabled:"enabled"===s,assignedBy:t},update:{enabled:"enabled"===s,assignedBy:t}})}else"inherit"===s&&await this.prismaClient.teamFeatures.deleteMany({where:{teamId:a,featureId:r}})}catch(e){throw(0,t.captureException)(e),e}}async checkIfTeamHasFeature(e,r){try{let t=await this.prismaClient.teamFeatures.findUnique({where:{teamId_featureId:{teamId:e,featureId:r}},select:{enabled:!0}});if(t)return t.enabled;let s=a.sql`
        WITH RECURSIVE TeamHierarchy AS (
          -- Start with the initial team
          SELECT id, parentId,
            CASE WHEN EXISTS (
              SELECT 1 FROM TeamFeatures tf
              WHERE tf.teamId = id AND tf.featureId = ${r} AND tf.enabled = true
            ) THEN true ELSE false END as has_feature
          FROM Team
          WHERE id = ${e}

          UNION ALL

          -- Recursively get parent teams
          SELECT p.id, p.parentId,
            CASE WHEN EXISTS (
              SELECT 1 FROM TeamFeatures tf
              WHERE tf.teamId = p.id AND tf.featureId = ${r} AND tf.enabled = true
            ) THEN true ELSE false END as has_feature
          FROM Team p
          INNER JOIN TeamHierarchy c ON p.id = c.parentId
          WHERE NOT c.has_feature -- Stop recursion if we found a team with the feature
        )
        SELECT 1
        FROM TeamHierarchy
        WHERE has_feature = true
        LIMIT 1;
      `;return(await this.prismaClient.$queryRaw(s)).length>0}catch(a){throw(0,t.captureException)(a),console.error(`Recursive feature check failed for team ${e}, feature ${r}:`,a instanceof Error?a.message:a),a}}async getTeamsWithFeatureEnabled(e){try{if(!await this.checkIfFeatureIsEnabledGlobally(e))return[];return(await this.prismaClient.teamFeatures.findMany({where:{featureId:e,enabled:!0},select:{teamId:!0},orderBy:{teamId:"asc"}})).map(e=>e.teamId)}catch(e){throw(0,t.captureException)(e),e}}}e.s(["f",0,r],298643)}];

//# sourceMappingURL=packages_features_flags_features_repository_ts_1ea4cigfdfx0h._.js.map