<div class="form form_contact">
  <fieldset>
    <COG:COGFormValidationSummary_V1 ID="COGFormValidationSummary_V1" runat="server" Visible="False" />

    <span style="display: none;">
        <COG:COGFormField_V1 ID="ContactField" runat="server" FieldType="TextBox" />
        <COG:COGFormField_V1 ID="Current_Url" runat="server" FieldType="TextBox" Visible="False" />
        <COG:COGFormField_V1 ID="Referral_Url" runat="server" FieldType="TextBox" Visible="False" />
        <COG:COGFormField_V1 ID="Interest" runat="server" FieldType="TextBox" />
    </span>

    <legend>Contact Us</legend>
    <div class="form-group clearfix">
      <label for="Enquiry_Type_Enquiry_Type" class="control-label">Nature of Enquiry <span class="required">*</span></label>
      <COG:COGFormField_V1 ID="Enquiry_Type" runat="server" FieldType="DEALERENQUIRYLIST" RequiredField="true" CssClass="input input--full-width" ThankyouPageQuerystring="EnquiryType" />
    </div>
    <!-- MAKE & MODEL FIELDS IF PART OF QUERY STRING -->
    <% If Request("Make") <> "" Then %>
      <div class="form-group clearfix">
        <label for="Make_Make" class="control-label">Make</label>
        <COG:COGFormField_V1 ID="Make" runat="server" FieldType="TextBox" CssClass="input input--full-width" ThankyouPageQuerystring="Make" />
      </div>

      <div class="form-group clearfix">
        <label for="Model_Model" class="control-label">Model</label>
        <COG:COGFormField_V1 ID="Model" runat="server" FieldType="TextBox" CssClass="input input--full-width" ThankyouPageQuerystring="Model" />
      </div>

      <div class="form-group clearfix">
        <label for="Reg_Reg" class="control-label">Registration Number</label>
        <COG:COGFormField_V1 ID="Reg" runat="server" FieldType="TextBox" CssClass="input input--full-width" ThankyouPageQuerystring="Reg" />
      </div>
    <% End If %>
    <div class="form-group clearfix">
      <label for="Dealership_Dealership" class="control-label">Send Enquiry to <span class="required">*</span></label>
      <COG:COGFormField_V1 ID="Dealership" runat="server" FieldType="DEALERLIST" RequiredField="true" CssClass="input input--full-width" ThankyouPageQuerystring="DealerID" />
    </div>
    <div class="form-group clearfix">
      <label for="Client_Name_Client_Name" class="control-label">Your Name <span class="required">*</span></label>
      <COG:COGFormField_V1 ID="Client_Name" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width" BlueskyLMSField="ContactName" Autocomplete="name" />
    </div>
    <div class="form-group clearfix">
      <label for="Email_Address_Email_Address" class="control-label">Email Address <span class="required">*</span></label>
      <COG:COGFormField_V1 ID="Email_Address" runat="server" FieldType="TextBox" CssClass="input input--full-width input-type-email" RequiredField="true" Autocomplete="email" />
    </div>
    <div class="form-group clearfix">
      <label for="Phone_Number_Phone_Number" class="control-label">Telephone Number <span class="required">*</span></label>
      <COG:COGFormField_V1 ID="Phone_Number" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width input-type-tel" BlueskyLMSField="ContactTelephone1" Autocomplete="tel" />
    </div>
    <div class="form-group clearfix">
      <label for="Company_Company" class="control-label">Company</label>
      <COG:COGFormField_V1 ID="Company" runat="server" FieldType="TextBox" CssClass="input input--full-width" Autocomplete="organization" />
    </div>
    <!-- SERVICE / PARTS FIELDS IF ENQUIRY TYPE SELECTED FROM DROPDOWN -->
    <% If Enquiry_Type.DaValue.ToUpper="SERVICE BOOKING" Or Enquiry_Type.DaValue.ToUpper="MOT BOOKING" Then %>
      <div class="form-group clearfix">
        <label for="PreferredDate_PreferredDate" class="control-label">Preferred Date</label>
        <COG:COGFormField_V1 ID="PreferredDate" runat="server" FieldType="TextBox" DateSelect="true" CssClass="input input--full-width" />
      </div>
      <div class="form-group clearfix">
        <label for="PreferredTime_PreferredTime" class="control-label">Preferred Time</label>
        <COG:COGFormField_V1 ID="PreferredTime" runat="server" FieldType="TextBox" CssClass="input input--full-width" />
      </div>
    <% End If %>
    <div class="form-group clearfix">
      <label for="Comments_Comments" class="control-label">Your Enquiry</label>
      <COG:COGFormField_V1 ID="Comments" runat="server" FieldType="TextBox" TextBoxRows="5" CssClass="input input--full-width" BlueskyLMSField="EnquiryText" />
    </div>
    <div class="form-group clearfix">
      <p>Please select all the methods by which you are happy to be contacted by #sitename# in future:</p>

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
    <div class="form-group clearfix">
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
