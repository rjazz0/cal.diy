(()=>{"use strict";module.exports=[754921,e=>e.a(async(t,a)=>{try{var i=e.i(555520),n=e.i(537400),s=e.i(419919),r=e.i(357565),c=t([i,n,s,r]);[i,n,s,r]=c.then?(await c)():c;let u=e=>new Promise((t,a)=>{try{let a=e();t(a.sendEmail())}catch(t){a(console.error(`${e.constructor.name}.sendEmail failed`,t))}}),o=async e=>{await u(()=>new i.f(e))},h=async e=>{await u(()=>new n.f(e))},g=async e=>{await u(()=>new s.f(e))},l=async e=>{await u(()=>new r.f(e))};e.s(["sendChangeOfEmailVerificationLink",0,l,"sendEmailVerificationCode",0,g,"sendEmailVerificationLink",0,h,"sendPasswordResetEmail",0,o]),a()}catch(e){a(e)}},!1),537400,e=>e.a(async(t,a)=>{try{var i=e.i(480485),n=e.i(146390),s=e.i(545132),r=t([n,s]);[n,s]=r.then?(await r)():r;class c extends s.f{verifyAccountInput;constructor(e){super(),this.name="SEND_ACCOUNT_VERIFY_EMAIL",this.verifyAccountInput=e}async getNodeMailerPayload(){let e=this.verifyAccountInput.isSecondaryEmailVerification?"verify_email_email_header":"verify_email_subject";return{to:`${this.verifyAccountInput.user.name} <${this.verifyAccountInput.user.email}>`,from:`${i.g} <${this.getMailerOptions().from}>`,subject:this.verifyAccountInput.language(e,{appName:i.Q}),html:await (0,n.f)("VerifyAccountEmail",this.verifyAccountInput),text:this.getTextBody()}}getTextBody(){return`
${this.verifyAccountInput.language("verify_email_subject",{appName:i.Q})}
${this.verifyAccountInput.language("verify_email_email_header")}
${this.verifyAccountInput.language("hi_user_name",{name:this.verifyAccountInput.user.name})},
${this.verifyAccountInput.language("verify_email_email_body",{appName:i.Q})}
${this.verifyAccountInput.language("verify_email_email_link_text")}
${this.verifyAccountInput.verificationEmailLink}
${this.verifyAccountInput.language("happy_scheduling")} ${this.verifyAccountInput.language("the_calcom_team",{companyName:i.M})}
`.replace(/(<([^>]+)>)/gi,"")}}e.s(["f",0,c]),a()}catch(e){a(e)}},!1),419919,e=>e.a(async(t,a)=>{try{var i=e.i(480485),n=e.i(146390),s=e.i(545132),r=t([n,s]);[n,s]=r.then?(await r)():r;class c extends s.f{verifyAccountInput;constructor(e){super(),this.name="SEND_ACCOUNT_VERIFY_EMAIL",this.verifyAccountInput=e}async getNodeMailerPayload(){return{to:`${this.verifyAccountInput.user.name} <${this.verifyAccountInput.user.email}>`,from:`${i.g} <${this.getMailerOptions().from}>`,subject:this.verifyAccountInput.hideLogo?this.verifyAccountInput.language("verify_email_subject_no_branding"):this.verifyAccountInput.language(`verify_email_subject${this.verifyAccountInput.isVerifyingEmail?"_verifying_email":""}`,{appName:i.Q}),html:await (0,n.f)("VerifyEmailByCode",this.verifyAccountInput),text:this.getTextBody()}}getTextBody(){let e=this.verifyAccountInput.hideLogo?this.verifyAccountInput.language("verify_email_subject_no_branding"):this.verifyAccountInput.language(`verify_email_subject${this.verifyAccountInput.isVerifyingEmail?"_verifying_email":""}`,{appName:i.Q}),t=this.verifyAccountInput.hideLogo?"":`${this.verifyAccountInput.language("happy_scheduling")} ${this.verifyAccountInput.language("the_calcom_team",{companyName:i.M})}`;return`
${e}
${this.verifyAccountInput.language("verify_email_email_header")}
${this.verifyAccountInput.language("hi_user_name",{name:this.verifyAccountInput.user.name})},
${this.verifyAccountInput.language("verify_email_by_code_email_body")}
${this.verifyAccountInput.verificationEmailCode}
${t}
`.replace(/(<([^>]+)>)/gi,"")}}e.s(["f",0,c]),a()}catch(e){a(e)}},!1),357565,e=>e.a(async(t,a)=>{try{var i=e.i(480485),n=e.i(146390),s=e.i(545132),r=t([n,s]);[n,s]=r.then?(await r)():r;class c extends s.f{changeEvent;constructor(e){super(),this.name="SEND_ACCOUNT_VERIFY_EMAIL",this.changeEvent=e}async getNodeMailerPayload(){return{to:`${this.changeEvent.user.name} <${this.changeEvent.user.emailTo}>`,from:`${i.g} <${this.getMailerOptions().from}>`,subject:this.changeEvent.language("change_of_email",{appName:i.Q}),html:await (0,n.f)("VerifyEmailChangeEmail",this.changeEvent),text:this.getTextBody()}}getTextBody(){return`
${this.changeEvent.language("verify_email_subject",{appName:i.Q})}
${this.changeEvent.language("verify_email_email_header")}
${this.changeEvent.language("hi_user_name",{name:this.changeEvent.user.name})},
${this.changeEvent.language("verify_email_change_description",{appName:i.Q})}
${this.changeEvent.language("old_email_address")}
${this.changeEvent.user.emailFrom},
${this.changeEvent.language("new_email_address")}
${this.changeEvent.user.emailTo},
${this.changeEvent.verificationEmailLink}
${this.changeEvent.language("happy_scheduling")} ${this.changeEvent.language("the_calcom_team",{companyName:i.M})}
`.replace(/(<([^>]+)>)/gi,"")}}e.s(["f",0,c]),a()}catch(e){a(e)}},!1),555520,e=>e.a(async(t,a)=>{try{var i=e.i(480485),n=e.i(146390),s=e.i(545132),r=t([n,s]);[n,s]=r.then?(await r)():r;class c extends s.f{passwordEvent;constructor(e){super(),this.name="SEND_PASSWORD_RESET_EMAIL",this.passwordEvent=e}async getNodeMailerPayload(){return{to:`${this.passwordEvent.user.name} <${this.passwordEvent.user.email}>`,from:`${i.g} <${this.getMailerOptions().from}>`,subject:this.passwordEvent.language("reset_password_subject",{appName:i.Q}),html:await (0,n.f)("ForgotPasswordEmail",this.passwordEvent),text:this.getTextBody()}}getTextBody(){return`
${this.passwordEvent.language("reset_password_subject",{appName:i.Q})}
${this.passwordEvent.language("hi_user_name",{name:this.passwordEvent.user.name})},
${this.passwordEvent.language("someone_requested_password_reset")}
${this.passwordEvent.language("change_password")}: ${this.passwordEvent.resetLink}
${this.passwordEvent.language("password_reset_instructions")}
${this.passwordEvent.language("have_any_questions")} ${this.passwordEvent.language("contact_our_support_team")}
`.replace(/(<([^>]+)>)/gi,"")}}e.s(["f",0,c]),a()}catch(e){a(e)}},!1)]})();

//# sourceMappingURL=packages_emails_0zvki8cenawx3._.js.map