module.exports=[86404,e=>{"use strict";var t=e.i(638e3);let s=async({ctx:e,input:s})=>{let{prisma:a,user:r}=e,{teamId:u,featureId:d}=s,i=new t.f(a);return await i.setTeamFeatureState({teamId:u,featureId:d,state:"enabled",assignedBy:`user:${r.id}`}),{success:!0}};e.s(["default",0,s])}];

//# sourceMappingURL=0ysl_trpc_server_routers_viewer_admin_assignFeatureToTeam_handler_ts_062szn66s8i5v._.js.map