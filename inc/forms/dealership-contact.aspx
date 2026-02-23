<div class="form">
    <fieldset>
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
            <COG:COGFormField_V1 ID="Interest"
                runat="server"
                FieldType="TextBox" />
        </span>
        <% dim textDealership = Dealerships_ID.Text
         Dealership.DaValue = textDealership
         Dealership.LoadData() 
        %>
        <div class="row">
            <div class="col-6 col-lg-4 hide">
                <label for="Dealership_Dealership"
                    class="control-label">Send Enquiry to <span class="required">*</span></label>
                <COG:COGFormField_V1 ID="Dealership"
                    runat="server"
                    FieldType="DEALERLIST"
                    RequiredField="true"
                    CssClass="form-control"
                    ThankyouPageQuerystring="DealerID" />
            </div>
            <div class="col-12 col-sm-6 col-lg-3">
                <label for="Enquiry_Type_Enquiry_Type"
                    class="control-label">Nature of Enquiry <span class="required">*</span></label>
                <COG:COGFormField_V1 ID="Enquiry_Type"
                    runat="server"
                    FieldType="DEALERENQUIRYLIST"
                    RequiredField="true"
                    CssClass="form-control"
                    ThankyouPageQuerystring="EnquiryType" />
            </div>
        </div>
        <div class="row">
            <div class="col-12 col-sm-6 col-lg-4">
                <label for="Client_Name_Client_Name"
                    class="control-label">Your Name <span class="required">*</span></label>
                <COG:COGFormField_V1 ID="Client_Name"
                    runat="server"
                    FieldType="TextBox"
                    RequiredField="true"
                    CssClass="form-control"
                    BlueskyLMSField="ContactName" />
            </div>
            <div class="col-12 col-sm-6 col-lg-4">
                <label for="Email_Address_Email_Address"
                    class="control-label">Email Address <span class="required">*</span></label>
                <COG:COGFormField_V1 ID="Email_Address"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control input-type-email"
                    RequiredField="true" />
            </div>
            <div class="col-12 col-sm-6 col-lg-3">
                <label for="Phone_Number_Phone_Number"
                    class="control-label">Telephone Number <span class="required">*</span></label>
                <COG:COGFormField_V1 ID="Phone_Number"
                    runat="server"
                    FieldType="TextBox"
                    RequiredField="true"
                    CssClass="form-control input-type-tel"
                    BlueskyLMSField="ContactTelephone1"
                    ValidationExpression="^[0-9\s\-\(\)\+]+$" />
            </div>
            <div class="col-12">
                <label for="Comments_Comments"
                    class="control-label">Your Enquiry</label>
                <COG:COGFormField_V1 ID="Comments"
                    runat="server"
                    FieldType="TextBox"
                    TextBoxRows="5"
                    CssClass="form-control"
                    BlueskyLMSField="EnquiryText" />
            </div>
            <div class="col-12">
                <div class="form-check">
                    <COG:COGFormField_V1 ID="PostOptIn"
                        runat="server"
                        FieldType="Checkbox"
                        CSSClass="form-check-input"
                        ThankyouPageQuerystring="PostOptIn" />
                    <label class="form-check-label"
                        for="PostOptIn_PostOptIn">Letter</label>
                </div>
                <div class="form-check">
                    <COG:COGFormField_V1 ID="SMSOptIn"
                        runat="server"
                        FieldType="Checkbox"
                        CSSClass="form-check-input"
                        ThankyouPageQuerystring="SMSOptIn" />
                    <label class="form-check-label"
                        for="SMSOptIn_SMSOptIn">SMS</label>
                </div>
                <div class="form-check">
                    <COG:COGFormField_V1 ID="PhoneOptIn"
                        runat="server"
                        FieldType="Checkbox"
                        CSSClass="form-check-input"
                        ThankyouPageQuerystring="PhoneOptIn" />
                    <label class="form-check-label"
                        for="PhoneOptIn_PhoneOptIn">Phone</label>
                </div>
                <div class="form-check">
                    <COG:COGFormField_V1 ID="EmailOptIn"
                        runat="server"
                        FieldType="Checkbox"
                        CSSClass="form-check-input"
                        ThankyouPageQuerystring="EmailOptIn" />
                    <label class="form-check-label"
                        for="EmailOptIn_EmailOptIn">Email</label>
                </div>
            </div>
            <div class="col-12">
                <!-- Please do not change the SendEmailFromClientAddress without talking to a senior first. -->
                <COG:COGFormSubmit_V1 ID="COGFormSubmit"
                    URLField="Current_Url"
                    ReferralUrlField="Referral_Url"
                    ThankyouPage="/thank-you/default.aspx"
                    DealerEnquiryField="Enquiry_Type"
                    DealerField="Dealership"
                    ClientEmailField="Email_Address"
                    EmailToClientSubject="Thank you for your enquiry with #sitename#"
                    UseEnquiryTypeAsDealerSubject="True"
                    SendEmailFromClientAddress="false"
                    EmailToCustomerTemplate="/COGTemplates/Emails/GeneralToClient.html"
                    EmailToDealerShipTemplate="/COGTemplates/Emails/GeneralToDealer.html"
                    runat="server"
                    CSSClass="btn btn-primary"
                    ButtonText="Send your enquiry"
                    NoBots="true"
                    SendToBlueskyLMS="True" />
            </div>
        </div>
    </fieldset>
</div>