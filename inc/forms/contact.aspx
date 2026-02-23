<script runat="server">
  ReadOnly _cogCmscontactUsForm As CogCmsPanelItem = CmsPanelService.GetPanel("contactUsForm")
</script>

<div class="form form_contact contact-us-form">
  <fieldset>
    <COG:COGFormValidationSummary_V1 ID="COGFormValidationSummary_V1" runat="server" Visible="False" />

    <span style="display: none;">
        <COG:COGFormField_V1 ID="ContactField" runat="server" FieldType="TextBox" />
        <COG:COGFormField_V1 ID="Current_Url" runat="server" FieldType="TextBox" Visible="False" />
        <COG:COGFormField_V1 ID="Referral_Url" runat="server" FieldType="TextBox" Visible="False" />
        <COG:COGFormField_V1 ID="Interest" runat="server" FieldType="TextBox" />
    </span>
    
    <div class="form__field contact-us-form__field">
      <label for="Enquiry_Type_Enquiry_Type" class="form__label contact-us-form__label">Nature of Enquiry <span class="required">*</span></label>
      <COG:COGFormField_V1 ID="Enquiry_Type" runat="server" FieldType="DEALERENQUIRYLIST" RequiredField="true" CssClass="input input--full-width form__input contact-us-form__input" ThankyouPageQuerystring="EnquiryType" />
    </div>
    <!-- MAKE & MODEL FIELDS IF PART OF QUERY STRING -->
    <% If Request("Make") <> "" Then %>
      <div class="form__field contact-us-form__field">
        <label for="Make_Make" class="form__label contact-us-form__label">Make</label>
        <COG:COGFormField_V1 ID="Make" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input contact-us-form__input" ThankyouPageQuerystring="Make" />
      </div>

      <div class="form__field contact-us-form__field">
        <label for="Model_Model" class="form__label contact-us-form__label">Model</label>
        <COG:COGFormField_V1 ID="Model" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input contact-us-form__input" ThankyouPageQuerystring="Model" />
      </div>

      <div class="form__field contact-us-form__field">
        <label for="Reg_Reg" class="form__label contact-us-form__label">Registration Number</label>
        <COG:COGFormField_V1 ID="Reg" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input contact-us-form__input" ThankyouPageQuerystring="Reg" />
      </div>
    <% End If %>
    <div class="form__field contact-us-form__field">
      <label for="Dealership_Dealership" class="form__label contact-us-form__label">Send Enquiry to <span class="required">*</span></label>
      <COG:COGFormField_V1 ID="Dealership" runat="server" FieldType="DEALERLIST" RequiredField="true" CssClass="input input--full-width form__input contact-us-form__input" ThankyouPageQuerystring="DealerID" />
    </div>
    <div class="form__field contact-us-form__field">
      <label for="Client_Name_Client_Name" class="form__label contact-us-form__label">Your Name <span class="required">*</span></label>
      <COG:COGFormField_V1 ID="Client_Name" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width form__input contact-us-form__input" BlueskyLMSField="ContactName" Autocomplete="name" />
    </div>
    <div class="form__field contact-us-form__field">
      <label for="Email_Address_Email_Address" class="form__label contact-us-form__label">Email Address <span class="required">*</span></label>
      <COG:COGFormField_V1 ID="Email_Address" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input contact-us-form__input input-type-email" RequiredField="true" Autocomplete="email" />
    </div>
    <div class="form__field contact-us-form__field">
      <label for="Phone_Number_Phone_Number" class="form__label contact-us-form__label">Telephone Number <span class="required">*</span></label>
      <COG:COGFormField_V1 ID="Phone_Number" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width form__input contact-us-form__input input-type-tel" BlueskyLMSField="ContactTelephone1" Autocomplete="tel" />
    </div>
    <div class="form__field contact-us-form__field">
      <label for="Company_Company" class="form__label contact-us-form__label">Company</label>
      <COG:COGFormField_V1 ID="Company" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input contact-us-form__input" Autocomplete="organization" />
    </div>

    <!-- SERVICE / PARTS FIELDS IF ENQUIRY TYPE SELECTED FROM DROPDOWN -->
    <% If Enquiry_Type.DaValue.ToUpper="SERVICE BOOKING" Or Enquiry_Type.DaValue.ToUpper="MOT BOOKING" Then %>
      <div class="form__field contact-us-form__field">
        <label for="PreferredDate_PreferredDate" class="form__label contact-us-form__label">Preferred Date</label>
        <COG:COGFormField_V1 ID="PreferredDate" runat="server" FieldType="TextBox" DateSelect="true" CssClass="input input--full-width form__input contact-us-form__input" />
      </div>
      <div class="form__field contact-us-form__field">
        <label for="PreferredTime_PreferredTime" class="form__label contact-us-form__label">Preferred Time</label>
        <COG:COGFormField_V1 ID="PreferredTime" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input contact-us-form__input" />
      </div>
    <% End If %>

    <div class="form__field contact-us-form__field">
      <label for="Comments_Comments" class="form__label contact-us-form__label">Your Enquiry</label>
      <COG:COGFormField_V1 ID="Comments" runat="server" FieldType="TextBox" TextBoxRows="5" CssClass="input input--full-width form__input contact-us-form__input" BlueskyLMSField="EnquiryText" />
    </div>
    <div class="form__field contact-us-form__field">

      <%=_cogCmscontactUsForm.Grid %>

      <div class="form-check form-check-inline">
        <COG:COGFormField_V1 ID="PostOptIn" runat="server" FieldType="Checkbox" CSSClass="form-check-input" ThankyouPageQuerystring="PostOptIn" />
        <label class="form-check-label" for="PostOptIn_PostOptIn">Letter</label>
      </div>
      <div class="form-check form-check-inline">
        <COG:COGFormField_V1 ID="SMSOptIn" runat="server" FieldType="Checkbox" CSSClass="form-check-input" ThankyouPageQuerystring="SMSOptIn" />
        <label class="form-check-label" for="SMSOptIn_SMSOptIn">SMS</label>
      </div>
      <div class="form-check form-check-inline">
        <COG:COGFormField_V1 ID="PhoneOptIn" runat="server" FieldType="Checkbox" CSSClass="form-check-input" ThankyouPageQuerystring="PhoneOptIn" />
        <label class="form-check-label" for="PhoneOptIn_PhoneOptIn">Phone</label>
      </div>
      <div class="form-check form-check-inline">
        <COG:COGFormField_V1 ID="EmailOptIn" runat="server" FieldType="Checkbox" CSSClass="form-check-input" ThankyouPageQuerystring="EmailOptIn" />
        <label class="form-check-label" for="EmailOptIn_EmailOptIn">Email</label>
      </div>
    </div>
    <div class="form__field contact-us-form__field">
        <COG:COGFormSubmit_V1
          ID="COGFormSubmit"
          URLField="Current_Url"
          ReferralUrlField="Referral_Url"
          ThankyouPage="/thankyou.aspx"
          DealerEnquiryField="Enquiry_Type"
          DealerField="Dealership"
          ClientEmailField="Email_Address"
          EmailToClientSubject="Thank you for your enquiry with #sitename#"
          UseEnquiryTypeAsDealerSubject="True"
          SendEmailFromClientAddress="true"
          EmailToCustomerTemplate="/COGTemplates/Emails/GeneralToClient.htm"
          EmailToDealerShipTemplate="/COGTemplates/Emails/GeneralToDealer.htm"
          runat="server"
          CSSClass="btn btn--primary gtm-track--submit_contact"
          ButtonText="Send your enquiry"
          NoBots="true"
          SendToBlueskyLMS="True"
        />
    </div>

  </fieldset>
</div>
