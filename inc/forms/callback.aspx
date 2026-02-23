<COG:COGFormValidationSummary_V1 ID="COGFormValidationSummary_V1"
    runat="server"
    Visible="False" />
<%  dim currentdealer = DealerID.Text
	Dealership.DaValue = currentdealer
	Dealership.LoadData()
%>
<%  'Populate Interest text input field with vehicle data'
	dim currentvehicle = Manufacturer.Text & " " & Model.Text & " " & Version.Text & " - &pound;" & Price.Text
	Interest.DaValue =  currentvehicle
	Interest.LoadData()
%>
<form>
    <span style="display:none;">
        <COG:COGFormField_V1 ID="ContactField"
            runat="server"
            FieldType="TextBox" />
        <COG:COGFormField_V1 ID="Enquiry_Type"
            runat="server"
            FieldType="DEALERENQUIRYLIST"
            DaValue="Call Back Request"
            ThankyouPageQuerystring="EnquiryType" />
        <COG:COGFormField_V1 ID="Dealership"
            runat="server"
            FieldType="DEALERLIST"
            ThankyouPageQuerystring="DealerID" />
        <COG:COGFormField_V1 ID="Interest"
            runat="server"
            FieldType="TextBox"
            ThankyouPageQuerystring="Interest" />
        <COG:COGFormField_V1 ID="Current_Url"
            runat="server"
            FieldType="TextBox"
            Visible="False" />
        <COG:COGFormField_V1 ID="Referral_Url"
            runat="server"
            FieldType="TextBox"
            Visible="False" />
    </span>
    <div class="mb-3">
        <label class="form-label"
            for="Client_Name">Client Name <span class="required">*</span></label>
        <COG:COGFormField_V1 ID="Client_Name"
            runat="server"
            FieldType="TextBox"
            RequiredField="true"
            Watermark="Your Name"
            CssClass="form-control"
            BlueskyLMSField="ContactName" />
    </div>
    <div class="mb-3">
        <label class="form-label"
            for="Email_Address">Email Address <span class="required">*</span></label>
        <COG:COGFormField_V1 ID="Email_Address"
            runat="server"
            FieldType="TextBox"
            RequiredField="true"
            Watermark="Your Email Address"
            CssClass="form-control" />
    </div>
    <div class="mb-3">
        <label class="form-label"
            for="Phone_Number">Phone Number <span class="required">*</span></label>
        <COG:COGFormField_V1 ID="Phone_Number"
            runat="server"
            FieldType="TextBox"
            RequiredField="true"
            Watermark="Your Telephone Number"
            CssClass="form-control"
            BlueskyLMSField="ContactTelephone1"
            ValidationExpression="^[0-9\s\-\(\)\+]+$" />
    </div>
    <COG:COGFormSubmit_V1 ID="COGFormSubmit1"
        ThankyouPage="/thank-you/"
        URLField="Current_Url"
        ReferralUrlField="Referral_Url"
        DealerEnquiryField="Enquiry_Type"
        DealerField="Dealership"
        ClientEmailField="Email_Address"
        EmailToClientSubject="Your Enquiry"
        SendEmailFromClientAddress="False"
        EmailToDealershipSubject="Request a Call Back"
        EmailToCustomerTemplate="/COGTemplates/Emails/GeneralToClient.html"
        EmailToDealerShipTemplate="/COGTemplates/Emails/CallbackToDealer.html"
        runat="server"
        CSSClass="btn btn-primary gtm-track--submit_callback"
        ButtonText="Send Enquiry"
        NoBots="true"
        SendToBlueskyLMS="True" />
</form>