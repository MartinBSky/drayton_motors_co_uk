<form class="form">
    <div class="mb-3">
        <fieldset id="regLookupForm">
            <div class="mb-3">
                <div class="input-group">
                    <COG:CarWebTextBox ID="regNumber"
                        runat="server"
                        DataField="VehicleRegNumber"
                        Placeholder="Your vehicle's registration number"
                        Required="true"
                        CssClass="form-control col-12 col-md-auto mb-4 mb-md-0"></COG:CarWebTextBox>
                    <COG:ServerSideValidationErrorsList ID="errors1"
                        runat="server"
                        CssClass="error"></COG:ServerSideValidationErrorsList>
                    <COG:CarWebRegLookup ID="regLookup"
                        runat="server"
                        SuccessPanel="success"
                        FailurePanel="failure"
                        TimeoutPanel="timeout"
                        Timeout="1500"
                        Text="Find your vehicle"
                        CssClass="btn btn-primary col-md-auto col-12" />
                </div>
            </div>
        </fieldset>
    </div>
    <asp:updatepanel id="up1"
        runat="server"
        class="mb-3">
        <ContentTemplate>
            <asp:Panel ID="success"
                runat="server">
                <h2 class="mb-3">
                    <COG:CarWebDataFieldLiteral runat="server"
                        DataField="VehicleMake"></COG:CarWebDataFieldLiteral>
                    <COG:CarWebDataFieldLiteral runat="server"
                        DataField="VehicleModel"></COG:CarWebDataFieldLiteral>
                    |
                    <COG:CarWebDataFieldLiteral runat="server"
                        DataField="VehicleYear"></COG:CarWebDataFieldLiteral>
                    |
                    <COG:CarWebDataFieldLiteral runat="server"
                        DataField="VehicleEngineCapacity"></COG:CarWebDataFieldLiteral>
                    <COG:CarWebDataFieldLiteral runat="server"
                        DataField="VehicleFuelType"></COG:CarWebDataFieldLiteral>
                    <!--<COG:CarWebDataFieldLiteral runat="server" DataField="VehicleMOTExpiryDate"></COG:CarWebDataFieldLiteral>-->
                </h2>
                <COG:ServerSideValidationErrorsList ID="errors2"
                    runat="server"
                    cssClass="alert alert-danger ps-5"></COG:ServerSideValidationErrorsList>
                <div class="mb-3 date-picker">
                    <div class="input-group">
                        <span class="input-group-text">
                            <i class="fa-solid fa-calendar"></i>
                        </span>
                        <COG:ServiceBookingTextBox ID="preferredDate"
                            runat="server"
                            DataField="PreferredServiceDate"
                            Placeholder="Preferred date"
                            AutoPostBack="true"
                            Required="true"
                            CssClass="form-control flatpickr flatpickr-input">
                        </COG:ServiceBookingTextBox>
                    </div>
                </div>
                <div class="mb-3">
                    <div class="input-group">
                        <span class="input-group-text">
                            <i class="fa-solid fa-clock"></i>
                        </span>
                        <COG:ServiceBookingTimeSelect ID="preferredTime"
                            runat="server"
                            DefaultOptionText="Preferred time"
                            Required="true"
                            CssClass="form-control"></COG:ServiceBookingTimeSelect>
                    </div>
                </div>
                <div class="mb-3">
                    <COG:ServiceBookingTextBox ID="mileage"
                        runat="server"
                        DataField="VehicleMileage"
                        Placeholder="Your vehicle's mileage"
                        Required="true"
                        MinValue="1"
                        CssClass="form-control"></COG:ServiceBookingTextBox>
                </div>
                <div id="service-options">
                    <div class="btn-group mb-3">
                        <!-- Service options: see documentation for details of how to set these up -->
                        <COG:ServiceBookingOption ID="o1"
                            runat="server"
                            TitleForEmail="Minor Service"
                            PriceForEmail="From £99"
                            YearRule="YoungerThan"
                            YearValue="3"
                            FuelRule="AnyOrOther"
                            OptionGroup="Service"
                            cssClass="btn btn-outline-primary service-option">
                            <strong>Minor Service</strong><br />
                            From £99
                        </COG:ServiceBookingOption>
                        <COG:ServiceBookingOption ID="o2"
                            runat="server"
                            TitleForEmail="Minor Service"
                            PriceForEmail="From £109"
                            YearRule="OlderThan"
                            YearValue="3"
                            FuelRule="AnyOrOther"
                            OptionGroup="Service"
                            cssClass="btn btn-outline-primary service-option">
                            <strong>Minor Service</strong><br />
                            From £109
                        </COG:ServiceBookingOption>
                        <COG:ServiceBookingOption ID="o3"
                            runat="server"
                            TitleForEmail="Major Service"
                            PriceForEmail="From £139"
                            YearRule="YoungerThan"
                            YearValue="3"
                            FuelRule="AnyOrOther"
                            OptionGroup="Service"
                            cssClass="btn btn-outline-primary service-option">
                            <strong>Major Service</strong><br />
                            From £139
                        </COG:ServiceBookingOption>
                        <COG:ServiceBookingOption ID="o4"
                            runat="server"
                            TitleForEmail="Major Service"
                            PriceForEmail="From £159"
                            YearRule="OlderThan"
                            YearValue="3"
                            FuelRule="AnyOrOther"
                            OptionGroup="Service"
                            cssClass="btn btn-outline-primary service-option">
                            <strong>Major Service</strong><br />
                            From £159
                        </COG:ServiceBookingOption>
                    </div>
                    <div class="btn-group mb-3">
                        <COG:ServiceBookingOption ID="o5"
                            runat="server"
                            TitleForEmail="Tyre Check"
                            PriceForEmail="FREE!"
                            cssClass="btn btn-outline-primary service-option">
                            <strong>Tyre Check</strong><br />
                            FREE
                        </COG:ServiceBookingOption>
                        <COG:ServiceBookingOption ID="o6"
                            runat="server"
                            TitleForEmail="MOT"
                            YearRule="OlderThan"
                            YearValue="3"
                            PriceForEmail="£39"
                            cssClass="btn btn-outline-primary service-option">
                            <strong>MOT</strong><br />
                            £39
                        </COG:ServiceBookingOption>
                    </div>
                </div>
                <input type="hidden"
                    id="optionSelected"
                    name="optionSelected"
                    value="false" />
                <div class="mb-3">
                    <COG:ServiceBookingTextBox ID="additional"
                        runat="server"
                        DataField="AdditionalInformation"
                        Placeholder="Tell us any additional information or requirements here"
                        TextMode="MultiLine"
                        Rows="5"
                        CssClass="form-control"></COG:ServiceBookingTextBox>
                </div>
                <div class="mb-3 text-center">
                    <COG:ServiceBookingBookService ID="book"
                        runat="server"
                        SendFailedPageUrl="../email-error"
                        ThankYouPageUrl="../thank-you"
                        Text="Book your service"
                        CssClass="btn btn-primary gtm-track--submit_booking"
                        SendToBlueskyLMS="true">
                        <COG:DealerToCustomerEmailParams ID="cep1"
                            runat="server"
                            EmailSubject="Your Service Booking"
                            EmailTemplate="/COGTemplates/Emails/ServiceBookingToClient.html" />
                        <COG:CustomerToDealerEmailParams ID="dep1"
                            runat="server"
                            EmailSubject="New Service Booking Request"
                            EmailTemplate="/COGTemplates/Emails/ServiceBookingToDealer.html"
                            EnquiryType="Service Booking"
                            EnquiryTarget="Dealer" />
                    </COG:ServiceBookingBookService>
                </div>
            </asp:Panel>
        </ContentTemplate>
    </asp:updatepanel>
    <asp:panel id="failure"
        runat="server">
        <div class="alert alert-danger"
            role="alert">
            <span class="glyphicon glyphicon-exclamation-sign"
                aria-hidden="true"></span>
            <span class="visually-hidden">Error:</span>
            Sorry, we couldn't find your vehicle's details. Click the button below and
            we'll give you a call to discuss your service booking.
        </div>
        <div class="mb-3 text-center">
            <COG:CustomerContactCallBack ID="callback"
                runat="server"
                Text="Let us call you!"
                CssClass="btn btn-primary"
                SendFailedPageUrl="../email-error"
                ThankYouPageUrl="../call-me-back/thank-you"
                OnClientClick="return isFormValid();"
                SendToBlueskyLMS="true">
                <COG:DealerToCustomerEmailParams ID="cep2"
                    runat="server"
                    EmailSubject="We'll be calling you back about your service"
                    EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToClient.html" />
                <COG:CustomerToDealerEmailParams ID="dep2"
                    runat="server"
                    EmailSubject="New Service Booking Call-Back Request"
                    EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToDealer.html"
                    EnquiryType="Call Back Request"
                    EnquiryTarget="Dealer" />
            </COG:CustomerContactCallBack>
        </div>
    </asp:panel>
    <asp:panel id="timeout"
        runat="server">
        <div class="alert alert-danger"
            role="alert">
            <span class="glyphicon glyphicon-exclamation-sign"
                aria-hidden="true"></span>
            <span class="visually-hidden">Error:</span>
            Sorry, we can't check your vehicle's details at this time. Click the
            button below and we'll give you a call to discuss your service booking.
        </div>
        <div class="mb-3 text-center">
            <COG:CustomerContactCallBack ID="callback2"
                runat="server"
                Text="Let us call you!"
                CssClass="btn btn-primary"
                SendFailedPageUrl="../email-error"
                ThankYouPageUrl="../call-me-back/thank-you"
                SendToBlueskyLMS="true">
                <COG:DealerToCustomerEmailParams ID="cep3"
                    runat="server"
                    EmailSubject="We'll be calling you back about your service"
                    EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToClient.html" />
                <COG:CustomerToDealerEmailParams ID="dep3"
                    runat="server"
                    EmailSubject="New Service Booking Call-Back Request"
                    EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToDealer.html"
                    EnquiryType="Call Back Request"
                    EnquiryTarget="Dealer" />
            </COG:CustomerContactCallBack>
        </div>
    </asp:panel>
    <!-- Default opening hours; see documentation for how to set opening hours -->
    <COG:ServiceBookingAvailability ID="defaultHours"
        runat="server"
        Type="Default"
        ClosedBankHolidays="true"
        BankHolidayRegion="EnglandAndWales"
        LeadTimeDays="3">
        <COG:ServiceBookingDay ID="mon"
            runat="server"
            Day="Monday"
            StartTime="08:00"
            EndTime="17:00" />
        <COG:ServiceBookingDay ID="tue"
            runat="server"
            Day="Tuesday"
            StartTime="08:00"
            EndTime="17:00" />
        <COG:ServiceBookingDay ID="wed"
            runat="server"
            Day="Wednesday"
            StartTime="08:00"
            EndTime="17:00" />
        <COG:ServiceBookingDay ID="thur"
            runat="server"
            Day="Thursday"
            StartTime="08:00"
            EndTime="17:00" />
        <COG:ServiceBookingDay ID="fri"
            runat="server"
            Day="Friday"
            StartTime="08:00"
            EndTime="17:00" />
        <COG:ServiceBookingDay ID="sat"
            runat="server"
            Day="Saturday"
            StartTime="09:00"
            EndTime="14:00" />
        <COG:ServiceBookingDay ID="sun"
            runat="server"
            Day="Sunday"
            State="Closed" />
    </COG:ServiceBookingAvailability>
    <COG:ServiceBookingCalendarScriptBlock ID="sbcsb1"
        runat="server"
        ScriptOpeningTimes="false" />
</form>