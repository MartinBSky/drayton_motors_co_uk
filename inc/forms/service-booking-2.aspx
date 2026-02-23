<form class="form">

  <div class="mb-5">
    <fieldset id="regLookupForm">
      <div class="d-flex flex-column flex-sm-row gap-3">
        <COG:CarWebTextBox
        ID="regNumber"
        runat="server"
        DataField="VehicleRegNumber"
        Placeholder="Your vehicle's registration number"
        Required="true"
        CssClass="form-control w-auto"
        ></COG:CarWebTextBox>

        <COG:CarWebRegLookup
        ID="regLookup"
        runat="server"
        SuccessPanel="success"
        FailurePanel="failure"
        TimeoutPanel="timeout"
        Timeout="1500"
        Text="Find your vehicle"
        CssClass="btn btn-primary"
        />
      </div>
      <COG:ServerSideValidationErrorsList
      ID="errors1"
      runat="server"
      CssClass="error"
      ></COG:ServerSideValidationErrorsList>
    </fieldset>
  </div>

  <asp:updatepanel id="up1" runat="server" class="mb-4">
    <ContentTemplate>
      <asp:Panel ID="success" runat="server">

        <div class="card mb-5 p-3 bg-light">
          <div class="card-body">
            <div class="d-flex flex-wrap align-items-end justify-content-between gap-3">
              <div>
                <h2 class="h5">
                  <COG:CarWebDataFieldLiteral
                  runat="server"
                  DataField="VehicleYear"
                  ></COG:CarWebDataFieldLiteral>
                  <COG:CarWebDataFieldLiteral
                    runat="server"
                    DataField="VehicleMake"
                  ></COG:CarWebDataFieldLiteral>
                  <COG:CarWebDataFieldLiteral
                    runat="server"
                    DataField="VehicleModel"
                  ></COG:CarWebDataFieldLiteral>
                </h2>
                <h3 class="h6 mb-0">
                  <COG:CarWebDataFieldLiteral
                  runat="server"
                  DataField="VehicleVersion"
                  ></COG:CarWebDataFieldLiteral>
                  <COG:CarWebDataFieldLiteral
                    runat="server"
                    DataField="VehicleEngineCapacity"
                  ></COG:CarWebDataFieldLiteral>
                  <COG:CarWebDataFieldLiteral
                    runat="server"
                    DataField="VehicleFuelType"
                  ></COG:CarWebDataFieldLiteral>
                  <!--<COG:CarWebDataFieldLiteral runat="server" DataField="VehicleMOTExpiryDate"></COG:CarWebDataFieldLiteral>-->
                </h3>                
              </div>
              <a href="/service-booking/step-1/">not the right vehicle?</a>
            </div>
          </div>
        </div>

        <COG:ServerSideValidationErrorsList
          ID="errors2"
          runat="server"
          cssClass="alert alert-danger ps-5"
        ></COG:ServerSideValidationErrorsList>

        <h3 class="text-center text-md-start mb-4">Appointment details</h3>

        <div class="d-flex flex-column flex-md-row gap-3 mb-4">
          <div>
            <label class="form-label" for="preferredDate">Appointment date</label>
            <COG:ServiceBookingTextBox
            ID="preferredDate"
            runat="server"
            DataField="PreferredServiceDate"
            Placeholder="Preferred date"
            AutoPostBack="true"
            Required="true"
            CssClass="form-select ignore-read-only flatpickr flatpickr-input"
            ></COG:ServiceBookingTextBox>
          </div>
          <div>
            <label class="form-label" for="preferredTime">Appointment time</label>
            <COG:ServiceBookingTimeSelect
            ID="preferredTime"
            runat="server"
            DefaultOptionText="Preferred time"
            Required="true"
            CssClass="form-select text-muted"
            ></COG:ServiceBookingTimeSelect>
          </div>
          <div>
            <label class="form-label" for="mileage">Vehicle mileage</label>
            <COG:ServiceBookingTextBox
              ID="mileage"
              runat="server"
              DataField="VehicleMileage"
              Placeholder="Your vehicle's mileage"
              Required="true"
              MinValue="1"
              CssClass="form-control"
            ></COG:ServiceBookingTextBox>
          </div>          
        </div>

        <bsk-service-booking-options>
          <p class="text-center text-md-start">Please select from the options below which service you require:</p>
          <div id="service-options" class="d-flex flex-wrap gap-3 mb-4" slot="options">
            <COG:ServiceBookingOption
              ID="o1"
              runat="server"
              TitleForEmail="Minor Service"
              PriceForEmail="£99"
              YearRule="YoungerThan"
              YearValue="3"
              FuelRule="AnyOrOther"
              OptionGroup="Service"
              cssClass="service-option"
            >
              <span class="service-option__icon"><i class="fa-solid fa-wrench"></i></span>
              <div class="service-option__title">
                <span data-bs-toggle="tooltip" title="Info about service option here"><i class="fa-solid fa-circle-info"></i></span>
                <strong>Minor service</strong>
              </div>
              £99
            </COG:ServiceBookingOption>

            <COG:ServiceBookingOption
              ID="o2"
              runat="server"
              TitleForEmail="Minor Service"
              PriceForEmail="£109"
              YearRule="OlderThan"
              YearValue="3"
              FuelRule="AnyOrOther"
              OptionGroup="Service"
              cssClass="service-option"
            >
              <span class="service-option__icon"><i class="fa-solid fa-wrench"></i></span>
              <div class="service-option__title">
                <span data-bs-toggle="tooltip" title="Info about service option here"><i class="fa-solid fa-circle-info"></i></span>
                <strong>Minor service</strong>
              </div>
              £109
            </COG:ServiceBookingOption>

            <COG:ServiceBookingOption
              ID="o3"
              runat="server"
              TitleForEmail="Major Service"
              PriceForEmail="£139"
              YearRule="YoungerThan"
              YearValue="3"
              FuelRule="AnyOrOther"
              OptionGroup="Service"
              cssClass="service-option"
            >
              <span class="service-option__icon"><i class="fa-solid fa-wrench"></i></span>
              <div class="service-option__title">
                <span data-bs-toggle="tooltip" title="Info about service option here"><i class="fa-solid fa-circle-info"></i></span>
                <strong>Major service</strong>
              </div>
              £139
            </COG:ServiceBookingOption>

            <COG:ServiceBookingOption
              ID="o4"
              runat="server"    
              TitleForEmail="Major Service"
              PriceForEmail="£159"
              YearRule="OlderThan"
              YearValue="3"
              FuelRule="AnyOrOther"
              OptionGroup="Service"
              cssClass="service-option"
            >
              <span class="service-option__icon"><i class="fa-solid fa-wrench"></i></span>
              <div class="service-option__title">
                <span data-bs-toggle="tooltip" title="Info about service option here"><i class="fa-solid fa-circle-info"></i></span>
                <strong>Major service</strong>
              </div>
              £159
            </COG:ServiceBookingOption>

            <COG:ServiceBookingOption
              ID="o5"
              runat="server"
              TitleForEmail="Tyre Check"
              PriceForEmail="FREE!"
              cssClass="service-option"
            >
              <span class="service-option__icon"><i class="fa-solid fa-wrench"></i></span>
              <div class="service-option__title">
                <span data-bs-toggle="tooltip" title="Info about service option here"><i class="fa-solid fa-circle-info"></i></span>
                <strong>Tyre check</strong>
              </div>
              FREE
            </COG:ServiceBookingOption>

            <COG:ServiceBookingOption
              ID="o6"
              runat="server"
              TitleForEmail="MOT"
              YearRule="OlderThan"
              YearValue="3"
              PriceForEmail="£39"
              cssClass="service-option" 
            >
              <span class="service-option__icon"><i class="fa-solid fa-wrench"></i></span>
              <div class="service-option__title">
                <span data-bs-toggle="tooltip" title="Info about service option here"><i class="fa-solid fa-circle-info"></i></span>
                <strong>MOT</strong>
              </div>
              £39
            </COG:ServiceBookingOption>
          </div>  
        </bsk-service-booking-options>

        <input
          type="hidden"
          id="optionSelected"
          name="optionSelected"
          value="false"
        />

        <div class="text-center text-md-start mb-4">
          <label class="form-label" for="additional">Please enter any additional information below</label>
          <COG:ServiceBookingTextBox
            ID="additional"
            runat="server"
            DataField="AdditionalInformation"
            Placeholder="Additional information..."
            TextMode="MultiLine"
            Rows="5"
            CssClass="form-control"
          ></COG:ServiceBookingTextBox>
        </div>

        <div class="mb-4">
          <COG:ServiceBookingBookService
            ID="book"
            runat="server"
            SendFailedPageUrl="../email-error"
            ThankYouPageUrl="../thank-you"
            Text="Book appointment"
            CssClass="btn btn-primary gtm-track--submit_booking"
            SendToBlueskyLMS="true"
          >
            <COG:DealerToCustomerEmailParams
              ID="cep1"
              runat="server"
              EmailSubject="Your Service Booking"
              EmailTemplate="/COGTemplates/Emails/ServiceBookingToClient.html"
            />
            <COG:CustomerToDealerEmailParams
              ID="dep1"
              runat="server"
              EmailSubject="New Service Booking Request"
              EmailTemplate="/COGTemplates/Emails/ServiceBookingToDealer.html"
              EnquiryType="Service Booking"
              EnquiryTarget="Dealer"
            />
          </COG:ServiceBookingBookService>
        </div>
      </asp:Panel>
    </ContentTemplate>
  </asp:updatepanel>
  <asp:panel id="failure" runat="server">
    <div class="alert alert-danger" role="alert">
      <span
        class="glyphicon glyphicon-exclamation-sign"
        aria-hidden="true"
      ></span>
      <span class="visually-hidden">Error:</span>
      Sorry, we couldn't find your vehicle's details. Click the button below and
      we'll give you a call to discuss your service booking.
    </div>
    <div class="mb-3 text-center">
      <COG:CustomerContactCallBack
        ID="callback"
        runat="server"
        Text="Let us call you!"
        CssClass="btn btn-primary"
        SendFailedPageUrl="../email-error"
        ThankYouPageUrl="../call-me-back/thank-you"
        OnClientClick="return isFormValid();"
        SendToBlueskyLMS="true"
      >
        <COG:DealerToCustomerEmailParams
          ID="cep2"
          runat="server"
          EmailSubject="We'll be calling you back about your service"
          EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToClient.html"
        />
        <COG:CustomerToDealerEmailParams
          ID="dep2"
          runat="server"
          EmailSubject="New Service Booking Call-Back Request"
          EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToDealer.html"
          EnquiryType="Call Back Request"
          EnquiryTarget="Dealer"
        />
      </COG:CustomerContactCallBack>
    </div>
  </asp:panel>
  <asp:panel id="timeout" runat="server">
    <div class="alert alert-danger" role="alert">
      <span
        class="glyphicon glyphicon-exclamation-sign"
        aria-hidden="true"
      ></span>
      <span class="visually-hidden">Error:</span>
      Sorry, we can't check your vehicle's details at this time. Click the
      button below and we'll give you a call to discuss your service booking.
    </div>
    <div class="mb-3 text-center">
      <COG:CustomerContactCallBack
        ID="callback2"
        runat="server"
        Text="Let us call you!"
        CssClass="btn btn-primary"
        SendFailedPageUrl="../email-error"
        ThankYouPageUrl="../call-me-back/thank-you"
        SendToBlueskyLMS="true"
      >
        <COG:DealerToCustomerEmailParams
          ID="cep3"
          runat="server"
          EmailSubject="We'll be calling you back about your service"
          EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToClient.html"
        />
        <COG:CustomerToDealerEmailParams
          ID="dep3"
          runat="server"
          EmailSubject="New Service Booking Call-Back Request"
          EmailTemplate="/COGTemplates/Emails/ServiceBookingCallbackToDealer.html"
          EnquiryType="Call Back Request"
          EnquiryTarget="Dealer"
        />
      </COG:CustomerContactCallBack>
    </div>
  </asp:panel>

  <!-- Default opening hours; see documentation for how to set opening hours -->
  <COG:ServiceBookingAvailability
    ID="defaultHours"
    runat="server"
    Type="Default"
    ClosedBankHolidays="true"
    BankHolidayRegion="EnglandAndWales"
    LeadTimeDays="3"
  >
    <COG:ServiceBookingDay
      ID="mon"
      runat="server"
      Day="Monday"
      StartTime="08:00"
      EndTime="17:00"
    />
    <COG:ServiceBookingDay
      ID="tue"
      runat="server"
      Day="Tuesday"
      StartTime="08:00"
      EndTime="17:00"
    />
    <COG:ServiceBookingDay
      ID="wed"
      runat="server"
      Day="Wednesday"
      StartTime="08:00"
      EndTime="17:00"
    />
    <COG:ServiceBookingDay
      ID="thur"
      runat="server"
      Day="Thursday"
      StartTime="08:00"
      EndTime="17:00"
    />
    <COG:ServiceBookingDay
      ID="fri"
      runat="server"
      Day="Friday"
      StartTime="08:00"
      EndTime="17:00"
    />
    <COG:ServiceBookingDay
      ID="sat"
      runat="server"
      Day="Saturday"
      StartTime="09:00"
      EndTime="14:00"
    />
    <COG:ServiceBookingDay
      ID="sun"
      runat="server"
      Day="Sunday"
      State="Closed"
    />
  </COG:ServiceBookingAvailability>

  <COG:ServiceBookingCalendarScriptBlock
    ID="sbcsb1"
    runat="server"
    ScriptOpeningTimes="false"
  />
</form>
