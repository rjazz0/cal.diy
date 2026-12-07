module.exports=[541603,e=>{"use strict";var s=e.i(493458),t=e.i(89171);async function c(e){let c=await (0,s.cookies)(),o=c.get("calcom.csrf_token")?.value;return o&&o===e?(c.delete("calcom.csrf_token"),null):t.NextResponse.json({success:!1,message:"Invalid CSRF token"},{status:403})}e.s(["f",0,c])}];

//# sourceMappingURL=apps_web_lib_validateCsrfToken_ts_05z648mwqezng._.js.map