<div class="form">
    <COG:COGFormValidationSummary_V1 ID="COGFormValidationSummary_V1"
        runat="server"
        Visible="False" />
    <span style="display: none;">
        <COG:COGFormField_V1 ID="ContactField"
            runat="server"
            FieldType="TextBox" />
        <COG:COGFormField_V1 ID="Current_Url"
            runat="server"
            FieldType="TextBox"
            Visible="False" />
        <COG:COGFormField_V1 ID="Referral_Url"
            runat="server"
            FieldType="TextBox"
            Visible="False" />
    </span>
    <legend>Job Application</legend>
    <div class="mb-3 clearfix">
        <label for="Enquiry_Type"
            class="col-sm-2 control-label">Nature of Enquiry <span class="required">*</span></label>
        <div class="col-sm-10">
            <COG:COGFormField_V1 ID="Enquiry_Type"
                runat="server"
                FieldType="DEALERENQUIRYLIST"
                RequiredField="true"
                CssClass="form-control"
                ThankyouPageQuerystring="EnquiryType" />
        </div>
    </div>
    <div class="mb-3 clearfix">
        <label for="Dealership"
            class="col-sm-2 control-label">Dealership <span class="required">*</span></label>
        <div class="col-sm-10">
            <COG:COGFormField_V1 ID="Dealership"
                runat="server"
                FieldType="DEALERLIST"
                RequiredField="true"
                CssClass="form-control"
                ThankyouPageQuerystring="DealerID" />
        </div>
    </div>
    <div class="mb-3 clearfix">
        <label for="Location"
            class="col-sm-2 control-label">Location <span class="required">*</span></label>
        <div class="col-sm-10">
            <COG:COGFormField_V1 ID="Location"
                runat="server"
                FieldType="TextBox"
                CssClass="form-control"
                RequiredField="true" />
        </div>
    </div>
    <div class="mb-3 clearfix">
        <label for="Client_Name"
            class="col-sm-2 control-label">Your Name <span class="required">*</span></label>
        <div class="col-sm-10">
            <COG:COGFormField_V1 ID="Client_Name"
                runat="server"
                FieldType="TextBox"
                RequiredField="true"
                CssClass="form-control"
                BlueskyLMSField="ContactName" />
        </div>
    </div>
    <div class="mb-3 clearfix">
        <label for="Email_Address"
            class="col-sm-2 control-label">Email Address <span class="required">*</span></label>
        <div class="col-sm-10">
            <COG:COGFormField_V1 ID="Email_Address"
                runat="server"
                FieldType="TextBox"
                CssClass="form-control input-type-email"
                RequiredField="true" />
        </div>
    </div>
    <div class="mb-3 clearfix">
        <label for="Phone_Number"
            class="col-sm-2 control-label">Telephone Number <span class="required">*</span></label>
        <div class="col-sm-10">
            <COG:COGFormField_V1 ID="Phone_Number"
                runat="server"
                FieldType="TextBox"
                RequiredField="true"
                CssClass="form-control input-type-tel"
                BlueskyLMSField="ContactTelephone1"
                ValidationExpression="^[0-9\s\-\(\)\+]+$" />
        </div>
    </div>
    <div class="mb-3 clearfix">
        <label for="Comments"
            class="col-sm-2 control-label">Your CV</label>
        <div class="col-sm-10">
            <COG:COGFormField_V1 ID="CV"
                runat="server"
                FieldType="FileUpload"
                CssClass="form-control" />
        </div>
    </div>
    <div class="mb-3 clearfix">
        <label for="Comments"
            class="col-sm-2 control-label">Your Message</label>
        <div class="col-sm-10">
            <COG:COGFormField_V1 ID="Comments"
                runat="server"
                FieldType="TextBox"
                TextBoxRows="5"
                CssClass="form-control"
                BlueskyLMSField="EnquiryText" />
        </div>
    </div>
    <div class="mb-3 clearfix">
        <label for="Job_Reference"
            class="col-sm-2 control-label">Post Applied for</label>
        <div class="col-sm-10">
            <COG:COGFormField_V1 ID="Job_Reference"
                runat="server"
                FieldType="TextBox"
                CssClass="form-control"
                ThankyouPageQuerystring="Interest" />
        </div>
    </div>
    <div class="mb-3 clearfix">
        <div class="col-sm-offset-2 col-sm-10">
            <div class="checkbox">
                <label>
                    <COG:COGFormField_V1 ID="Certify"
                        runat="server"
                        FieldType="Checkbox" /> I certify that the information I have provided on this application is to the best of my knowledge true and accurate. I understand that the failure to disclose information or the provision of false information may result in the withdrawal of any offer of employment, or disciplinary action which may result in the termination of my employment.
                </label>
            </div>
        </div>
    </div>
    <div class="mb-3 clearfix">
        <div class="col-sm-offset-2 col-sm-10">
            <COG:COGFormSubmit_V1 ID="COGFormSubmit"
                ThankyouPage="/careers/application/thank-you/"
                URLField="Current_Url"
                ReferralUrlField="Referral_Url"
                DealerEnquiryField="Enquiry_Type"
                DealerField="Dealership"
                ClientEmailField="Email_Address"
                EmailToClientSubject="Thank you for your enquiry with #sitename#"
                UseEnquiryTypeAsDealerSubject="True"
                SendEmailFromClientAddress="False"
                EmailToCustomerTemplate="/COGTemplates/Emails/GeneralToClient.html"
                EmailToDealerShipTemplate="/COGTemplates/Emails/CareerToDealer.html"
                runat="server"
                CSSClass="btn btn-primary gtm-track--submit_career"
                ButtonText="Submit your application"
                NoBots="true"
                SendToBlueskyLMS="True" />
        </div>
    </div>
</div>