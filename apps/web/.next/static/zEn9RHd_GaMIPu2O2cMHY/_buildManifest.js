self.__BUILD_MANIFEST = {
  "/_error": [
    "static/chunks/0le9hka_4xrhb.js"
  ],
  "/router": [
    "static/chunks/393322_6no9m6.js"
  ],
  "/router/embed": [
    "static/chunks/4584pjnc4k6a6.js"
  ],
  "__rewrites": {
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
        "source": "/icons/sprite.svg"
      },
      {
        "source": "/_proxy/dub/track/:path"
      },
      {
        "source": "/:user/avatar.png",
        "destination": "/api/user/avatar?username=:user"
      },
      {
        "source": "/_axiom/web-vitals"
      },
      {
        "source": "/_axiom/logs"
      }
    ],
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
        "has": [
          {
            "type": "query",
            "key": "uid",
            "value": "(?<uid>.*)"
          }
        ],
        "source": "/success/:path*",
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
    "fallback": []
  },
  "sortedPages": [
    "/_app",
    "/_error",
    "/api/auth/verify-email",
    "/api/auth/[...nextauth]",
    "/api/book/event",
    "/api/book/recurring-event",
    "/api/book/recurring-event.test",
    "/api/integrations/alby/webhook",
    "/api/integrations/btcpayserver/webhook",
    "/api/integrations/paypal/webhook",
    "/api/integrations/stripepayment/webhook",
    "/api/integrations/[...args]",
    "/api/stripe/webhook",
    "/api/trpc/admin/[trpc]",
    "/api/trpc/apiKeys/[trpc]",
    "/api/trpc/apps/[trpc]",
    "/api/trpc/appsRouter/[trpc]",
    "/api/trpc/auth/[trpc]",
    "/api/trpc/availability/[trpc]",
    "/api/trpc/bookings/[trpc]",
    "/api/trpc/calVideo/[trpc]",
    "/api/trpc/calendars/[trpc]",
    "/api/trpc/credentials/[trpc]",
    "/api/trpc/deploymentSetup/[trpc]",
    "/api/trpc/eventTypes/[trpc]",
    "/api/trpc/eventTypesHeavy/[trpc]",
    "/api/trpc/features/[trpc]",
    "/api/trpc/feedback/[trpc]",
    "/api/trpc/googleWorkspace/[trpc]",
    "/api/trpc/holidays/[trpc]",
    "/api/trpc/i18n/[trpc]",
    "/api/trpc/loggedInViewerRouter/[trpc]",
    "/api/trpc/me/[trpc]",
    "/api/trpc/oAuth/[trpc]",
    "/api/trpc/ooo/[trpc]",
    "/api/trpc/public/[trpc]",
    "/api/trpc/slots/[trpc]",
    "/api/trpc/timezones/[trpc]",
    "/api/trpc/travelSchedules/[trpc]",
    "/api/trpc/users/[trpc]",
    "/api/trpc/viewer/[trpc]",
    "/api/trpc/webhook/[trpc]",
    "/router",
    "/router/embed"
  ]
};self.__TURBOPACK_PAGE_BOOTSTRAP = {"/router/embed":{"otherChunks":["static/chunks/2d-6fas48ek4o.js","static/chunks/1679scannl9dc.js","static/chunks/2gw3qwibd201k.js","static/chunks/0airknndqalgo.css"],"runtimeModuleIds":[910783,376656]},"/router":{"otherChunks":["static/chunks/3o9ls_-6j0pjl.js","static/chunks/1679scannl9dc.js","static/chunks/2gw3qwibd201k.js","static/chunks/0airknndqalgo.css"],"runtimeModuleIds":[910783,784299]},"/_app":{"otherChunks":["static/chunks/1q9irzxc3ngrt.js","static/chunks/2ekl37y7l2j21.js","static/chunks/3ev0yk30ywu6i.js","static/chunks/21-sjawvqrr80.js","static/chunks/0aycl_ne9e_67.js","static/chunks/1pr5kdqa2-6zs.js","static/chunks/1nav-a4joai5u.css"],"runtimeModuleIds":[910783,750835]},"/_error":{"otherChunks":["static/chunks/2xmil1r58lgcb.js","static/chunks/2gw3qwibd201k.js","static/chunks/40wr9urlhbjx-.js"],"runtimeModuleIds":[910783,297617]}};self.__TURBOPACK_CHUNK_LOADING_GLOBAL = "TURBOPACK";self.__BUILD_MANIFEST_CB && self.__BUILD_MANIFEST_CB()