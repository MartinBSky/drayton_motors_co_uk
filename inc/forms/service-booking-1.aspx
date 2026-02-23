<form class="serivce-booking-form">
	<div class="service-booking-form__fields">
		<div class="serivce-booking-form__field">
			<!-- if your website is single-dealer, remove the next line; for franchises, use DealerIdsToInclude and DealerIdsToExclude to tailor the dropdown list -->
			<label for="dealerid" class="sr-only">Dealer</label>
			<COG:DealerSelect ID="dealerid" runat="server" SortBy="NameAsc" DefaultOptionText="Where would you like to have your service?" Required="true" CssClass="input input--full-width"></COG:DealerSelect>
		</div>
		<div class="serivce-booking-form__field">
			<!-- if your website is single-dealer, remove the next line; for franchises, use DealerIdsToInclude and DealerIdsToExclude to tailor the dropdown list -->
			<label for="firstname" class="sr-only">First name</label>
			<COG:CustomerContactTextBox ID="firstname" runat="server" DataField="ContactFirstName" Placeholder="Your first name" Required="true" CssClass="input input--full-width"></COG:CustomerContactTextBox>
		</div>
		<div class="serivce-booking-form__field">
			<label for="firstname" class="sr-only">Last Name</label>
			<COG:CustomerContactTextBox ID="lastname" runat="server" DataField="ContactLastName" Placeholder="Your last name" Required="true" CssClass="input input--full-width"></COG:CustomerContactTextBox>
		</div>
		<div class="serivce-booking-form__field">
			<label for="firstname" class="sr-only">Email</label>
			<COG:CustomerContactTextBox ID="email" runat="server" DataField="ContactEmailAddress" Placeholder="Your email address" ValidatorType="email" Required="true" CssClass="input input--full-width"></COG:CustomerContactTextBox>
		</div>
		<div class="serivce-booking-form__field">
			<label for="firstname" class="sr-only">Telephone</label>
			<COG:CustomerContactTextBox ID="tel" runat="server" DataField="ContactTelNumber" Placeholder="Your telephone number" Required="true" CssClass="input input--full-width"></COG:CustomerContactTextBox>
		</div>
		<COG:ServerSideValidationErrorsList ID="errors" runat="server" CssClass="error"></COG:ServerSideValidationErrorsList>
	</div>
	<div class="serivce-booking-form__submit">
		<COG:CustomerContactCallBack ID="callback" runat="server" Text="Let us call you!" CssClass="btn btn--primary gtm-track--submit_callback" SendFailedPageUrl="../email-error" ThankYouPageUrl="../call-me-back/thank-you" OnClientClick="return isFormValid();" SendToBlueskyLMS="true">
			<COG:DealerToCustomerEmailParams ID="customer" runat="server" EmailSubject="We'll be calling you back about your service" EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToClient.html" />
			<!-- if your website is single-dealer, add DealerID="123" to the next line -->
			<COG:CustomerToDealerEmailParams ID="dealer" runat="server" EmailSubject="New Service Booking Call-Back Request" EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToDealer.html" EnquiryType="Call Back Request" EnquiryTarget="Dealer" />
		</COG:CustomerContactCallBack>
		<span>OR</span>
		<COG:ServiceBookingNextStep ID="next" runat="server" Text="Book your service online" CssClass="btn btn--primary gtm-track--submit_booking" NextPageUrl="../step-2" />
	</div>
</form>

