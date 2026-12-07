(()=>{"use strict";module.exports=[313225,t=>t.a(async(e,i)=>{try{var n=t.i(483324),a=t.i(480485),s=t.i(880473),o=t.i(296570),r=e([s]);async function l(t,e){if("GET"===t.method){let i="",r=await (0,s.f)("intercom");if("string"==typeof r.client_id&&(i=r.client_id),!i)return e.status(400).json({message:"Intercom client_id missing."});let l=(0,o.f)(t),c={client_id:i,redirect_uri:`${a.v}/api/integrations/intercom/callback`,state:l,response_type:"code"},u=`https://app.intercom.com/oauth?${(0,n.stringify)(c)}`;e.status(200).json({url:u})}}[s]=r.then?(await r)():r,t.s(["f",0,l]),i()}catch(t){i(t)}},!1),967964,t=>t.a(async(e,i)=>{try{var n=t.i(480485),a=t.i(997083),s=t.i(611928),o=t.i(604760),r=t.i(880473),l=t.i(850944),c=t.i(648665),u=t.i(632360),d=e([s,o,r,l,c]);[s,o,r,l,c]=d.then?(await d)():d;let p=s.U.getSubLogger({prefix:["[[intercom/api/callback]"]});async function m(t,e){let{code:i}=t.query;if(i&&"string"!=typeof i)return void e.status(400).json({message:"`code` must be a string"});if(!t.session?.user?.id)return e.status(401).json({message:"You must be logged in to do this"});let s="",d="",m=await (0,r.f)("intercom");if("string"==typeof m.client_id&&(s=m.client_id),"string"==typeof m.client_secret&&(d=m.client_secret),!s)return e.status(400).json({message:"Intercom client_id missing."});if(!d)return e.status(400).json({message:"Intercom client_secret missing."});let g=await fetch("https://api.intercom.io/auth/eagle/token",{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({code:i,client_id:s,client_secret:d})}),h=await g.json();if(200!==g.status)return p.error("get user_access_token failed",h),e.redirect(`/apps/installed?error=${JSON.stringify(h)}`);let y=await fetch("https://api.intercom.io/me",{method:"GET",headers:{"Content-Type":"application/json",Authorization:`Bearer ${h.access_token}`}}),f=await y.json();if(200!==y.status)return p.error("get admin_id failed",f),e.redirect(`/apps/installed?error=${JSON.stringify(f)}`);let b=f.id;await o.U.credential.deleteMany({where:{type:"intercom_automation",key:{string_contains:b}}}),(0,c.f)({appId:"intercom",type:"intercom_automation"},JSON.stringify({access_token:h.access_token,admin_id:b}),t),(0,u.f)(t),e.redirect((0,a.f)(`${n.O}/apps/installed/automation?hl=intercom`)??(0,l.f)({variant:"automation",slug:"intercom"}))}t.s(["f",0,m]),i()}catch(t){i(t)}},!1),580133,t=>t.a(async(e,i)=>{try{var n=t.i(847109),a=t.i(143225),s=e([a]);async function o(t,e){let{input_values:i,current_canvas:s}=t.body;console.dir(t.body);let o=s?.stored_data?.submit_booking_url?s.stored_data.submit_booking_url:await (0,a.f)(t);if("string"!=typeof o)return e.status(200).json(o);let r=await (0,n.f)(t);return(console.log(r),r)?e.status(200).json(r):e.status(200).json({results:{...i,submit_booking_url:s?.stored_data?.submit_booking_url}})}[a]=s.then?(await s)():s,t.s(["f",0,o]),i()}catch(t){i(t)}},!1),795598,t=>{var e=t.i(480485);async function i(t,i){if("POST"===t.method){i.setHeader("Content-Type","text/html");let n=t.query.url;if(!n)return i.status(400).json({message:"Missing URL in query parameters"});i.setHeader("Content-Type","text/html");let a=e.O,s=n;if(/^https?:\/\//i.test(n))try{let t=new URL(n),e=t.hostname.toLowerCase();if(!("cal.com"===e||e.endsWith(".cal.com")))return i.status(400).json({message:"URL must be for cal.com or a subdomain of cal.com"});a=t.origin,(s=t.pathname+t.search).startsWith("/")&&(s=s.substring(1))}catch{return i.status(400).json({message:"Invalid URL format"})}else s=n.replace(`${e.O}/`,"");let o=`
      <!DOCTYPE html>
      <html>
        <head>
          <title>Cal.diy</title>
          <meta charset="UTF-8" />
          <script src="https://s3.amazonaws.com/intercom-sheets.com/messenger-sheet-library.latest.js"></script>
        </head>

        <body>
          <!-- Cal inline embed code begins -->
          <div style="width: 100%; height: 100%; overflow: auto" id="my-cal-inline"></div>
          <script type="text/javascript">
            (function (C, A, L) {
              let p = function (a, ar) { a.q.push(ar); };
              let d = C.document;
              C.Cal =
                C.Cal ||
                function () {
                  let cal = C.Cal;
                  let ar = arguments;
                  if (!cal.loaded) {
                    cal.ns = {};
                    cal.q = cal.q || [];
                    d.head.appendChild(d.createElement("script")).src = A;
                    cal.loaded = true;
                  }
                  if (ar[0] === L) {
                    const api = function () { p(api, arguments); };
                    const namespace = ar[1];
                    api.q = api.q || [];
                    if (typeof namespace === "string") {
                      cal.ns[namespace] = cal.ns[namespace] || api;
                      p(cal.ns[namespace], ar);
                      p(cal, ["initNamespace", namespace]);
                    } else p(cal, ar);
                    return;
                  }
                  p(cal, ar);
                };
            })(window, "https://app.cal.com/embed/embed.js", "init");

            Cal("init", { origin: "${a}" });

            Cal("inline", {
              elementOrSelector: "#my-cal-inline",
              calLink: "${s}",
              config: {
                theme: "light",
              },
            });
           
           Cal("on", {
              action: "bookingSuccessful",
              callback: (e) => {
                console.log("bookingSuccessful", e)
                try { 
                  INTERCOM_MESSENGER_SHEET_LIBRARY.submitSheet(e.detail.data)
                } catch(error) {
                  console.log("Error Intercom sheet", error)
                }
              }
            });

          </script>
          <!-- Cal inline embed code ends -->
        </body>
      </html>
    `;i.status(200).send(o)}else i.status(405).end()}t.s(["f",0,i])},303882,t=>t.a(async(e,i)=>{try{var n=t.i(362940),a=t.i(313225),s=t.i(967964),o=t.i(981898),r=t.i(580133),l=t.i(795598),c=t.i(142117),u=e([n,a,s,r]);[n,a,s,r]=u.then?(await u)():u,t.s(["add",()=>a.f,"callback",()=>s.f,"configure",()=>r.f,"get",()=>l.f,"initialize",()=>o.f,"sheet",()=>c.f]),i()}catch(t){i(t)}},!1),362940,t=>t.a(async(e,i)=>{try{var n=t.i(313225),a=t.i(967964),s=t.i(580133),o=e([n,a,s]);[n,a,s]=o.then?(await o)():o,t.s([]),i()}catch(t){i(t)}},!1),981898,t=>{var e=t.i(480485);async function i(t,i){let{card_creation_options:n}=t.body;if(!n)return i.status(400).json({message:"Missing card_creation_options"});let a=`${e.O}/api/integrations/intercom/get?url=${encodeURIComponent(n.submit_booking_url)}`,s={canvas:{content:{components:[{type:"text",text:n?.invitation_input??"Schedule a meeting with me",align:"left",style:"header"},{type:"button",id:"submit-issue-form",label:n?.booking_button_input??"Booking button text",style:"primary",action:{type:"sheet",url:a}}]}}};return i.status(200).json(s)}t.s(["f",0,i])},142117,t=>{async function e(t,e){let{sheet_values:i}=t.body;if(!i)return e.status(400).json({error:"Invalid input data"});let{booking:n,eventType:a,organizer:s}=i,o=new Date(n.startTime),r={weekday:"long",year:"numeric",month:"long",day:"numeric",hour:"numeric",minute:"numeric",timeZone:s.timeZone,timeZoneName:"short"},l=o.toLocaleDateString("en-US",r),c={type:"text",text:`Confirmed: ${a.title}`,style:"header",align:"left"},u={type:"text",text:`You are scheduled with ${s.name} on ${l}`,style:"paragraph",align:"left"};return e.status(200).json({canvas:{content:{components:[c,{type:"spacer",size:"m"},u]}}})}t.s(["f",0,e])},847109,t=>{async function e(t){let{input_values:e,current_canvas:i,component_id:n}=t.body,a=[];if(e?.invitation_text&&e.invitation_text.length>100&&a.push("Invitation text must be less than 100 characters."),e?.booking_button_text&&e.booking_button_text.length>20&&a.push("Booking button text must be less than 20 characters."),0===a.length&&Object.keys(e).includes("booking_button_input"))return;let s=i?.stored_data?.submit_booking_url?i?.stored_data?.submit_booking_url:"submit_booking_url"===n?e?.submit_booking_url:n;return{canvas:{content:{components:[{type:"spacer",size:"m"},{type:"input",id:"invitation_input",label:"Invitation text",placeholder:"Schedule a meeting with me",value:"Schedule a meeting with me",aria_label:"Enter invitation text"},{type:"input",id:"booking_button_input",label:"Booking button text",placeholder:"Book now",value:"Book now",aria_label:"Enter booking button text"},{type:"button",id:"booking_button",label:"Create an invite",action:{type:"submit"}},...a?.map(t=>({type:"text",text:t,style:"error",align:"left"}))]},stored_data:{submit_booking_url:s}}}}t.s(["f",0,e])},143225,t=>t.a(async(e,i)=>{try{var n=t.i(480485),a=t.i(604760),s=t.i(121051),o=e([a]);async function r(t){let{admin:e,component_id:i,input_values:o}=t.body,r="submit_booking_url"===i?o?.submit_booking_url:i,{isValid:l,error:c}=r?await (0,s.f)(r):{isValid:!1,error:void 0};if(l)return r;let u={type:"input",id:"submit_booking_url",label:"Enter your Cal.diy link",placeholder:"https://cal.com/valentinchmara/30min",save_state:"unsaved",action:{type:"submit"},aria_label:"Enter your Cal.diy link"},d={canvas:{content:{components:c?[c,u]:[u]}}};if(!e?.id)return d;let m=await a.U.credential.findFirst({where:{appId:"intercom",key:{string_contains:e.id}}});if(!m)return d;let p=m.teamId?await a.U.team.findUnique({where:{id:m.teamId}}):null,g=m.userId,h=g?await a.U.user.findUnique({where:{id:g}}):null,y=await a.U.eventType.findMany({where:{userId:g,hidden:!1,teamId:p?p.id:void 0}});if(y&&y?.length===0||!h&&!p)return d;let f={type:"list",items:y.slice(0,10).map(t=>{let e;return p&&p.slug?e=`team/${p.slug}`:h&&h.username&&(e=h.username),{id:`${n.O}/${e}/${t.slug}`,type:"item",title:t.title,subtitle:`${e}/${t.slug}`,rounded_image:!1,disabled:!1,action:{type:"submit"}}})},b={type:"spacer",size:"m"},_={type:"text",text:"Or choose another Cal.diy link:",style:"muted",align:"left"};return{canvas:{content:{components:c?[f,b,_,u,c]:[f,b,_,u]}}}}[a]=o.then?(await o)():o,t.s(["f",0,r]),i()}catch(t){i(t)}},!1),121051,t=>{var e=t.i(480485);async function i(t){let i=RegExp(`^https://(?:[a-zA-Z0-9-]+\\.)?${e.p.replace("https://","")}/`,"i"),n={type:"text",text:`This is not a valid ${e.p.replace("https://","")} link`,style:"error",align:"left"};return i.test(t)&&200===(await fetch(t)).status?{isValid:!0}:{isValid:!1,error:n}}t.s(["f",0,i])}]})();

//# sourceMappingURL=packages_app-store_intercom_1yr7-8ker6-8l._.js.map