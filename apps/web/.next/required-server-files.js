self.__SERVER_FILES_MANIFEST={
  "version": 1,
  "config": {
    "env": {},
    "webpack": null,
    "typescript": {
      "ignoreBuildErrors": false
    },
    "typedRoutes": false,
    "distDir": ".next",
    "cleanDistDir": true,
    "assetPrefix": "",
    "cacheMaxMemorySize": 52428800,
    "configOrigin": "next.config.ts",
    "useFileSystemPublicRoutes": true,
    "generateEtags": true,
    "pageExtensions": [
      "tsx",
      "ts",
      "jsx",
      "js"
    ],
    "instrumentationClientInject": [],
    "poweredByHeader": true,
    "compress": true,
    "images": {
      "deviceSizes": [
        640,
        750,
        828,
        1080,
        1200,
        1920,
        2048,
        3840
      ],
      "imageSizes": [
        32,
        48,
        64,
        96,
        128,
        256,
        384
      ],
      "path": "/_next/image",
      "loader": "default",
      "loaderFile": "",
      "domains": [],
      "disableStaticImages": false,
      "minimumCacheTTL": 14400,
      "formats": [
        "image/webp"
      ],
      "maximumRedirects": 3,
      "maximumResponseBody": 50000000,
      "dangerouslyAllowLocalIP": false,
      "dangerouslyAllowSVG": false,
      "contentSecurityPolicy": "script-src 'none'; frame-src 'none'; sandbox;",
      "contentDispositionType": "attachment",
      "localPatterns": [
        {
          "pathname": "**",
          "search": ""
        }
      ],
      "remotePatterns": [],
      "qualities": [
        75
      ],
      "unoptimized": true,
      "customCacheHandler": false
    },
    "devIndicators": {
      "position": "bottom-left"
    },
    "onDemandEntries": {
      "maxInactiveAge": 60000,
      "pagesBufferLength": 5
    },
    "basePath": "",
    "sassOptions": {},
    "trailingSlash": false,
    "i18n": null,
    "productionBrowserSourceMaps": true,
    "excludeDefaultMomentLocales": true,
    "reactProductionProfiling": false,
    "reactStrictMode": null,
    "reactMaxHeadersLength": 6000,
    "httpAgentOptions": {
      "keepAlive": true
    },
    "logging": {
      "serverFunctions": true,
      "browserToTerminal": "warn"
    },
    "compiler": {},
    "expireTime": 31536000,
    "staticPageGenerationTimeout": 60,
    "output": "standalone",
    "modularizeImports": {
      "lodash": {
        "transform": "lodash/{{member}}"
      },
      "@mui/icons-material": {
        "transform": "@mui/icons-material/{{member}}"
      }
    },
    "outputFileTracingRoot": "/home/runner/work/cal.diy/cal.diy",
    "enablePrerenderSourceMaps": true,
    "cacheComponents": false,
    "cacheLife": {
      "default": {
        "stale": 300,
        "revalidate": 900,
        "expire": 4294967294
      },
      "seconds": {
        "stale": 30,
        "revalidate": 1,
        "expire": 60
      },
      "minutes": {
        "stale": 300,
        "revalidate": 60,
        "expire": 3600
      },
      "hours": {
        "stale": 300,
        "revalidate": 3600,
        "expire": 86400
      },
      "days": {
        "stale": 300,
        "revalidate": 86400,
        "expire": 604800
      },
      "weeks": {
        "stale": 300,
        "revalidate": 604800,
        "expire": 2592000
      },
      "max": {
        "stale": 300,
        "revalidate": 2592000,
        "expire": 31536000
      }
    },
    "cacheHandlers": {},
    "deprecated": {},
    "experimental": {
      "agentUpgrade": "security",
      "agentFeedback": false,
      "coldCacheBadge": false,
      "collapseAdapterRoutes": true,
      "devValidationWorker": true,
      "useSkewCookie": false,
      "cssChunking": true,
      "multiZoneDraftMode": false,
      "appNavFailHandling": false,
      "parallelRouteMetadata": false,
      "prerenderEarlyExit": true,
      "serverMinification": true,
      "linkNoTouchStart": false,
      "caseSensitiveRoutes": false,
      "cachedNavigations": false,
      "dynamicOnHover": false,
      "reactBrowserBailout": true,
      "useOffline": false,
      "varyParams": true,
      "optimisticRouting": true,
      "concurrentRouterQueue": false,
      "instrumentationClientRouterTransitionEvents": false,
      "prefetchInlining": {
        "maxSize": 2048,
        "maxBundleSize": 10240
      },
      "preloadEntriesOnStart": true,
      "clientRouterFilter": true,
      "clientRouterFilterRedirects": false,
      "fetchCacheKeyPrefix": "",
      "proxyPrefetch": "flexible",
      "optimisticClientCache": true,
      "manualClientBasePath": false,
      "cpus": 3,
      "memoryBasedWorkersCount": false,
      "imgOptConcurrency": null,
      "imgOptOperationCache": null,
      "imgOptTimeoutInSeconds": 7,
      "imgOptMaxInputPixels": 268402689,
      "imgOptSequentialRead": null,
      "imgOptMozjpeg": true,
      "isrFlushToDisk": true,
      "workerThreads": false,
      "optimizeCss": false,
      "nextScriptWorkers": false,
      "scrollRestoration": false,
      "externalDir": false,
      "devMemoryThresholdRestart": true,
      "disableOptimizedLoading": false,
      "gzipSize": true,
      "craCompat": false,
      "esmExternals": true,
      "fullySpecified": false,
      "swcTraceProfiling": false,
      "forceSwcTransforms": false,
      "requestInsights": false,
      "largePageDataBytes": 128000,
      "typedEnv": false,
      "parallelServerCompiles": false,
      "parallelServerBuildTraces": false,
      "ppr": false,
      "authInterrupts": false,
      "webpackMemoryOptimizations": false,
      "optimizeServerReact": true,
      "strictRouteTypes": false,
      "useTypeScriptCli": true,
      "removeUncaughtErrorAndRejectionListeners": false,
      "validateRSCRequestHeaders": true,
      "staleTimes": {
        "dynamic": 0,
        "static": 300
      },
      "reactDebugChannel": true,
      "serverComponentsHmrCache": true,
      "serverComponentsHmrCancellation": false,
      "staticGenerationMaxConcurrency": 8,
      "staticGenerationMinPagesPerWorker": 25,
      "transitionIndicator": false,
      "gestureTransition": false,
      "inlineCss": false,
      "useCache": false,
      "useCacheStaticRootParamTracking": false,
      "globalNotFound": false,
      "explicitParallelRouteChildren": true,
      "strictRouteMatching": true,
      "browserDebugInfoInTerminal": "warn",
      "lockDistDir": true,
      "disableResumeDataCacheCompression": false,
      "proxyClientMaxBodySize": 10485760,
      "hideLogsAfterAbort": false,
      "mcpServer": true,
      "exposeRuntimeErrorsToHMR": false,
      "turbopackFileSystemCacheForDev": true,
      "turbopackFileSystemCacheForBuild": true,
      "turbopackStaleOutputMaxAge": 604800000,
      "turbopackInferModuleSideEffects": true,
      "turbopackPluginRuntimeStrategy": "childProcesses",
      "turbopackSharedRuntime": true,
      "optimizePackageImports": [
        "@calcom/ui",
        "lucide-react",
        "date-fns",
        "lodash-es",
        "ramda",
        "antd",
        "react-bootstrap",
        "ahooks",
        "@ant-design/icons",
        "@headlessui/react",
        "@headlessui-float/react",
        "@heroicons/react/20/solid",
        "@heroicons/react/24/solid",
        "@heroicons/react/24/outline",
        "@visx/visx",
        "@tremor/react",
        "rxjs",
        "@mui/material",
        "@mui/icons-material",
        "recharts",
        "react-use",
        "effect",
        "@effect/schema",
        "@effect/platform",
        "@effect/platform-node",
        "@effect/platform-browser",
        "@effect/platform-bun",
        "@effect/sql",
        "@effect/sql-mssql",
        "@effect/sql-mysql2",
        "@effect/sql-pg",
        "@effect/sql-sqlite-node",
        "@effect/sql-sqlite-bun",
        "@effect/sql-sqlite-wasm",
        "@effect/sql-sqlite-react-native",
        "@effect/rpc",
        "@effect/rpc-http",
        "@effect/typeclass",
        "@effect/experimental",
        "@effect/opentelemetry",
        "@material-ui/core",
        "@material-ui/icons",
        "@tabler/icons-react",
        "mui-core",
        "react-icons/ai",
        "react-icons/bi",
        "react-icons/bs",
        "react-icons/cg",
        "react-icons/ci",
        "react-icons/di",
        "react-icons/fa",
        "react-icons/fa6",
        "react-icons/fc",
        "react-icons/fi",
        "react-icons/gi",
        "react-icons/go",
        "react-icons/gr",
        "react-icons/hi",
        "react-icons/hi2",
        "react-icons/im",
        "react-icons/io",
        "react-icons/io5",
        "react-icons/lia",
        "react-icons/lib",
        "react-icons/lu",
        "react-icons/md",
        "react-icons/pi",
        "react-icons/ri",
        "react-icons/rx",
        "react-icons/si",
        "react-icons/sl",
        "react-icons/tb",
        "react-icons/tfi",
        "react-icons/ti",
        "react-icons/vsc",
        "react-icons/wi"
      ],
      "turbopackMemoryEvictionMode": "auto",
      "useCacheTimeout": 54,
      "instantInsights": {
        "validationLevel": "warning"
      },
      "trustHostHeader": false,
      "isExperimentalCompile": false
    },
    "htmlLimitedBots": "[\\w-]+-Google|Google-[\\w-]+|Chrome-Lighthouse|Slurp|DuckDuckBot|baiduspider|yandex|sogou|bitlybot|tumblr|vkShare|quora link preview|redditbot|ia_archiver|Bingbot|BingPreview|applebot|facebookexternalhit|facebookcatalog|Twitterbot|LinkedInBot|Slackbot|Discordbot|WhatsApp|SkypeUriPreview|Yeti|googleweblight",
    "bundlePagesRouterDependencies": false,
    "configFileName": "next.config.ts",
    "serverExternalPackages": [
      "deasync",
      "http-cookie-agent",
      "rest-facade",
      "superagent-proxy",
      "superagent",
      "formidable",
      "@boxyhq/saml-jackson",
      "jose"
    ],
    "transpilePackages": [
      "@calcom/app-store",
      "@calcom/dayjs",
      "@calcom/emails",
      "@calcom/embed-core",
      "@calcom/features",
      "@calcom/lib",
      "@calcom/prisma",
      "@calcom/trpc",
      "@coss/ui"
    ],
    "turbopack": {
      "root": "/home/runner/work/cal.diy/cal.diy"
    },
    "repoRoot": "/home/runner/work/cal.diy/cal.diy",
    "distDirRoot": ".next",
    "_originalRedirects": [
      {
        "source": "/settings/organizations",
        "destination": "/settings/organizations/profile",
        "permanent": false
      },
      {
        "source": "/apps/routing-forms",
        "destination": "/apps/routing-forms/forms",
        "permanent": false
      },
      {
        "source": "/api/app-store/:path*",
        "destination": "/app-store/:path*",
        "permanent": true
      },
      {
        "source": "/auth/new",
        "destination": "http://NEXT_PUBLIC_WEBAPP_URL_PLACEHOLDER",
        "permanent": true
      },
      {
        "source": "/auth/signup",
        "destination": "/signup",
        "permanent": true
      },
      {
        "source": "/auth",
        "destination": "/auth/login",
        "permanent": false
      },
      {
        "source": "/settings",
        "destination": "/settings/my-account/profile",
        "permanent": true
      },
      {
        "source": "/settings/teams",
        "destination": "/teams",
        "permanent": true
      },
      {
        "source": "/settings/admin",
        "destination": "/settings/admin/flags",
        "permanent": true
      },
      {
        "source": "/settings/profile",
        "destination": "/settings/my-account/profile",
        "permanent": false
      },
      {
        "source": "/settings/security",
        "destination": "/settings/security/password",
        "permanent": false
      },
      {
        "source": "/bookings",
        "destination": "/bookings/upcoming",
        "permanent": true
      },
      {
        "source": "/call/:path*",
        "destination": "/video/:path*",
        "permanent": false
      },
      {
        "source": "/api/auth/:path*",
        "has": [
          {
            "type": "query",
            "key": "callbackUrl",
            "value": "^(?!https?://).*$"
          }
        ],
        "destination": "/404",
        "permanent": false
      },
      {
        "source": "/booking/direct/:action/:email/:bookingUid/:oldToken",
        "destination": "/api/link?action=:action&email=:email&bookingUid=:bookingUid&oldToken=:oldToken",
        "permanent": true
      },
      {
        "source": "/support",
        "missing": [
          {
            "type": "header",
            "key": "host",
            "value": "^(?<orgSlug>[^.]+)\\.(?!vercel\\.app).*"
          }
        ],
        "destination": "/event-types?openSupport=true",
        "permanent": true
      },
      {
        "source": "/apps/categories/video",
        "destination": "/apps/categories/conferencing",
        "permanent": true
      },
      {
        "source": "/apps/installed/video",
        "destination": "/apps/installed/conferencing",
        "permanent": true
      },
      {
        "source": "/apps/installed",
        "destination": "/apps/installed/calendar",
        "permanent": true
      },
      {
        "source": "/settings/organizations/members",
        "destination": "/members",
        "permanent": true
      },
      {
        "source": "/settings/admin/apps",
        "destination": "/settings/admin/apps/calendar",
        "permanent": true
      }
    ],
    "_originalRewrites": {
      "beforeFiles": [
        {
          "source": "/(ar|az|bg|bn|ca|cs|da|de|el|es|es-419|eu|et|fi|fr|he|hu|id|it|ja|km|ko|nl|no|pl|pt-BR|pt|ro|ru|sk-SK|sr|sv|tr|uk|vi|zh-CN|zh-TW|en)/:path*",
          "destination": "/:path*"
        },
        {
          "source": "/forms/:formQuery*",
          "destination": "/apps/routing-forms/routing-link/:formQuery*"
        },
        {
          "source": "/routing-forms",
          "destination": "/apps/routing-forms/forms"
        },
        {
          "source": "/success/:path*",
          "has": [
            {
              "type": "query",
              "key": "uid",
              "value": "(?<uid>.*)"
            }
          ],
          "destination": "/booking/:uid/:path*"
        },
        {
          "source": "/cancel/:path*",
          "destination": "/booking/:path*"
        },
        {
          "source": "/embed.js",
          "destination": "/embed/embed.js"
        },
        {
          "source": "/login",
          "destination": "/auth/login"
        }
      ],
      "afterFiles": [
        {
          "source": "/routing/:path*",
          "destination": "/apps/routing-forms/:path*"
        },
        {
          "source": "/org/:slug",
          "destination": "/team/:slug"
        },
        {
          "source": "/org/:orgSlug/avatar.png",
          "destination": "/api/user/avatar?orgSlug=:orgSlug"
        },
        {
          "source": "/team/:teamname/avatar.png",
          "destination": "/api/user/avatar?teamname=:teamname"
        },
        {
          "source": "/icons/sprite.svg",
          "destination": "http://NEXT_PUBLIC_WEBAPP_URL_PLACEHOLDER/icons/sprite.svg"
        },
        {
          "source": "/_proxy/dub/track/:path",
          "destination": "https://api.dub.co/track/:path"
        },
        {
          "source": "/:user/avatar.png",
          "destination": "/api/user/avatar?username=:user"
        },
        {
          "source": "/_axiom/web-vitals",
          "destination": "https://cloud.axiom.co/api/v1/datasets/undefined/ingest",
          "basePath": false
        },
        {
          "source": "/_axiom/logs",
          "destination": "https://cloud.axiom.co/api/v1/datasets/undefined/ingest",
          "basePath": false
        }
      ],
      "fallback": []
    }
  },
  "appDir": "/home/runner/work/cal.diy/cal.diy/apps/web",
  "relativeAppDir": "apps/web",
  "files": [
    ".next/package.json",
    ".next/routes-manifest.json",
    ".next/server/pages-manifest.json",
    ".next/build-manifest.json",
    ".next/prerender-manifest.json",
    ".next/server/preview-props.json",
    ".next/server/functions-config-manifest.json",
    ".next/server/middleware-manifest.json",
    ".next/server/middleware-build-manifest.js",
    ".next/server/app-paths-manifest.json",
    ".next/app-path-routes-manifest.json",
    ".next/server/server-reference-manifest.js",
    ".next/server/server-reference-manifest.json",
    ".next/server/prefetch-hints.json",
    ".next/BUILD_ID",
    ".next/server/next-font-manifest.js",
    ".next/server/next-font-manifest.json",
    ".next/required-server-files.json",
    ".next/server/instrumentation.js"
  ],
  "ignore": []
}