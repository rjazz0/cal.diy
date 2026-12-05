module.exports=[749202,e=>{"use strict";var t=e.i(665670),a=e.i(310227),i=e.i(471723);class n extends i.f{passwordEvent;constructor(e){super(),this.name="SEND_PASSWORD_RESET_EMAIL",this.passwordEvent=e}async getNodeMailerPayload(){return{to:`${this.passwordEvent.user.name} <${this.passwordEvent.user.email}>`,from:`${t.g} <${this.getMailerOptions().from}>`,subject:this.passwordEvent.language("reset_password_subject",{appName:t.Q}),html:await (0,a.f)("ForgotPasswordEmail",this.passwordEvent),text:this.getTextBody()}}getTextBody(){return`
${this.passwordEvent.language("reset_password_subject",{appName:t.Q})}
${this.passwordEvent.language("hi_user_name",{name:this.passwordEvent.user.name})},
${this.passwordEvent.language("someone_requested_password_reset")}
${this.passwordEvent.language("change_password")}: ${this.passwordEvent.resetLink}
${this.passwordEvent.language("password_reset_instructions")}
${this.passwordEvent.language("have_any_questions")} ${this.passwordEvent.language("contact_our_support_team")}
`.replace(/(<([^>]+)>)/gi,"")}}var s=i;class r extends s.f{verifyAccountInput;constructor(e){super(),this.name="SEND_ACCOUNT_VERIFY_EMAIL",this.verifyAccountInput=e}async getNodeMailerPayload(){let e=this.verifyAccountInput.isSecondaryEmailVerification?"verify_email_email_header":"verify_email_subject";return{to:`${this.verifyAccountInput.user.name} <${this.verifyAccountInput.user.email}>`,from:`${t.g} <${this.getMailerOptions().from}>`,subject:this.verifyAccountInput.language(e,{appName:t.Q}),html:await (0,a.f)("VerifyAccountEmail",this.verifyAccountInput),text:this.getTextBody()}}getTextBody(){return`
${this.verifyAccountInput.language("verify_email_subject",{appName:t.Q})}
${this.verifyAccountInput.language("verify_email_email_header")}
${this.verifyAccountInput.language("hi_user_name",{name:this.verifyAccountInput.user.name})},
${this.verifyAccountInput.language("verify_email_email_body",{appName:t.Q})}
${this.verifyAccountInput.language("verify_email_email_link_text")}
${this.verifyAccountInput.verificationEmailLink}
${this.verifyAccountInput.language("happy_scheduling")} ${this.verifyAccountInput.language("the_calcom_team",{companyName:t.M})}
`.replace(/(<([^>]+)>)/gi,"")}}var u=i;class c extends u.f{verifyAccountInput;constructor(e){super(),this.name="SEND_ACCOUNT_VERIFY_EMAIL",this.verifyAccountInput=e}async getNodeMailerPayload(){return{to:`${this.verifyAccountInput.user.name} <${this.verifyAccountInput.user.email}>`,from:`${t.g} <${this.getMailerOptions().from}>`,subject:this.verifyAccountInput.hideLogo?this.verifyAccountInput.language("verify_email_subject_no_branding"):this.verifyAccountInput.language(`verify_email_subject${this.verifyAccountInput.isVerifyingEmail?"_verifying_email":""}`,{appName:t.Q}),html:await (0,a.f)("VerifyEmailByCode",this.verifyAccountInput),text:this.getTextBody()}}getTextBody(){let e=this.verifyAccountInput.hideLogo?this.verifyAccountInput.language("verify_email_subject_no_branding"):this.verifyAccountInput.language(`verify_email_subject${this.verifyAccountInput.isVerifyingEmail?"_verifying_email":""}`,{appName:t.Q}),a=this.verifyAccountInput.hideLogo?"":`${this.verifyAccountInput.language("happy_scheduling")} ${this.verifyAccountInput.language("the_calcom_team",{companyName:t.M})}`;return`
${e}
${this.verifyAccountInput.language("verify_email_email_header")}
${this.verifyAccountInput.language("hi_user_name",{name:this.verifyAccountInput.user.name})},
${this.verifyAccountInput.language("verify_email_by_code_email_body")}
${this.verifyAccountInput.verificationEmailCode}
${a}
`.replace(/(<([^>]+)>)/gi,"")}}var o=i;class g extends o.f{changeEvent;constructor(e){super(),this.name="SEND_ACCOUNT_VERIFY_EMAIL",this.changeEvent=e}async getNodeMailerPayload(){return{to:`${this.changeEvent.user.name} <${this.changeEvent.user.emailTo}>`,from:`${t.g} <${this.getMailerOptions().from}>`,subject:this.changeEvent.language("change_of_email",{appName:t.Q}),html:await (0,a.f)("VerifyEmailChangeEmail",this.changeEvent),text:this.getTextBody()}}getTextBody(){return`
${this.changeEvent.language("verify_email_subject",{appName:t.Q})}
${this.changeEvent.language("verify_email_email_header")}
${this.changeEvent.language("hi_user_name",{name:this.changeEvent.user.name})},
${this.changeEvent.language("verify_email_change_description",{appName:t.Q})}
${this.changeEvent.language("old_email_address")}
${this.changeEvent.user.emailFrom},
${this.changeEvent.language("new_email_address")}
${this.changeEvent.user.emailTo},
${this.changeEvent.verificationEmailLink}
${this.changeEvent.language("happy_scheduling")} ${this.changeEvent.language("the_calcom_team",{companyName:t.M})}
`.replace(/(<([^>]+)>)/gi,"")}}let h=e=>new Promise((t,a)=>{try{let a=e();t(a.sendEmail())}catch(t){a(console.error(`${e.constructor.name}.sendEmail failed`,t))}}),l=async e=>{await h(()=>new n(e))},m=async e=>{await h(()=>new r(e))},p=async e=>{await h(()=>new c(e))},_=async e=>{await h(()=>new g(e))};e.s(["sendChangeOfEmailVerificationLink",0,_,"sendEmailVerificationCode",0,p,"sendEmailVerificationLink",0,m,"sendPasswordResetEmail",0,l],749202)}];

//# sourceMappingURL=packages_emails_auth-email-service_ts_152w9gsqq_x46._.js.map