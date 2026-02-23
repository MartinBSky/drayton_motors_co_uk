<COG:COGFormValidationSummary_V1 ID="COGFormValidationSummary_V1" runat="server" Visible="False" />

<span style="display:none">
	<COG:COGFormField_V1 ID="ContactField" runat="server" FieldType="TextBox"/>
	<COG:COGFormField_V1 ID="Enquiry_Type" runat="server" FieldType="DEALERENQUIRYLIST" DaValue="Valuation Request" ThankyouPageQuerystring="EnquiryType" />
</span>

<div class="form form_valuation">
	<fieldset>
		<legend>Your Personal Details</legend>

		<div class="form-group clearfix">
			<label for="Client_Name_Client_Name" class="col-sm-2 control-label">Name <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Client_Name" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width" BlueskyLMSField="ContactName" />
		</div>

		<div class="form-group clearfix">
			<label for="Address_Address" class="col-sm-2 control-label">Address</label>
			<COG:COGFormField_V1 ID="Address" runat="server" FieldType="TextBox" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Postcode_Postcode" class="col-sm-2 control-label">Postcode <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Postcode" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Email_Address_Email_Address" class="col-sm-2 control-label">Email address <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Email_Address" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Telephone_Telephone" class="col-sm-2 control-label">Telephone <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Telephone" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width" BlueskyLMSField="ContactTelephone1" />
		</div>

		<div class="form-group clearfix">
			<label for="Dealership_Dealership" class="col-sm-2 control-label">Your Nearest Location <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Dealership" runat="server" FieldType="DEALERLIST" RequiredField="true" CssClass="input input--full-width" ThankyouPageQuerystring="DealerID" />
		</div>
	</fieldset>

	<fieldset>
		<legend>Vehicle You Are Interested In</legend>

		<div class="form-group clearfix">
			<label for="Make_Make" class="col-sm-2 control-label">Make <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Make" runat="server" FieldType="TextBox" CssClass="input input--full-width" ThankyouPageQuerystring="Make" />
		</div>

		<div class="form-group clearfix">
			<label for="Model_Model" class="col-sm-2 control-label">Model <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Model" runat="server" FieldType="TextBox" CssClass="input input--full-width" ThankyouPageQuerystring="Model" />
		</div>

		<div class="form-group clearfix">
			<label for="Reg_Reg" class="col-sm-2 control-label">Date of Reg <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Reg" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width" ThankyouPageQuerystring="Reg" />
		</div>

		<div class="form-group clearfix">
			<label for="Price_Price" class="col-sm-2 control-label">Price <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Price" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width" ThankyouPageQuerystring="Price" />
		</div>
	</fieldset>

	<fieldset>
		<legend>Details of Your Current Vehicle</legend>

		<div class="form-group clearfix">
			<label for="My_Make_My_Make" class="col-sm-2 control-label">Manufacturer</label>
			<COG:COGFormField_V1 ID="My_Make" runat="server" FieldType="TextBox" CssClass="input input--full-width" ThankyouPageQuerystring="CurrentMake" />
		</div>

		<div class="form-group clearfix">
			<label for="My_Model_My_Model" class="col-sm-2 control-label">Model</label>
			<COG:COGFormField_V1 ID="My_Model" runat="server" FieldType="TextBox" CssClass="input input--full-width" ThankyouPageQuerystring="CurrentModel" />
		</div>

		<div class="form-group clearfix">
			<label for="My_Version_My_Version" class="col-sm-2 control-label">Version</label>
			<COG:COGFormField_V1 ID="My_Version" runat="server" FieldType="TextBox" CssClass="input input--full-width" ThankyouPageQuerystring="CurrentVersion" />
		</div>

		<div class="form-group clearfix">
			<label for="Fuel_Type_Fuel_Type" class="col-sm-2 control-label">Fuel Type</label>
			<COG:COGFormField_V1 ID="Fuel_Type" runat="server" FieldType="DropDown" DropDownValues="Petrol,Diesel" TopDropDownValue="Please choose..." CssClass="input input--full-width" ThankyouPageQuerystring="CurrentFuel" />
		</div>

		<div class="form-group clearfix">
			<label for="Colour_Colour" class="col-sm-2 control-label">Colour</label>
			<COG:COGFormField_V1 ID="Colour" runat="server" FieldType="TextBox" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Engine_Size_Engine_Size" class="col-sm-2 control-label">Engine Size</label>
			<COG:COGFormField_V1 ID="Engine_Size" runat="server" FieldType="TextBox" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Transmission_Transmission" class="col-sm-2 control-label">Transmission</label>
			<COG:COGFormField_V1 ID="Transmission" runat="server" FieldType="DropDown" DropDownValues="Manual,Automatic" TopDropDownValue="Please choose..." CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Reg_Number_Reg_Number" class="col-sm-2 control-label">Reg number <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Reg_Number" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width regplate-bg" ThankyouPageQuerystring="CurrentReg" />
		</div>

		<div class="form-group clearfix">
			<label for="First_Registered_First_Registered" class="col-sm-2 control-label">Date first registered</label>
			<COG:COGFormField_V1 ID="First_Registered" runat="server" FieldType="TextBox" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Valid_mot_Valid_mot" class="col-sm-2 control-label">Does the vehicle have a current MOT?</label>
			<COG:COGFormField_V1 ID="Valid_mot" runat="server" FieldType="DropDown" DropDownValues="Yes,No" TopDropDownValue="Please choose..." CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="First_Registered_First_Registered" class="col-sm-2 control-label">MOT expiry Date</label>
			<COG:COGFormField_V1 ID="MOT_Date" runat="server" FieldType="TextBox" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="tax_date_tax_date" class="col-sm-2 control-label">Road Tax expiry Date</label>
			<COG:COGFormField_V1 ID="tax_date" runat="server" FieldType="TextBox" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Mileage_Mileage" class="col-sm-2 control-label">Current Mileage</label>
			<COG:COGFormField_V1 ID="Mileage" runat="server" FieldType="TextBox" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Service_History_Service_History" class="col-sm-2 control-label">Service history</label>
			<COG:COGFormField_V1 ID="Service_History" runat="server" FieldType="DropDown" DropDownValues="Full,Part,None" TopDropDownValue="Please choose..." CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Former_Keepers_Former_Keepers" class="col-sm-2 control-label">How many former keepers?</label>
			<COG:COGFormField_V1 ID="Former_Keepers" runat="server" FieldType="DropDown" DropDownValues="0,1,2,3,4,5,6,7,8,9,10,More than 10" TopDropDownValue="Please choose..." CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="optional_extras_optional_extras" class="col-sm-2 control-label">Any Optional Extras?</label>
			<COG:COGFormField_V1 ID="optional_extras" runat="server" FieldType="TextBox" TextBoxRows="5" CssClass="input input--full-width" />
		</div>
	</fieldset>

	<fieldset>
		<legend>Vehicle Condition</legend>

		<div class="form-group clearfix">
			<label for="Bodywork_condition_Bodywork_condition" class="col-sm-2 control-label">Bodywork</label>
			<COG:COGFormField_V1 ID="Bodywork_condition" runat="server" FieldType="DropDown" DropDownValues="Good,Average,Poor" TopDropDownValue="Please choose..." CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Bodywork_notes_Bodywork_notes" class="col-sm-2 control-label">Bodywork Notes</label>
			<COG:COGFormField_V1 ID="Bodywork_notes" runat="server" FieldType="TextBox" TextBoxRows="5" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Mechanical_condition_Mechanical_condition" class="col-sm-2 control-label">Mechanical</label>
			<COG:COGFormField_V1 ID="Mechanical_condition" runat="server" FieldType="DropDown" DropDownValues="Good,Average,Poor" TopDropDownValue="Please choose..." CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Mechanical_notes_Mechanical_notes" class="col-sm-2 control-label">Mechanical Notes</label>
			<COG:COGFormField_V1 ID="Mechanical_notes" runat="server" FieldType="TextBox" TextBoxRows="5" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Interior_condition_Interior_condition" class="col-sm-2 control-label">Interior</label>
			<COG:COGFormField_V1 ID="Interior_condition" runat="server" FieldType="DropDown" DropDownValues="Good,Average,Poor" TopDropDownValue="Please choose..." CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Interior_notes_Interior_notes" class="col-sm-2 control-label">Interior Notes</label>
			<COG:COGFormField_V1 ID="Interior_notes" runat="server" FieldType="TextBox" TextBoxRows="5" CssClass="input input--full-width" />
		</div>

		<div class="form-group clearfix">
			<label for="Heard_Via_Heard_Via" class="col-sm-2 control-label">How did you hear about us?</label>
			<COG:COGFormField_V1 ID="Heard_Via" runat="server" FieldType="DropDown" DropDownValues="Newspaper,Website,Friend,Search Engine,Reputation,Radio,Other" TopDropDownValue="Please choose..." CssClass="input input--full-width" />
		</div>
	</fieldset>

	<div class="form-group clearfix">
		<div class="col-sm-offset-2 col-sm-10">
			<div class="checkbox">
				<label>
					<COG:COGFormField_V1 ID="Optout" runat="server" FieldType="Checkbox" /> By submitting your details, you are indicating your consent to receiving marketing messages from #sitename# by post, telephone, fax, email and SMS, unless you have ticked this box to indicate your objection to receiving these messages
				</label>
			</div>
		</div>
	</div>
	
	<div class="form-group clearfix">
		<div class="col-sm-offset-2 col-sm-10">
			<COG:COGFormSubmit_V1 ID="COGFormSubmit1" 
				ThankyouPage="/thankyou.aspx"
				DealerEnquiryField="Enquiry_Type"
				DealerField="Dealership"
				ClientEmailField="Email_Address"
				EmailToClientSubject="Value My Vehicle Enquiry"
				UsePageTitleAsDealerSubject="True"
				SendEmailFromClientAddress="True"
				EmailToCustomerTemplate="/COGTemplates/emails/GeneralToClient.htm"
				EmailToDealerShipTemplate="/COGTemplates/emails/ValuationToDealer.htm"
				runat="server"
				CSSClass="btn btn--primary gtm-track--submit_valuation"
				NoBots="true"
				SendToBlueskyLMS="True" 
				ButtonText="Get a Valuation" />
		</div>
	</div>		

	<p><small>Every effort is made to ensure all prices provided are correct, however final valuation cannot be confirmed until your vehicle has been inspected and all model and condition information verified. If there are no discrepancies the price will stand. Valuation errors from the automated pricing system will be advised where applicable and a revised valuation issued.</small></p>
</div>
