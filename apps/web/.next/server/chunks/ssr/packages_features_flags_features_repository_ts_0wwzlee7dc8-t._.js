module.exports=[406584,a=>{"use strict";var b=a.i(696822);a.i(549322);var c=a.i(658661),c=c;class d{prismaClient;static featuresCache=null;constructor(a){this.prismaClient=a}clearCache(){d.featuresCache=null}async getAllFeatures(){if(d.featuresCache&&Date.now()<d.featuresCache.expiry)return d.featuresCache.data;let a=await this.prismaClient.feature.findMany({orderBy:{slug:"asc"}});return d.featuresCache={data:a,expiry:Date.now()+3e5},a}async getFeatureFlagMap(){return(await this.getAllFeatures()).reduce((a,b)=>(a[b.slug]=b.enabled,a),{})}async getEnabledTeamFeatures(a){let b=await this.prismaClient.teamFeatures.findMany({where:{teamId:a,enabled:!0},select:{feature:{select:{slug:!0}}}});return b.length?Object.fromEntries(b.map(a=>[a.feature.slug,!0])):null}async checkIfFeatureIsEnabledGlobally(a,c={ttl:3e5}){try{let b=(await this.getAllFeatures()).find(b=>b.slug===a);return!!(b&&b.enabled)}catch(a){throw(0,b.captureException)(a),a}}async checkIfUserHasFeature(a,c){try{let b=await this.prismaClient.userFeatures.findFirst({where:{userId:a,featureId:c},select:{enabled:!0}});if(b)return b.enabled;return await this.checkIfUserBelongsToTeamWithFeature(a,c)}catch(a){throw(0,b.captureException)(a),a}}async checkIfUserHasFeatureNonHierarchical(a,c){try{let b=await this.prismaClient.userFeatures.findFirst({where:{userId:a,featureId:c},select:{enabled:!0}});if(b)return b.enabled;return await this.checkIfUserBelongsToTeamWithFeatureNonHierarchical(a,c)}catch(a){throw(0,b.captureException)(a),a}}async checkIfUserBelongsToTeamWithFeature(a,d){try{let b=c.sql`
        WITH RECURSIVE TeamHierarchy AS (
          -- Start with teams the user belongs to
          SELECT DISTINCT t.id, t.parentId,
            CASE WHEN EXISTS (
              SELECT 1 FROM TeamFeatures tf
              WHERE tf.teamId = t.id AND tf.featureId = ${d} AND tf.enabled = true
            ) THEN true ELSE false END as has_feature
          FROM Team t
          INNER JOIN Membership m ON m.teamId = t.id
          WHERE m.userId = ${a} AND m.accepted = true

          UNION ALL

          -- Recursively get parent teams
          SELECT p.id, p.parentId,
            CASE WHEN EXISTS (
              SELECT 1 FROM TeamFeatures tf
              WHERE tf.teamId = p.id AND tf.featureId = ${d} AND tf.enabled = true
            ) THEN true ELSE false END as has_feature
          FROM Team p
          INNER JOIN TeamHierarchy c ON p.id = c.parentId
          WHERE NOT c.has_feature -- Stop recursion if we found a team with the feature
        )
        SELECT 1
        FROM TeamHierarchy
        WHERE has_feature = true
        LIMIT 1;
      `;return(await this.prismaClient.$queryRaw(b)).length>0}catch(a){throw(0,b.captureException)(a),a}}async checkIfUserBelongsToTeamWithFeatureNonHierarchical(a,d){try{let b=c.sql`
        SELECT 1
        FROM Team t
        INNER JOIN Membership m ON m.teamId = t.id
        WHERE m.userId = ${a}
          AND m.accepted = true
          AND EXISTS (
            SELECT 1
            FROM TeamFeatures tf
            WHERE tf.teamId = t.id
              AND tf.featureId = ${d}
              AND tf.enabled = true
          )
        LIMIT 1;
      `;return(await this.prismaClient.$queryRaw(b)).length>0}catch(a){throw(0,b.captureException)(a),a}}async setUserFeatureState(a){let{userId:c,featureId:d,state:e}=a;try{if("enabled"===e||"disabled"===e){let{assignedBy:b}=a;await this.prismaClient.userFeatures.upsert({where:{userId_featureId:{userId:c,featureId:d}},create:{userId:c,featureId:d,enabled:"enabled"===e,assignedBy:b},update:{enabled:"enabled"===e,assignedBy:b}})}else"inherit"===e&&await this.prismaClient.userFeatures.deleteMany({where:{userId:c,featureId:d}})}catch(a){throw(0,b.captureException)(a),a}}async setTeamFeatureState(a){let{teamId:c,featureId:d,state:e}=a;try{if("enabled"===e||"disabled"===e){let{assignedBy:b}=a;await this.prismaClient.teamFeatures.upsert({where:{teamId_featureId:{teamId:c,featureId:d}},create:{teamId:c,featureId:d,enabled:"enabled"===e,assignedBy:b},update:{enabled:"enabled"===e,assignedBy:b}})}else"inherit"===e&&await this.prismaClient.teamFeatures.deleteMany({where:{teamId:c,featureId:d}})}catch(a){throw(0,b.captureException)(a),a}}async checkIfTeamHasFeature(a,d){try{let b=await this.prismaClient.teamFeatures.findUnique({where:{teamId_featureId:{teamId:a,featureId:d}},select:{enabled:!0}});if(b)return b.enabled;let e=c.sql`
        WITH RECURSIVE TeamHierarchy AS (
          -- Start with the initial team
          SELECT id, parentId,
            CASE WHEN EXISTS (
              SELECT 1 FROM TeamFeatures tf
              WHERE tf.teamId = id AND tf.featureId = ${d} AND tf.enabled = true
            ) THEN true ELSE false END as has_feature
          FROM Team
          WHERE id = ${a}

          UNION ALL

          -- Recursively get parent teams
          SELECT p.id, p.parentId,
            CASE WHEN EXISTS (
              SELECT 1 FROM TeamFeatures tf
              WHERE tf.teamId = p.id AND tf.featureId = ${d} AND tf.enabled = true
            ) THEN true ELSE false END as has_feature
          FROM Team p
          INNER JOIN TeamHierarchy c ON p.id = c.parentId
          WHERE NOT c.has_feature -- Stop recursion if we found a team with the feature
        )
        SELECT 1
        FROM TeamHierarchy
        WHERE has_feature = true
        LIMIT 1;
      `;return(await this.prismaClient.$queryRaw(e)).length>0}catch(c){throw(0,b.captureException)(c),console.error(`Recursive feature check failed for team ${a}, feature ${d}:`,c instanceof Error?c.message:c),c}}async getTeamsWithFeatureEnabled(a){try{if(!await this.checkIfFeatureIsEnabledGlobally(a))return[];return(await this.prismaClient.teamFeatures.findMany({where:{featureId:a,enabled:!0},select:{teamId:!0},orderBy:{teamId:"asc"}})).map(a=>a.teamId)}catch(a){throw(0,b.captureException)(a),a}}}a.s(["f",0,d],406584)}];

//# sourceMappingURL=packages_features_flags_features_repository_ts_0wwzlee7dc8-t._.js.map