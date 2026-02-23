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
        DaValue="Valuation Request"
        ThankyouPageQuerystring="EnquiryType" />
</span>
<div class="form">
    <fieldset class="mb-5">
        <legend class="col-12">
            <h2>
                Your Personal Details
            </h2>
        </legend>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Client_Name_Client_Name"
                class="form-label">Name <span class="required">*</span></label>
            <COG:COGFormField_V1 ID="Client_Name"
                runat="server"
                FieldType="TextBox"
                RequiredField="true"
                CssClass="form-control"
                BlueskyLMSField="ContactName" />
        </div>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Address_Address"
                class="form-label">Address</label>
            <COG:COGFormField_V1 ID="Address"
                runat="server"
                FieldType="TextBox"
                CssClass="form-control" />
        </div>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Postcode_Postcode"
                class="form-label">Postcode <span class="required">*</span></label>
            <COG:COGFormField_V1 ID="Postcode"
                runat="server"
                FieldType="TextBox"
                RequiredField="true"
                CssClass="form-control" />
        </div>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Email_Address_Email_Address"
                class="form-label">Email address <span class="required">*</span></label>
            <COG:COGFormField_V1 ID="Email_Address"
                runat="server"
                FieldType="TextBox"
                RequiredField="true"
                CssClass="form-control" />
        </div>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Telephone_Telephone"
                class="form-label">Telephone <span class="required">*</span></label>
            <COG:COGFormField_V1 ID="Telephone"
                runat="server"
                FieldType="TextBox"
                RequiredField="true"
                CssClass="form-control"
                BlueskyLMSField="ContactTelephone1"
                ValidationExpression="^[0-9\s\-\(\)\+]+$" />
        </div>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Dealership_Dealership"
                class="form-label">Your Nearest Location <span class="required">*</span></label>
            <COG:COGFormField_V1 ID="Dealership"
                runat="server"
                FieldType="DEALERLIST"
                RequiredField="true"
                CssClass="form-control"
                ThankyouPageQuerystring="DealerID" />
        </div>
    </fieldset>
    <fieldset class="mb-5">
        <div class="row">
            <legend>
                <h2>
                    Vehicle You Are Interested In
                </h2>
            </legend>
            <div class="col-12 col-md-6 mb-3">
                <label class="form-label"
                    for="Make_Make"
                    class="form-label">Make <span class="required">*</span></label>
                <COG:COGFormField_V1 ID="Make"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control"
                    ThankyouPageQuerystring="Make" />
            </div>
            <div class="col-12 col-md-6 mb-3">
                <label class="form-label"
                    for="Model_Model"
                    class="form-label">Model <span class="required">*</span></label>
                <COG:COGFormField_V1 ID="Model"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control"
                    ThankyouPageQuerystring="Model" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="Reg_Reg"
                    class="form-label">Date of Reg <span class="required">*</span></label>
                <COG:COGFormField_V1 ID="Reg"
                    runat="server"
                    FieldType="TextBox"
                    RequiredField="true"
                    CssClass="form-control"
                    ThankyouPageQuerystring="Reg" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="Price_Price"
                    class="form-label">Price <span class="required">*</span></label>
                <COG:COGFormField_V1 ID="Price"
                    runat="server"
                    FieldType="TextBox"
                    RequiredField="true"
                    CssClass="form-control"
                    ThankyouPageQuerystring="Price" />
            </div>
        </div>
    </fieldset>
    <fieldset class="mb-5">
        <div class="row">
            <legend class="col-12">
                <h2>
                    Details of Your Current Vehicle
                </h2>
            </legend>
            <div class="col-12 col-md-4 mb-3">
                <label class="form-label"
                    for="My_Make_My_Make"
                    class="form-label">Manufacturer</label>
                <COG:COGFormField_V1 ID="My_Make"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control"
                    ThankyouPageQuerystring="CurrentMake" />
            </div>
            <div class="col-12 col-md-4 mb-3">
                <label class="form-label"
                    for="My_Model_My_Model"
                    class="form-label">Model</label>
                <COG:COGFormField_V1 ID="My_Model"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control"
                    ThankyouPageQuerystring="CurrentModel" />
            </div>
            <div class="col-12 col-md-4 mb-3">
                <label class="form-label"
                    for="My_Version_My_Version"
                    class="form-label">Version</label>
                <COG:COGFormField_V1 ID="My_Version"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control"
                    ThankyouPageQuerystring="CurrentVersion" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="Colour_Colour"
                    class="form-label">Colour</label>
                <COG:COGFormField_V1 ID="Colour"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control" />
            </div>
            <div class="col-12 col-md-4 mb-3">
                <label class="form-label"
                    for="Fuel_Type_Fuel_Type"
                    class="form-label">Fuel Type</label>
                <COG:COGFormField_V1 ID="Fuel_Type"
                    runat="server"
                    FieldType="DropDown"
                    DropDownValues="Petrol,Diesel"
                    TopDropDownValue="Please choose..."
                    CssClass="form-control"
                    ThankyouPageQuerystring="CurrentFuel" />
            </div>
            <div class="col-12 col-md-4 mb-3">
                <label class="form-label"
                    for="Engine_Size_Engine_Size"
                    class="form-label">Engine Size</label>
                <COG:COGFormField_V1 ID="Engine_Size"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control" />
            </div>
            <div class="col-12 col-md-4 mb-3">
                <label class="form-label"
                    for="Transmission_Transmission"
                    class="form-label">Transmission</label>
                <COG:COGFormField_V1 ID="Transmission"
                    runat="server"
                    FieldType="DropDown"
                    DropDownValues="Manual,Automatic"
                    TopDropDownValue="Please choose..."
                    CssClass="form-control" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="Reg_Number_Reg_Number"
                    class="form-label">Reg number <span class="required">*</span></label>
                <COG:COGFormField_V1 ID="Reg_Number"
                    runat="server"
                    FieldType="TextBox"
                    RequiredField="true"
                    CssClass="form-control valuation-reg-plate reg-plate--transparent reg-plate--inline"
                    ThankyouPageQuerystring="CurrentReg" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="First_Registered_First_Registered"
                    class="form-label">Date first registered</label>
                <COG:COGFormField_V1 ID="First_Registered"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="Valid_mot_Valid_mot"
                    class="form-label">Does the vehicle have a current MOT?</label>
                <COG:COGFormField_V1 ID="Valid_mot"
                    runat="server"
                    FieldType="DropDown"
                    DropDownValues="Yes,No"
                    TopDropDownValue="Please choose..."
                    CssClass="form-control" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="First_Registered_First_Registered"
                    class="form-label">MOT expiry Date</label>
                <COG:COGFormField_V1 ID="MOT_Date"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="tax_date_tax_date"
                    class="form-label">Road Tax expiry Date</label>
                <COG:COGFormField_V1 ID="tax_date"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="Mileage_Mileage"
                    class="form-label">Current Mileage</label>
                <COG:COGFormField_V1 ID="Mileage"
                    runat="server"
                    FieldType="TextBox"
                    CssClass="form-control" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="Service_History_Service_History"
                    class="form-label">Service history</label>
                <COG:COGFormField_V1 ID="Service_History"
                    runat="server"
                    FieldType="DropDown"
                    DropDownValues="Full,Part,None"
                    TopDropDownValue="Please choose..."
                    CssClass="form-control" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="Former_Keepers_Former_Keepers"
                    class="form-label">How many former keepers?</label>
                <COG:COGFormField_V1 ID="Former_Keepers"
                    runat="server"
                    FieldType="DropDown"
                    DropDownValues="0,1,2,3,4,5,6,7,8,9,10,More than 10"
                    TopDropDownValue="Please choose..."
                    CssClass="form-control" />
            </div>
            <div class="col-12 mb-3">
                <label class="form-label"
                    for="optional_extras_optional_extras"
                    class="form-label">Any Optional Extras?</label>
                <COG:COGFormField_V1 ID="optional_extras"
                    runat="server"
                    FieldType="TextBox"
                    TextBoxRows="5"
                    CssClass="form-control" />
            </div>
        </div>
    </fieldset>
    <fieldset class="mb-5">
        <legend>
            <h2>
                Vehicle Condition
            </h2>
        </legend>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Bodywork_condition_Bodywork_condition"
                class="form-label">Bodywork</label>
            <COG:COGFormField_V1 ID="Bodywork_condition"
                runat="server"
                FieldType="DropDown"
                DropDownValues="Good,Average,Poor"
                TopDropDownValue="Please choose..."
                CssClass="form-control" />
        </div>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Bodywork_notes_Bodywork_notes"
                class="form-label">Bodywork Notes</label>
            <COG:COGFormField_V1 ID="Bodywork_notes"
                runat="server"
                FieldType="TextBox"
                TextBoxRows="5"
                CssClass="form-control" />
        </div>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Mechanical_condition_Mechanical_condition"
                class="form-label">Mechanical</label>
            <COG:COGFormField_V1 ID="Mechanical_condition"
                runat="server"
                FieldType="DropDown"
                DropDownValues="Good,Average,Poor"
                TopDropDownValue="Please choose..."
                CssClass="form-control" />
        </div>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Mechanical_notes_Mechanical_notes"
                class="form-label">Mechanical Notes</label>
            <COG:COGFormField_V1 ID="Mechanical_notes"
                runat="server"
                FieldType="TextBox"
                TextBoxRows="5"
                CssClass="form-control" />
        </div>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Interior_condition_Interior_condition"
                class="form-label">Interior</label>
            <COG:COGFormField_V1 ID="Interior_condition"
                runat="server"
                FieldType="DropDown"
                DropDownValues="Good,Average,Poor"
                TopDropDownValue="Please choose..."
                CssClass="form-control" />
        </div>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Interior_notes_Interior_notes"
                class="form-label">Interior Notes</label>
            <COG:COGFormField_V1 ID="Interior_notes"
                runat="server"
                FieldType="TextBox"
                TextBoxRows="5"
                CssClass="form-control" />
        </div>
        <div class="col-12 mb-3">
            <label class="form-label"
                for="Heard_Via_Heard_Via"
                class="form-label">How did you hear about us?</label>
            <COG:COGFormField_V1 ID="Heard_Via"
                runat="server"
                FieldType="DropDown"
                DropDownValues="Newspaper,Website,Friend,Search Engine,Reputation,Radio,Other"
                TopDropDownValue="Please choose..."
                CssClass="form-control" />
        </div>
    </fieldset>
    <fieldset class="mb-5">
        <div class="checkbox mb-3">
            <label>
                <COG:COGFormField_V1 ID="Optout"
                    runat="server"
                    FieldType="Checkbox"
                    CSSClass="mb-3" /> By submitting your details, you are indicating your consent to receiving marketing messages from <%=Website_Name.Text%> by post, telephone, fax, email and SMS, unless you have ticked this box to indicate your objection to receiving these messages
            </label>
        </div>
        <COG:COGFormSubmit_V1 ID="COGFormSubmit1"
            ThankyouPage="/thank-you/"
            DealerEnquiryField="Enquiry_Type"
            DealerField="Dealership"
            ClientEmailField="Email_Address"
            EmailToClientSubject="Value My Vehicle Enquiry"
            UsePageTitleAsDealerSubject="True"
            SendEmailFromClientAddress="False"
            EmailToCustomerTemplate="/COGTemplates/emails/GeneralToClient.html"
            EmailToDealerShipTemplate="/COGTemplates/emails/ValuationToDealer.html"
            runat="server"
            CSSClass="btn btn-primary mb-3 gtm-track--submit_valuation"
            NoBots="true"
            SendToBlueskyLMS="True"
            ButtonText="Get a Valuation" />
        <p class="mt-3"><small>Every effort is made to ensure all prices provided are correct, however final valuation cannot be confirmed until your vehicle has been inspected and all model and condition information verified. If there are no discrepancies the price will stand. Valuation errors from the automated pricing system will be advised where applicable and a revised valuation issued.</small></p>
    </fieldset>
</div>