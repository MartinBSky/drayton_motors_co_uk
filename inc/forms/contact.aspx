<script runat="server">
  ReadOnly _cogCmscontactUsForm As CogCmsPanelItem = CmsPanelService.GetPanel("contactUsForm")
</script>

<div class="form_contact contact-us-form">
  <fieldset>
    <COG:COGFormValidationSummary_V1
      ID="COGFormValidationSummary_V1"
      runat="server"
      Visible="False"
    />

    <span style="display: none">
      <COG:COGFormField_V1
        ID="ContactField"
        runat="server"
        FieldType="TextBox"
      />
      <COG:COGFormField_V1
        ID="Current_Url"
        runat="server"
        FieldType="TextBox"
        Visible="False"
      />
      <COG:COGFormField_V1
        ID="Referral_Url"
        runat="server"
        FieldType="TextBox"
        Visible="False"
      />
      <COG:COGFormField_V1 ID="Interest" runat="server" FieldType="TextBox" />
    </span>

    <div class="mb-3">
      <label for="Enquiry_Type_Enquiry_Type" class="form-label"
        >Nature of Enquiry <span class="required">*</span></label
      >
      <COG:COGFormField_V1
        ID="Enquiry_Type"
        runat="server"
        FieldType="DEALERENQUIRYLIST"
        RequiredField="true"
        CssClass="form-select"
        ThankyouPageQuerystring="EnquiryType"
      />
    </div>
    <!-- MAKE & MODEL FIELDS IF PART OF QUERY STRING -->
    <% If Request("Make") <> "" Then %>
    <div class="mb-3">
      <label for="Make_Make" class="form-label">Make</label>
      <COG:COGFormField_V1
        ID="Make"
        runat="server"
        FieldType="TextBox"
        CssClass="form-select"
        ThankyouPageQuerystring="Make"
      />
    </div>

    <div class="mb-3">
      <label for="Model_Model" class="form-label">Model</label>
      <COG:COGFormField_V1
        ID="Model"
        runat="server"
        FieldType="TextBox"
        CssClass="form-control"
        ThankyouPageQuerystring="Model"
      />
    </div>

    <div class="mb-3">
      <label for="Reg_Reg" class="form-label">Registration Number</label>
      <COG:COGFormField_V1
        ID="Reg"
        runat="server"
        FieldType="TextBox"
        CssClass="form-control"
        ThankyouPageQuerystring="Reg"
      />
    </div>
    <% End If %>
    <div class="mb-3">
      <label for="Dealership_Dealership" class="form-label"
        >Send Enquiry to <span class="required">*</span></label
      >
      <COG:COGFormField_V1
        ID="Dealership"
        runat="server"
        FieldType="DEALERLIST"
        RequiredField="true"
        CssClass="form-select"
        ThankyouPageQuerystring="DealerID"
      />
    </div>
    <div class="mb-3">
      <label for="Client_Name_Client_Name" class="form-label"
        >Your Name <span class="required">*</span></label
      >
      <COG:COGFormField_V1
        ID="Client_Name"
        runat="server"
        FieldType="TextBox"
        RequiredField="true"
        CssClass="form-control"
        BlueskyLMSField="ContactName"
        Autocomplete="name"
      />
    </div>
    <div class="mb-3">
      <label for="Email_Address_Email_Address" class="form-label"
        >Email Address <span class="required">*</span></label
      >
      <COG:COGFormField_V1
        ID="Email_Address"
        runat="server"
        FieldType="TextBox"
        CssClass="form-control"
        RequiredField="true"
        Autocomplete="email"
      />
    </div>
    <div class="mb-3">
      <label for="Phone_Number_Phone_Number" class="form-label"
        >Telephone Number <span class="required">*</span></label
      >
      <COG:COGFormField_V1
        ID="Phone_Number"
        runat="server"
        FieldType="TextBox"
        RequiredField="true"
        CssClass="form-control"
        BlueskyLMSField="ContactTelephone1"
        Autocomplete="tel"
      />
    </div>
    <div class="mb-3">
      <label for="Company_Company" class="form-label">Company</label>
      <COG:COGFormField_V1
        ID="Company"
        runat="server"
        FieldType="TextBox"
        CssClass="form-control"
        Autocomplete="organization"
      />
    </div>

    <!-- SERVICE / PARTS FIELDS IF ENQUIRY TYPE SELECTED FROM DROPDOWN -->
    <% If Enquiry_Type.DaValue.ToUpper="SERVICE BOOKING" Or
    Enquiry_Type.DaValue.ToUpper="MOT BOOKING" Then %>
    <div class="mb-3">
      <label for="PreferredDate_PreferredDate" class="form-label"
        >Preferred Date</label
      >
      <COG:COGFormField_V1
        ID="PreferredDate"
        runat="server"
        FieldType="TextBox"
        DateSelect="true"
        CssClass="form-control"
      />
    </div>
    <div class="mb-3">
      <label for="PreferredTime_PreferredTime" class="form-label"
        >Preferred Time</label
      >
      <COG:COGFormField_V1
        ID="PreferredTime"
        runat="server"
        FieldType="TextBox"
        CssClass="form-control"
      />
    </div>
    <% End If %>

    <div class="mb-3">
      <label for="Comments_Comments" class="form-label">Your Enquiry</label>
      <COG:COGFormField_V1
        ID="Comments"
        runat="server"
        FieldType="TextBox"
        TextBoxRows="5"
        CssClass="form-control"
        BlueskyLMSField="EnquiryText"
      />
    </div>
    <div class="mb-3">
      <%=_cogCmscontactUsForm.Grid %>

      <div class="form-check">
        <COG:COGFormField_V1
          ID="PostOptIn"
          runat="server"
          FieldType="Checkbox"
          CSSClass="cog-form-check-input"
          ThankyouPageQuerystring="PostOptIn"
        />
        <label class="form-check-label" for="PostOptIn_PostOptIn">Letter</label>
      </div>
      <div class="form-check">
        <COG:COGFormField_V1
          ID="SMSOptIn"
          runat="server"
          FieldType="Checkbox"
          CSSClass="cog-form-check-input"
          ThankyouPageQuerystring="SMSOptIn"
        />
        <label class="form-check-label" for="SMSOptIn_SMSOptIn">SMS</label>
      </div>
      <div class="form-check">
        <COG:COGFormField_V1
          ID="PhoneOptIn"
          runat="server"
          FieldType="Checkbox"
          CSSClass="cog-form-check-input"
          ThankyouPageQuerystring="PhoneOptIn"
        />
        <label class="form-check-label" for="PhoneOptIn_PhoneOptIn"
          >Phone</label
        >
      </div>
      <div class="form-check">
        <COG:COGFormField_V1
          ID="EmailOptIn"
          runat="server"
          FieldType="Checkbox"
          CSSClass="cog-form-check-input"
          ThankyouPageQuerystring="EmailOptIn"
        />
        <label class="form-check-label" for="EmailOptIn_EmailOptIn"
          >Email</label
        >
      </div>
    </div>
    <div class="mb-3">
      <!-- Please do not change the SendEmailFromClientAddress without talking to a senior first. -->
      <COG:COGFormSubmit_V1
        ID="COGFormSubmit"
        URLField="Current_Url"
        ReferralUrlField="Referral_Url"
        ThankyouPage="/thankyou.aspx"
        DealerEnquiryField="Enquiry_Type"
        DealerField="Dealership"
        UseDealerIDInQueryString="True"
        ClientEmailField="Email_Address"
        EmailToClientSubject="Thank you for your enquiry with #sitename#"
        UseEnquiryTypeAsDealerSubject="True"
        SendEmailFromClientAddress="false" 
        EmailToCustomerTemplate="/COGTemplates/Emails/GeneralToClient.htm"
        EmailToDealerShipTemplate="/COGTemplates/Emails/GeneralToDealer.htm"
        runat="server"
        CSSClass="btn btn-primary gtm-track--submit_contact"
        ButtonText="Send your enquiry"
        NoBots="true"
        SendToBlueskyLMS="True"
      />
    </div>
  </fieldset>
</div>
