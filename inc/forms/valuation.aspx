<COG:COGFormValidationSummary_V1 ID="COGFormValidationSummary_V1"
    runat="server"
    Visible="False" />
<span style="display:none">
    <COG:COGFormField_V1 ID="ContactField"
        runat="server"
        FieldType="TextBox" />
    <COG:COGFormField_V1 ID="Enquiry_Type"
        runat="server"
        FieldType="DEALERENQUIRYLIST"
        DaValue="General Enquiry"
        ThankyouPageQuerystring="EnquiryType" />
</span>
<h3>Your Personal Details</h3>
<label class="form-label">Name *
    <COG:COGFormField_V1 ID="Client_Name"
        runat="server"
        FieldType="TextBox"
        RequiredField="true"
        BlueskyLMSField="ContactName" />
</label>
<label class="form-label">Address
    <COG:COGFormField_V1 ID="Address"
        runat="server"
        FieldType="TextBox" />
</label>
<label class="form-label">Postcode *
    <COG:COGFormField_V1 ID="Postcode"
        runat="server"
        FieldType="TextBox"
        RequiredField="true" />
</label>
<label class="form-label">Email address *
    <COG:COGFormField_V1 ID="Email_Address"
        runat="server"
        FieldType="TextBox"
        RequiredField="true" />
</label>
<label class="form-label">Telephone *
    <COG:COGFormField_V1 ID="Telephone"
        runat="server"
        FieldType="TextBox"
        RequiredField="true"
        BlueskyLMSField="ContactTelephone1"
        ValidationExpression="^[0-9\s\-\(\)\+]+$" />
</label>
<h3>Vehicle You Are Interested In</h3>
<label class="form-label">Make*
    <COG:COGFormField_V1 ID="Make"
        runat="server"
        FieldType="TextBox"
        ThankyouPageQuerystring="Make" />
</label>
<label class="form-label">Model*
    <COG:COGFormField_V1 ID="Model"
        runat="server"
        FieldType="TextBox"
        ThankyouPageQuerystring="Model" />
</label>
<label class="form-label">Date of Reg*
    <COG:COGFormField_V1 ID="Reg"
        runat="server"
        FieldType="TextBox"
        RequiredField="true"
        ThankyouPageQuerystring="Reg" />
</label>
<label class="form-label">Price*
    <COG:COGFormField_V1 ID="Price"
        runat="server"
        FieldType="TextBox"
        RequiredField="true"
        ThankyouPageQuerystring="Price" />
</label>
<h3>Details of Your Current Vehicle</h3>
<label class="form-label">Manufacturer
    <COG:COGFormField_V1 ID="My_Make"
        runat="server"
        FieldType="TextBox"
        ThankyouPageQuerystring="CurrentMake" />
</label>
<label class="form-label">Model
    <COG:COGFormField_V1 ID="My_Model"
        runat="server"
        FieldType="TextBox"
        ThankyouPageQuerystring="CurrentModel" />
</label>
<label class="form-label">Version
    <COG:COGFormField_V1 ID="My_Version"
        runat="server"
        FieldType="TextBox"
        ThankyouPageQuerystring="CurrentVersion" />
</label>
<label class="form-label">Fuel Type
    <COG:COGFormField_V1 ID="Fuel_Type"
        runat="server"
        FieldType="DropDown"
        DropDownValues="Petrol,Diesel"
        TopDropDownValue="Please choose..."
        ThankyouPageQuerystring="CurrentFuel" />
</label>
<label class="form-label">Colour
    <COG:COGFormField_V1 ID="Colour"
        runat="server"
        FieldType="TextBox" />
</label>
<label class="form-label">Engine Size
    <COG:COGFormField_V1 ID="Engine_Size"
        runat="server"
        FieldType="TextBox" />
</label>
<label class="form-label">Transmission
    <COG:COGFormField_V1 ID="Transmission"
        runat="server"
        FieldType="DropDown"
        DropDownValues="Manual,Automatic"
        TopDropDownValue="Please choose..." />
</label>
<label class="form-label">Reg number *
    <COG:COGFormField_V1 ID="Reg_Number"
        runat="server"
        FieldType="TextBox"
        RequiredField="true"
        ThankyouPageQuerystring="CurrentReg" />
</label>
<label class="form-label">Date first registered
    <COG:COGFormField_V1 ID="First_Registered"
        runat="server"
        FieldType="TextBox" />
</label>
<label class="form-label">Does the vehicle have a current MOT?
    <COG:COGFormField_V1 ID="Valid_mot"
        runat="server"
        FieldType="DropDown"
        DropDownValues="Yes,No"
        TopDropDownValue="Please choose..." />
</label>
<label class="form-label">MOT expiry Date
    <COG:COGFormField_V1 ID="MOT_Date"
        runat="server"
        FieldType="TextBox" />
</label>
<label class="form-label">Road Tax expiry Date
    <COG:COGFormField_V1 ID="tax_date"
        runat="server"
        FieldType="TextBox" />
</label>
<label class="form-label">Current Mileage
    <COG:COGFormField_V1 ID="Mileage"
        runat="server"
        FieldType="TextBox" />
</label>
<label class="form-label">Service history
    <COG:COGFormField_V1 ID="Service_History"
        runat="server"
        FieldType="DropDown"
        DropDownValues="Full,Part,None"
        TopDropDownValue="Please choose..." />
</label>
<label class="form-label">How many former keepers?
    <COG:COGFormField_V1 ID="Former_Keepers"
        runat="server"
        FieldType="DropDown"
        DropDownValues="0,1,2,3,4,5,6,7,8,9,10,More than 10"
        TopDropDownValue="Please choose..." />
</label>
<label class="form-label">Any Optional Extras?
    <COG:COGFormField_V1 ID="optional_extras"
        runat="server"
        FieldType="TextBox"
        TextBoxRows="5" />
</label>
<h3>Vehicle Condition</h3>
<label class="form-label">Bodywork
    <COG:COGFormField_V1 ID="Bodywork_condition"
        runat="server"
        FieldType="DropDown"
        DropDownValues="Good,Average,Poor"
        TopDropDownValue="Please choose..." />
</label>
<label class="form-label">Bodywork Notes
    <COG:COGFormField_V1 ID="Bodywork_notes"
        runat="server"
        FieldType="TextBox"
        TextBoxRows="5" />
</label>
<label class="form-label">Mechanical
    <COG:COGFormField_V1 ID="Mechanical_condition"
        runat="server"
        FieldType="DropDown"
        DropDownValues="Good,Average,Poor"
        TopDropDownValue="Please choose..." />
</label>
<label class="form-label">Mechanical Notes
    <COG:COGFormField_V1 ID="Mechanical_notes"
        runat="server"
        FieldType="TextBox"
        TextBoxRows="5" />
</label>
<label class="form-label">Interior
    <COG:COGFormField_V1 ID="Interior_condition"
        runat="server"
        FieldType="DropDown"
        DropDownValues="Good,Average,Poor"
        TopDropDownValue="Please choose..." />
</label>
<label class="form-label">Interior Notes
    <COG:COGFormField_V1 ID="Interior_notes"
        runat="server"
        FieldType="TextBox"
        TextBoxRows="5"
        BlueskyLMSField="EnquiryText" />
</label>
<label class="form-label">How did you hear about us?
    <COG:COGFormField_V1 ID="Heard_Via"
        runat="server"
        FieldType="DropDown"
        DropDownValues="Newspaper,Website,Friend,Search Engine,Reputation,Radio,Other"
        TopDropDownValue="Please choose..." />
</label>
<p><small>*denotes a required field</small></p>
<COG:COGFormSubmit_V1 ID="COGFormSubmit1"
    ThankyouPage="/thank-you/"
    DealerEnquiryField="Enquiry_Type"
    DealerField="Dealership"
    ClientEmailField="Email_Address"
    EmailToClientSubject="Value My Vehicle Enquiry"
    UsePageTitleAsDealerSubject="True"
    SendEmailFromClientAddress="False"
    EmailToCustomerTemplate="/COGTemplates/EMails/GeneralToClient.html"
    EmailToDealerShipTemplate="/COGTemplates/EMails/ValuationToDealer.html"
    runat="server"
    CSSClass="btn btn-primary gtm-track_form-submit"
    NoBots="true"
    SendToBlueskyLMS="True"
    ButtonText="Get a Valuation" />
<label class="form-label"
    class="optout">By submitting your details, you are indicating your consent to receiving marketing messages from <%=Website_Name.Text%> by post, telephone, fax, email and SMS, unless you have ticked this box to indicate your objection to receiving these messages
    <COG:COGFormField_V1 ID="Optout"
        runat="server"
        FieldType="Checkbox"
        CSSClass="chkbox" />
</label>
<p><small>Every effort is made to ensure all prices provided are correct, however final valuation cannot be confirmed until your vehicle has been inspected and all model and condition information verified. If there are no discrepancies the price will stand. Valuation errors from the automated pricing system will be advised where applicable and a revised valuation issued.</small></p>