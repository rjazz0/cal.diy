module.exports=[86140,a=>{"use strict";var b=a.i(717226);let c=async({ctx:a,input:c})=>{let{id:d}=c;return await b._.eventTypeCustomInput.deleteMany({where:{eventTypeId:d}}),await b._.eventType.delete({where:{id:d}}),{id:d}};a.s(["deleteHandler",0,c])}];

//# sourceMappingURL=packages_trpc_server_routers_viewer_eventTypes_delete_handler_ts_1u91r2t26_igl._.js.map