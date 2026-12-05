module.exports=[818105,e=>{"use strict";let t=async({ctx:e,input:t})=>{let{prisma:i}=e,{bookingUid:d}=t;return{booking:await i.booking.findUnique({where:{uid:d},select:{id:!0,uid:!0,startTime:!0,endTime:!0,description:!0,status:!0,paid:!0,eventTypeId:!0}})}};e.s(["getHandler",0,t])}];

//# sourceMappingURL=packages_trpc_server_routers_viewer_bookings_find_handler_ts_05isq0999twx5._.js.map