<form class="form">
	<div class="mb-3">
		<label for="dealerid" class="form-label">Dealership location *</label>
		<!-- if your website is single-dealer, remove the next line; for franchises, use DealerIdsToInclude and DealerIdsToExclude to tailor the dropdown list -->
		<COG:DealerSelect ID="dealerid" runat="server" SortBy="NameAsc" DefaultOptionText="Where would you like to have your service?" Required="true" CssClass="form-select"></COG:DealerSelect>
		<div class="invalid-feedback">
			Please Choose a dealership
		</div>
	</div>
	<div class="mb-3">
		<label for="firstname" class="form-label">First name *</label>
		<COG:CustomerContactTextBox ID="firstname" runat="server" DataField="ContactFirstName" Placeholder="Your first name" Required="true" CssClass="form-control"></COG:CustomerContactTextBox>
		<div class="invalid-feedback">
			Please enter a valid first name
		</div>
	</div>
	<div class="mb-3">
		<label for="firstname" class="form-label">Last Name *</label>
		<COG:CustomerContactTextBox ID="lastname" runat="server" DataField="ContactLastName" Placeholder="Your last name" Required="true" CssClass="form-control"></COG:CustomerContactTextBox>
		<div class="invalid-feedback">
			Please enter a valid surname
		</div>
	</div>
	<div class="mb-3">
		<label for="firstname" class="form-label">Email *</label>
		<COG:CustomerContactTextBox ID="email" runat="server" DataField="ContactEmailAddress" Placeholder="Your email address" ValidatorType="email" Required="true" CssClass="form-control"></COG:CustomerContactTextBox>
		<div class="invalid-feedback">
			Please enter a valid email
		</div>
	</div>
	<div class="mb-3">
		<label for="firstname" class="form-label">Telephone *</label>
		<COG:CustomerContactTextBox ID="tel" runat="server" DataField="ContactTelNumber" Placeholder="Your telephone number" Required="true" CssClass="form-control"></COG:CustomerContactTextBox>
		<div class="invalid-feedback">
			Please enter a valid telephone number
		</div>
	</div>
	<COG:ServerSideValidationErrorsList ID="errors" runat="server" CssClass="error"></COG:ServerSideValidationErrorsList>
	
	<div class="form__submit pt-5 d-flex gap-3 flex-column flex-sm-row align-items-stretch align-items-sm-center text-center">
		
		<COG:ServiceBookingNextStep ID="next" runat="server" Text="Book your service online" CssClass="btn btn-primary gtm-track--submit_booking" NextPageUrl="../step-2" />

		<span>or</span>

		<COG:CustomerContactCallBack 
			ID="callback" runat="server" Text="Let us call you!" CssClass="btn btn-outline-primary gtm-track--submit_callback" SendFailedPageUrl="../email-error" ThankYouPageUrl="../call-me-back/thank-you" SendToBlueskyLMS="true">
		<COG:DealerToCustomerEmailParams ID="customer" runat="server" EmailSubject="We'll be calling you back about your service" EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToClient.html" />
		<!-- if your website is single-dealer, add DealerID="123" to the next line -->
		<COG:CustomerToDealerEmailParams ID="dealer" runat="server" EmailSubject="New Service Booking Call-Back Request" EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToDealer.html" EnquiryType="Call Back Request" EnquiryTarget="Dealer" />
		</COG:CustomerContactCallBack>

	</div>
</form>

