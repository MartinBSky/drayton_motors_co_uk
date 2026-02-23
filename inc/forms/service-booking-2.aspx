<form>
	<div class="serivce-booking-form">
		<div class="serivce-booking-form__field">
			<COG:CarWebTextBox ID="regNumber" runat="server" DataField="VehicleRegNumber" Placeholder="Your vehicle's registration number" Required="true" CssClass="input input--full-width"></COG:CarWebTextBox>
		</div>
		<COG:ServerSideValidationErrorsList ID="errors1" runat="server" CssClass="error"></COG:ServerSideValidationErrorsList>
		<COG:CarWebRegLookup ID="regLookup" runat="server" SuccessPanel="success" FailurePanel="failure" TimeoutPanel="timeout" Timeout="1500" Text="Find your vehicle" CssClass="btn btn--primary" />
	</div>

	<asp:updatepanel id="up1" runat="server">
		<ContentTemplate>
			<asp:Panel ID="success" runat="server">
				<h2>
					<COG:CarWebDataFieldLiteral runat="server" DataField="VehicleMake"></COG:CarWebDataFieldLiteral>
					<COG:CarWebDataFieldLiteral runat="server" DataField="VehicleModel"></COG:CarWebDataFieldLiteral> |
					<COG:CarWebDataFieldLiteral runat="server" DataField="VehicleYear"></COG:CarWebDataFieldLiteral> |
					<COG:CarWebDataFieldLiteral runat="server" DataField="VehicleEngineCapacity"></COG:CarWebDataFieldLiteral>
					<COG:CarWebDataFieldLiteral runat="server" DataField="VehicleFuelType"></COG:CarWebDataFieldLiteral>
					<!--<COG:CarWebDataFieldLiteral runat="server" DataField="VehicleMOTExpiryDate"></COG:CarWebDataFieldLiteral>-->
				</h2>
				<div class="form-group date-picker">
					<COG:ServiceBookingTextBox ID="preferredDate" runat="server" DataField="PreferredServiceDate" Placeholder="Preferred date" AutoPostBack="true" Required="true" CssClass="input input--full-width"></COG:ServiceBookingTextBox>
				</div>
				<div class="form-group">
					<COG:ServiceBookingTimeSelect ID="preferredTime" runat="server" DefaultOptionText="Preferred time" Required="true" CssClass="input input--full-width"></COG:ServiceBookingTimeSelect>
				</div>
				<div class="form-group">
					<COG:ServiceBookingTextBox ID="mileage" runat="server" DataField="VehicleMileage" Placeholder="Your vehicle's mileage" Required="true" MinValue="1" CssClass="input input--full-width"></COG:ServiceBookingTextBox>
				</div>
				<div class="options">
					<!-- Service options: see documentation for details of how to set these up -->
					<COG:ServiceBookingOption ID="o1" runat="server" TitleForEmail="Minor Service" PriceForEmail="From £99" YearRule="YoungerThan" YearValue="3" FuelRule="AnyOrOther" OptionGroup="Service">
						<strong>Minor Service</strong><br />
						From £99
					</COG:ServiceBookingOption>
					<COG:ServiceBookingOption ID="o2" runat="server" TitleForEmail="Minor Service" PriceForEmail="From £109" YearRule="OlderThan" YearValue="3" FuelRule="AnyOrOther" OptionGroup="Service">
						<strong>Minor Service</strong><br />
						From £109
					</COG:ServiceBookingOption>
					<COG:ServiceBookingOption ID="o3" runat="server" TitleForEmail="Major Service" PriceForEmail="From £139" YearRule="YoungerThan" YearValue="3" FuelRule="AnyOrOther" OptionGroup="Service">
						<strong>Major Service</strong><br />
						From £139
					</COG:ServiceBookingOption>
					<COG:ServiceBookingOption ID="o4" runat="server" TitleForEmail="Major Service" PriceForEmail="From £159" YearRule="OlderThan" YearValue="3" FuelRule="AnyOrOther" OptionGroup="Service">
						<strong>Major Service</strong><br />
						From £159
					</COG:ServiceBookingOption>
				</div>
				<div class="options">
					<COG:ServiceBookingOption ID="o5" runat="server" TitleForEmail="Tyre Check" PriceForEmail="FREE!">
						<strong>Tyre Check</strong><br />
						FREE
					</COG:ServiceBookingOption>
					<COG:ServiceBookingOption ID="o6" runat="server" TitleForEmail="MOT" YearRule="OlderThan" YearValue="3" PriceForEmail="£39">
						<strong>MOT</strong><br />
						£39
					</COG:ServiceBookingOption>
				</div>
				<input type="hidden" id="optionSelected" name="optionSelected" value="false" />
				
				<div class="form-group">
					<COG:ServiceBookingTextBox ID="additional" runat="server" DataField="AdditionalInformation" Placeholder="Tell us any additional information or requirements here" TextMode="MultiLine" Rows="5" CssClass="input input--full-width"></COG:ServiceBookingTextBox>
				</div>
				<div class="form-group text-center">
					<COG:ServerSideValidationErrorsList ID="errors2" runat="server" CssClass="error"></COG:ServerSideValidationErrorsList>
					<COG:ServiceBookingBookService ID="book" runat="server" SendFailedPageUrl="../email-error" ThankYouPageUrl="../thank-you" Text="Book your service" CssClass="btn btn--primary gtm-track--submit_booking" OnClientClick="return isFormValid();" SendToBlueskyLMS="true">
						<COG:DealerToCustomerEmailParams ID="cep1" runat="server" EmailSubject="Your Service Booking" EmailTemplate="/COGTemplates/Emails/ServiceBookingToClient.html" />
						<COG:CustomerToDealerEmailParams ID="dep1" runat="server" EmailSubject="New Service Booking Request" EmailTemplate="/COGTemplates/Emails/ServiceBookingToDealer.html" EnquiryType="Service Booking" EnquiryTarget="Dealer" />
					</COG:ServiceBookingBookService>
				</div>
			</asp:Panel>
		</ContentTemplate>
	</asp:updatepanel>
	<asp:panel id="failure" runat="server">
		<div class="alert alert-danger" role="alert">
			<span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
		  	<span class="sr-only">Error:</span>
		  	Sorry, we couldn't find your vehicle's details. Click the button below and we'll give you a call to discuss your service booking.
		</div>
		<div class="form-group text-center">
			<COG:CustomerContactCallBack ID="callback" runat="server" Text="Let us call you!" CssClass="btn btn--primary" SendFailedPageUrl="../email-error" ThankYouPageUrl="../call-me-back/thank-you" OnClientClick="return isFormValid();" SendToBlueskyLMS="true">
				<COG:DealerToCustomerEmailParams ID="cep2" runat="server" EmailSubject="We'll be calling you back about your service" EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToClient.html" />
				<COG:CustomerToDealerEmailParams ID="dep2" runat="server" EmailSubject="New Service Booking Call-Back Request" EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToDealer.html" EnquiryType="Call Back Request" EnquiryTarget="Dealer" />
			</COG:CustomerContactCallBack>
		</div>
	</asp:panel>
	<asp:panel id="timeout" runat="server">
		<div class="alert alert-danger" role="alert">
			<span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span>
		  	<span class="sr-only">Error:</span>
		  	Sorry, we can't check your vehicle's details at this time. Click the button below and we'll give you a call to discuss your service booking.
		</div>
		<div class="form-group text-center">
			<COG:CustomerContactCallBack ID="callback2" runat="server" Text="Let us call you!" CssClass="btn btn--primary" SendFailedPageUrl="../email-error" ThankYouPageUrl="../call-me-back/thank-you" OnClientClick="return isFormValid();" SendToBlueskyLMS="true">
				<COG:DealerToCustomerEmailParams ID="cep3" runat="server" EmailSubject="We'll be calling you back about your service" EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToClient.html" />
				<COG:CustomerToDealerEmailParams ID="dep3" runat="server" EmailSubject="New Service Booking Call-Back Request" EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToDealer.html" EnquiryType="Call Back Request" EnquiryTarget="Dealer" />
			</COG:CustomerContactCallBack>
		</div>
	</asp:panel>

	<!-- Default opening hours; see documentation for how to set opening hours -->
	<COG:ServiceBookingAvailability ID="defaultHours" runat="server" Type="Default" ClosedBankHolidays="true" BankHolidayRegion="EnglandAndWales" LeadTimeDays="3">
		<COG:ServiceBookingDay ID="mon" runat="server" Day="Monday" StartTime="08:00" EndTime="17:00" />
		<COG:ServiceBookingDay ID="tue" runat="server" Day="Tuesday" StartTime="08:00" EndTime="17:00" />
		<COG:ServiceBookingDay ID="wed" runat="server" Day="Wednesday" StartTime="08:00" EndTime="17:00" />
		<COG:ServiceBookingDay ID="thur" runat="server" Day="Thursday" StartTime="08:00" EndTime="17:00" />
		<COG:ServiceBookingDay ID="fri" runat="server" Day="Friday" StartTime="08:00" EndTime="17:00" />
		<COG:ServiceBookingDay ID="sat" runat="server" Day="Saturday" StartTime="09:00" EndTime="14:00" />
		<COG:ServiceBookingDay ID="sun" runat="server" Day="Sunday" State="Closed" />
	</COG:ServiceBookingAvailability>

	<COG:ServiceBookingCalendarScriptBlock ID="sbcsb1" runat="server" ScriptOpeningTimes="false" />
	
</form>