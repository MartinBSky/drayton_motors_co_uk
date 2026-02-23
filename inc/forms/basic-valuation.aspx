<COG:COGFormValidationSummary_V1 ID="COGFormValidationSummary_V1" runat="server" Visible="False" />

<span style="display:none">
	<COG:COGFormField_V1 ID="ContactField" runat="server" FieldType="TextBox"/>
	<COG:COGFormField_V1 ID="Enquiry_Type" runat="server" FieldType="DEALERENQUIRYLIST" DaValue="Valuation Request" ThankyouPageQuerystring="EnquiryType" />
</span>

<div class="form valuation-form">
	<fieldset class="valuation-form__fieldset valuation-form__personal">
		<legend>
			<h2>
				Your Personal Details
			</h2>
		</legend>

		<div class="form__field valuation-form__field">
			<label for="Client_Name_Client_Name" class="form__label valuation-form__label">Name <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Client_Name" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width form__input valuation-form__input" BlueskyLMSField="ContactName" />
		</div>

		<div class="form__field valuation-form__field">
			<label for="Address_Address" class="form__label valuation-form__label">Address</label>
			<COG:COGFormField_V1 ID="Address" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" />
		</div>

		<div class="form__field valuation-form__field">
			<label for="Postcode_Postcode" class="form__label valuation-form__label">Postcode <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Postcode" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width form__input valuation-form__input" />
		</div>

		<div class="form__field valuation-form__field">
			<label for="Email_Address_Email_Address" class="form__label valuation-form__label">Email address <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Email_Address" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width form__input valuation-form__input" />
		</div>

		<div class="form__field valuation-form__field">
			<label for="Telephone_Telephone" class="form__label valuation-form__label">Telephone <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Telephone" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width form__input valuation-form__input" BlueskyLMSField="ContactTelephone1" />
		</div>

		<div class="form__field valuation-form__field">
			<label for="Dealership_Dealership" class="form__label valuation-form__label">Your Nearest Location <span class="required">*</span></label>
			<COG:COGFormField_V1 ID="Dealership" runat="server" FieldType="DEALERLIST" RequiredField="true" CssClass="input input--full-width form__input valuation-form__input" ThankyouPageQuerystring="DealerID" />
		</div>
	</fieldset>

	<fieldset class="valuation-form__fieldset">
		<div class="row">
			<legend>
				<h2>
					Vehicle You Are Interested In
				</h2>
			</legend>

			<div class="col-12 col-md-6">
				<div class="form__field valuation-form__field">
					<label for="Make_Make" class="form__label valuation-form__label">Make <span class="required">*</span></label>
					<COG:COGFormField_V1 ID="Make" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" ThankyouPageQuerystring="Make" />
				</div>
			</div>

			<div class="col-12 col-md-6">
				<div class="form__field valuation-form__field">
					<label for="Model_Model" class="form__label valuation-form__label">Model <span class="required">*</span></label>
					<COG:COGFormField_V1 ID="Model" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" ThankyouPageQuerystring="Model" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="Reg_Reg" class="form__label valuation-form__label">Date of Reg <span class="required">*</span></label>
					<COG:COGFormField_V1 ID="Reg" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width form__input valuation-form__input" ThankyouPageQuerystring="Reg" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="Price_Price" class="form__label valuation-form__label">Price <span class="required">*</span></label>
					<COG:COGFormField_V1 ID="Price" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width form__input valuation-form__input" ThankyouPageQuerystring="Price" />
				</div>
			</div>
		</div>
	</fieldset>

	<fieldset class="valuation-form__fieldset valuation-form__vehicle-details">
		<div class="row">
			<legend>
				<h2>
					Details of Your Current Vehicle
				</h2>
			</legend>

			<div class="col-12 col-md-4">
				<div class="form__field valuation-form__field">
					<label for="My_Make_My_Make" class="form__label valuation-form__label">Manufacturer</label>
					<COG:COGFormField_V1 ID="My_Make" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" ThankyouPageQuerystring="CurrentMake" />
				</div>
			</div>

			<div class="col-12 col-md-4">
				<div class="form__field valuation-form__field">
					<label for="My_Model_My_Model" class="form__label valuation-form__label">Model</label>
					<COG:COGFormField_V1 ID="My_Model" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" ThankyouPageQuerystring="CurrentModel" />
				</div>
			</div>

			<div class="col-12 col-md-4">
				<div class="form__field valuation-form__field">
					<label for="My_Version_My_Version" class="form__label valuation-form__label">Version</label>
					<COG:COGFormField_V1 ID="My_Version" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" ThankyouPageQuerystring="CurrentVersion" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="Colour_Colour" class="form__label valuation-form__label">Colour</label>
					<COG:COGFormField_V1 ID="Colour" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" />
				</div>
			</div>

			<div class="col-12 col-md-4">
				<div class="form__field valuation-form__field">
					<label for="Fuel_Type_Fuel_Type" class="form__label valuation-form__label">Fuel Type</label>
					<COG:COGFormField_V1 ID="Fuel_Type" runat="server" FieldType="DropDown" DropDownValues="Petrol,Diesel" TopDropDownValue="Please choose..." CssClass="input input--full-width form__input valuation-form__input" ThankyouPageQuerystring="CurrentFuel" />
				</div>
			</div>

			<div class="col-12 col-md-4">
				<div class="form__field valuation-form__field">
					<label for="Engine_Size_Engine_Size" class="form__label valuation-form__label">Engine Size</label>
					<COG:COGFormField_V1 ID="Engine_Size" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" />
				</div>
			</div>

			<div class="col-12 col-md-4">
				<div class="form__field valuation-form__field">
					<label for="Transmission_Transmission" class="form__label valuation-form__label">Transmission</label>
					<COG:COGFormField_V1 ID="Transmission" runat="server" FieldType="DropDown" DropDownValues="Manual,Automatic" TopDropDownValue="Please choose..." CssClass="input input--full-width form__input valuation-form__input" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="Reg_Number_Reg_Number" class="form__label valuation-form__label">Reg number <span class="required">*</span></label>
					<COG:COGFormField_V1 ID="Reg_Number" runat="server" FieldType="TextBox" RequiredField="true" CssClass="input input--full-width form__input valuation-form__input reg-plate reg-plate--transparent reg-plate--inline" ThankyouPageQuerystring="CurrentReg" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="First_Registered_First_Registered" class="form__label valuation-form__label">Date first registered</label>
					<COG:COGFormField_V1 ID="First_Registered" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="Valid_mot_Valid_mot" class="form__label valuation-form__label">Does the vehicle have a current MOT?</label>
					<COG:COGFormField_V1 ID="Valid_mot" runat="server" FieldType="DropDown" DropDownValues="Yes,No" TopDropDownValue="Please choose..." CssClass="input input--full-width form__input valuation-form__input" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="First_Registered_First_Registered" class="form__label valuation-form__label">MOT expiry Date</label>
					<COG:COGFormField_V1 ID="MOT_Date" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="tax_date_tax_date" class="form__label valuation-form__label">Road Tax expiry Date</label>
					<COG:COGFormField_V1 ID="tax_date" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="Mileage_Mileage" class="form__label valuation-form__label">Current Mileage</label>
					<COG:COGFormField_V1 ID="Mileage" runat="server" FieldType="TextBox" CssClass="input input--full-width form__input valuation-form__input" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="Service_History_Service_History" class="form__label valuation-form__label">Service history</label>
					<COG:COGFormField_V1 ID="Service_History" runat="server" FieldType="DropDown" DropDownValues="Full,Part,None" TopDropDownValue="Please choose..." CssClass="input input--full-width form__input valuation-form__input" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="Former_Keepers_Former_Keepers" class="form__label valuation-form__label">How many former keepers?</label>
					<COG:COGFormField_V1 ID="Former_Keepers" runat="server" FieldType="DropDown" DropDownValues="0,1,2,3,4,5,6,7,8,9,10,More than 10" TopDropDownValue="Please choose..." CssClass="input input--full-width form__input valuation-form__input" />
				</div>
			</div>

			<div class="col-12">
				<div class="form__field valuation-form__field">
					<label for="optional_extras_optional_extras" class="form__label valuation-form__label">Any Optional Extras?</label>
					<COG:COGFormField_V1 ID="optional_extras" runat="server" FieldType="TextBox" TextBoxRows="5" CssClass="input input--full-width form__input valuation-form__input" />
				</div>
			</div>
		</div>
	</fieldset>

	<fieldset class="valuation-form__fieldset valuation-form__vehicle-condition">
		<legend>
			<h2>
				Vehicle Condition
			</h2>
		</legend>

		<div class="form__field valuation-form__field">
			<label for="Bodywork_condition_Bodywork_condition" class="form__label valuation-form__label">Bodywork</label>
			<COG:COGFormField_V1 ID="Bodywork_condition" runat="server" FieldType="DropDown" DropDownValues="Good,Average,Poor" TopDropDownValue="Please choose..." CssClass="input input--full-width form__input valuation-form__input" />
		</div>

		<div class="form__field valuation-form__field">
			<label for="Bodywork_notes_Bodywork_notes" class="form__label valuation-form__label">Bodywork Notes</label>
			<COG:COGFormField_V1 ID="Bodywork_notes" runat="server" FieldType="TextBox" TextBoxRows="5" CssClass="input input--full-width form__input valuation-form__input" />
		</div>

		<div class="form__field valuation-form__field">
			<label for="Mechanical_condition_Mechanical_condition" class="form__label valuation-form__label">Mechanical</label>
			<COG:COGFormField_V1 ID="Mechanical_condition" runat="server" FieldType="DropDown" DropDownValues="Good,Average,Poor" TopDropDownValue="Please choose..." CssClass="input input--full-width form__input valuation-form__input" />
		</div>

		<div class="form__field valuation-form__field">
			<label for="Mechanical_notes_Mechanical_notes" class="form__label valuation-form__label">Mechanical Notes</label>
			<COG:COGFormField_V1 ID="Mechanical_notes" runat="server" FieldType="TextBox" TextBoxRows="5" CssClass="input input--full-width form__input valuation-form__input" />
		</div>

		<div class="form__field valuation-form__field">
			<label for="Interior_condition_Interior_condition" class="form__label valuation-form__label">Interior</label>
			<COG:COGFormField_V1 ID="Interior_condition" runat="server" FieldType="DropDown" DropDownValues="Good,Average,Poor" TopDropDownValue="Please choose..." CssClass="input input--full-width form__input valuation-form__input" />
		</div>

		<div class="form__field valuation-form__field">
			<label for="Interior_notes_Interior_notes" class="form__label valuation-form__label">Interior Notes</label>
			<COG:COGFormField_V1 ID="Interior_notes" runat="server" FieldType="TextBox" TextBoxRows="5" CssClass="input input--full-width form__input valuation-form__input" />
		</div>

		<div class="form__field valuation-form__field">
			<label for="Heard_Via_Heard_Via" class="form__label valuation-form__label">How did you hear about us?</label>
			<COG:COGFormField_V1 ID="Heard_Via" runat="server" FieldType="DropDown" DropDownValues="Newspaper,Website,Friend,Search Engine,Reputation,Radio,Other" TopDropDownValue="Please choose..." CssClass="input input--full-width form__input valuation-form__input" />
		</div>
	</fieldset>

	<div class="valuation-form__fieldset valuation-form__vehicle-condition">
		<div class="form__field valuation-form__field">
			<div class="checkbox">
				<label>
					<COG:COGFormField_V1 ID="Optout" runat="server" FieldType="Checkbox" /> By submitting your details, you are indicating your consent to receiving marketing messages from #sitename# by post, telephone, fax, email and SMS, unless you have ticked this box to indicate your objection to receiving these messages
				</label>
			</div>
		</div>
	
		<div class="form__field valuation-form__field">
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

		<p><small>Every effort is made to ensure all prices provided are correct, however final valuation cannot be confirmed until your vehicle has been inspected and all model and condition information verified. If there are no discrepancies the price will stand. Valuation errors from the automated pricing system will be advised where applicable and a revised valuation issued.</small></p>
	</div>
</div>
