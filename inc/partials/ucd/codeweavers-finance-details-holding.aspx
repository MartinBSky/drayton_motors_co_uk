<section class="px-2 py-5 bg-light text-center px-3"
    id="finance">
    <h2>Finance Options</h2>
    <p>Select the type of finance you would like from the tabs below.</p>
    <%-- AutoTransact & AutoTransact Valuations Literals --%>
    <COG:AutoTransactLiteral ID="ATCanReserve"
        runat="server"
        DataField="CanReserve"
        Visible="false" />
    <COG:AutoTransactLiteral ID="ATReservationFee"
        runat="server"
        DataField="ReservationFee"
        Visible="false" />
    <COG:AutoTransactLiteral ID="ATPaymentProvider"
        runat="server"
        DataField="PaymentProvider"
        Visible="false" />
    <COG:AutoTransactLiteral ID="ATCanValuation"
        runat="server"
        DataField="CanValuation"
        Visible="false" />
    <COG:AutoTransactLiteral ID="ATCanFullPurchase"
        runat="server"
        DataField="CanFullPurchase"
        Visible="false" />
    <COG:AutoTransactLiteral ID="ATCanFinance"
        runat="server"
        DataField="CanFinance"
        Visible="false" />
    <COG:AutoTransactLiteral ID="ATCanOrder"
        runat="server"
        DataField="CanReserve"
        Visible="false" />
    <script>
    console.log("<%If ATCanOrder.Text = "True" %>ATCanOrder Available<%Else%>No ATCanOrder<%End If %>");
    console.log("<%If ATCanReserve.Text = "True" %>ATCanReserve Available<%Else%>No ATCanReserve<%End If %>");
    console.log("<%If ATReservationFee.Text = "True" %>ATReservationFee Available<%Else%>No ATReservationFee<%End If %>");
    console.log("<%If ATCanFullPurchase.Text = "True" %>ATCanFullPurchase Available<%Else%>No ATCanFullPurchase<%End If %>");
    console.log("<%If ATCanValuation.Text = "True" %>ATCanValuation Available<%Else%>No ATCanValuation<%End If %>");
    console.log("<%If ATCanFinance.Text = "True" %>ATCanFinance Available<%Else%>No ATCanFinance<%End If %>");
    console.log("<%If ATPaymentProvider.Text = "True" %>ATPaymentProvider Available<%Else%>No ATPaymentProvider<%End If %>");
    </script>
    <COG:AutoTransactValuationsDataField runat="server"
        ID="ValuationCertificateId"
        DataField="ValuationCertificateId"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="ValuationCertificateURL"
        DataField="ValuationCertificateURL"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="VehiclePrice"
        DataField="VehiclePrice"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="RemainingBalance"
        DataField="RemainingBalance"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="PurchaseTypeMinimumValue"
        DataField="PurchaseTypeMinimumValue"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="CashbackAmount"
        DataField="CashbackAmount"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="TowardsYourNewCarValue"
        DataField="TowardsYourNewCarValue"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="VehicleReg"
        DataField="VehicleReg"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="VehicleMileage"
        DataField="VehicleMileage"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="HasOutstandingFinance"
        DataField="HasOutstandingFinance"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="OutstandingFinanceAmount"
        DataField="OutstandingFinanceAmount"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="VehicleMake"
        DataField="VehicleMake"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="VehicleModel"
        DataField="VehicleModel"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="VehicleDescription"
        DataField="VehicleDescription"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="VehicleValuation"
        DataField="VehicleValuation"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="partExAmount"
        DataField="PartExAmount"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="partExAmountRaw"
        DataField="PartExAmountRaw"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="FinancePartExCashDeposit"
        DataField="FinancePartExCashDeposit"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="FinancePartExCashback"
        DataField="FinancePartExCashback"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="PartExRemainingBalance"
        DataField="PartExRemainingBalance"
        Visible="false" />
    <COG:AutoTransactValuationsDataField runat="server"
        ID="CanValuation"
        DataField="CanValuation"
        Visible="false" />
    <%-- AutoTransact & AutoTransact Valuations Literals --%>
    <%-- CodeWeavers Literals --%>
    <COG:CodeWeaversData runat="server"
        QuoteSetupPanel="PnlQuoteSetupContent"
        QuoteSummaryPanels="updQuoteSummary1,updQuoteSummary2"
        MonthlyPaymentPanel="MonthlyPaymentPanel"
        DepositPanel="DepositPanel"
        OnlyShowMileageForPCP="true"
        MileagePanel="mileagePanel"
        HPDetailsPanel="hpPanel"
        PCPDetailsPanel="pcpPanel"
        CSDetailsPanel="csPanel"
        UpdateMode="Automatic"
        UseCWDisplayBlocks="true" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="APIError"
        ID="litApiError"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="QuoteReference"
        ID="litQuoteRef"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="JourneyLauncherURL"
        ID="litJourneyLauncher"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="Notifications"
        ID="litNotifications"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="RegularPayment"
        ID="litRegularPayment"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="Apr"
        ID="litApr"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="Residual"
        ID="litResidual"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="AdvancedRentals"
        ID="litAdvancedRentals"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="AnnualMileage"
        ID="litAnnualMileage"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="Balance"
        ID="litBalance"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="ChargesForCredit"
        ID="litChargesForCredit"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="ContractMileage"
        ID="litContractMileage"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="ExcessMileageRate"
        ID="litExcessMileageRate"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="HasExpired"
        ID="litHasExpired"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="NumberOfPayments"
        ID="litNumberOfPayments"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="QuotedAt"
        ID="litQuotedAt"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="RateOfInterest"
        ID="litRateOfInterest"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="Term"
        ID="litTerm"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="TotalAmountPayable"
        ID="litTotalAmountPayable"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="TotalDeposit"
        ID="litTotalDeposit"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="TotalPrice"
        ID="litTotalPrice"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="ValidTo"
        ID="litValidTo"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="Deposit"
        ID="litDeposit"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="Fees"
        ID="litFees"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="ExternalIdentifier"
        ID="litExternalIdentifier"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="IsResidualBased"
        ID="litIsResidualBased"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="Key"
        ID="litKey"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="Lender"
        ID="litLender"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="LenderLogo"
        ID="litLenderLogo"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="Name"
        ID="litName"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="TermName"
        ID="litTermName"
        Visible="false" />
    <COG:CodeWeaversLiteral runat="server"
        DataField="Type"
        ID="litType"
        Visible="false" />
    <%-- CodeWeavers Literals --%>
    <asp:UpdatePanel ID="CWPanel"
        runat="server"
        UpdateMode="Conditional">
        <ContentTemplate>
            <%-- Control tabs --%>
            <div class="row">
                <div class="col-12">
                    <COG:AutoTransactPurchaseTypeRadioButtonList ID="purchaseType"
                        runat="server"
                        FinanceTypeOrder="PCP,HP,CS,FullPurchase"
                        DefaultFinanceType="PCP"
                        RepeatDirection="Horizontal"
                        AutoPostBack="true"
                        HPDisplayName="HP"
                        PCPDisplayName="PCP"
                        CSDisplayName="Conditional Sale"
                        ShowFullPurchase="true"
                        FullPurchaseDisplayName="Cash"
                        ShowReserve="false"
                        ReserveDisplayName="Reserve"
                        ShowFinance="true"
                        PurchaseTypeOrder="Finance,FullPurchase" />
                </div><!-- Col End -->
            </div><!-- Row End -->
            <%-- Control tabs --%>
            <%-- Finance Tab Info --%>
            <asp:UpdatePanel runat="server"
                UpdateMode="Conditional">
                <ContentTemplate>
                    <asp:Panel ID="updQuoteSummary1"
                        runat="server">
                        <% If litType.Text="PCP" OR litType.Text="Hire Purchase" Or litType.Text="Conditional Sale" Then %>
                        <p class="text-center mb-3 mt-3">
                            <span class="display-4"><strong>£<%=litRegularPayment.Text %></strong> Per Month</span>
                        </p>
                        <% End If %>
                        <% If (litType.Text="PCP" ) Then %>
                        <p class="text-center px-3 mb-4 x-small">(PCP) Subject to excess mileage and fair wear and tear, charges may apply; 18s+. Subject to status & availability. T&Cs apply. Ordered by 30/09/2023</p>
                        <% Else If (litType.Text="Hire Purchase" ) Then %>
                        <p class="text-center px-3 mb-4 x-small">(HP) 18s+. Subject to status & availability. T&Cs apply. Ordered by 30/09/2023</p>
                        <% Else If (litType.Text="Conditional Sale" ) Then %>
                        <p class="text-center px-3 mb-4 x-small">(Conditional Sale) 18s+. Subject to status & availability. T&Cs apply. Ordered by 30/09/2023</p>
                        <% End If %>
                    </asp:Panel>
                </ContentTemplate>
            </asp:UpdatePanel>
            <%-- Finance Tab Info --%>
            <%-- Cash Tab Info --%>
            <%If purchaseType.SelectedPurchaseType = Bluesky.AutoTransact.Data.Models.PurchaseTypes.FullPurchase %>
            <!-- <p class="text-center px-3 my-4 x-small">(Cash Sale) Subject to excess mileage and fair wear and tear, charges
            may apply; or iii) replace: part exchange the vehicle with Solutions Personal Contract Plan. 18s+. Subject
            to status & availability. T&Cs apply. Ordered by 31/12/<%=Year(Now)%>.</p> -->
            <%End If %>
            <%-- Cash Tab Info --%>
            <asp:Panel runat="server"
                ID="PnlQuoteSetupContent"
                AutoPostBack="true">
                <%-- :NOT IN USE:  Monthly Payment Panel --%>
                <!-- <asp:Panel ID="MonthlyPaymentPanel" runat="server">
                <div class="form-group clearfix">
                    <label for="deposit" class="col-sm-2 control-label">Monthly Payment</label>
                    <div class="col-sm-2">
                        <COG:CodeWeaversTextBox runat="server" ID="txtRegularPayment" ControlType="RegularPayment" AutoPostBack="true" CssClass="form-control" />
                    </div>
                </div>
            </asp:Panel>-->
                <%-- :NOT IN USE: Monthly Payment Panel --%>
                <% If litType.Text="PCP" OR litType.Text="Hire Purchase" Or litType.Text="Conditional Sale" Then %>
                <%-- Mileage Slider --%>
                <asp:Panel id="mileagePanel"
                    runat="server"
                    class="px-4">
                    <div class="form-group clearfix row mb-0">
                        <div class="col-8">
                            Mileage
                            <COG:CodeWeaversDropDown runat="server"
                                ID="annualMileage"
                                ControlType="AnnualMileage"
                                DefaultMileage="13000"
                                Increment="1000"
                                MinMileage="1000"
                                MaxMileage="25000"
                                CssClass="d-none"
                                AutoPostBack="true" />
                            <div id="mileage-slider"></div>
                        </div>
                        <div class="col-4 align-self-center mr-0 ml-auto">
                            <div class="values"><span class="slider-value"><span class="mileage-value"></span> Miles</span>
                            </div>
                        </div>
                    </div>
                    <div style="display:none">
                        <COG:CodeWeaversTextBox runat="server"
                            ID="txtAnnualMileage"
                            ControlType="AnnualMileage"
                            AutoPostBack="true" />
                    </div>
                </asp:Panel>
                <%-- Mileage Slider --%>
                <%-- Terms Slider --%>
                <div class="px-4">
                    <div class="form-group clearfix term row mb-0">
                        <div class="col-8">
                            Term
                            <COG:CodeWeaversDropDown runat="server"
                                ID="term"
                                ControlType="Term"
                                Increment="1"
                                CssClass="d-none"
                                AutoPostBack="true" />
                            <div id="term-slider"></div>
                        </div>
                        <div class="col-4 align-self-center mr-0 ml-auto">
                            <div class="values"> <span class="slider-value"><span class="term-value"></span> months</span>
                            </div>
                        </div>
                    </div>
                </div>
                <%-- Terms Slider --%>
                <%-- Deposit Slider --%>
                <asp:Panel id="DepositPanel"
                    runat="server"
                    class="px-4 mb-4">
                    <div class="form-group clearfix row mb-0">
                        <COG:CodeWeaversTextBox runat="server"
                            ID="txtDeposit"
                            ControlType="Deposit"
                            CssClass="d-none"
                            Increment="50"
                            AutoPostBack="true"
                            DepositIsFreeText="true" />
                        <div class="col-8">
                            Deposit
                            <COG:CodeWeaversDropdown runat="server"
                                ID="deposit"
                                ControlType="Deposit"
                                Increment="50"
                                CssClass="form-control d-none"
                                DepositIsFreeText="true"
                                AutoPostBack="true" />
                            <div id="deposit-slider"></div>
                        </div>
                        <div class="col-4 align-self-center mr-0 ml-auto">
                            <div class="values"> <span class="slider-value">£<span class="deposit-value"></span></span>
                            </div>
                        </div>
                    </div>
                </asp:Panel>
                <%-- Deposit Slider --%>
                <p class="text-center px-3 notification"><small><%=litNotifications.Text %></small></p>
                <Triggers>
                    <asp:AsyncPostBackTrigger ControlID="updateQuote"
                        EventName="Click" />
                </Triggers>
                <%If not purchaseType.SelectedPurchaseType = Bluesky.AutoTransact.Data.Models.PurchaseTypes.FullPurchase %>
                <span class="col-12 example text-center d-block d-md-none mb-4">View Representative Example</span>
                <% End If %>
                <% End If %>
            </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>
    <%-- AutoTrasnsact Loading --%>
    <asp:UpdateProgress id="updateProgress"
        runat="server"
        class="loader-bg">
        <ProgressTemplate>
            <div class="loader"></div>
        </ProgressTemplate>
    </asp:UpdateProgress>
    <%-- AutoTrasnsact Loading --%>
    <%-- AutoTrasnsact Valuations --%>
    <asp:UpdatePanel runat="server"
        UpdateMode="Conditional">
        <ContentTemplate>
            <asp:Panel runat="server"
                ID="valuationsPanel"
                class="autotransact_body">
                <%-- AutoTrasnsact Start Process Button --%>
                <asp:Panel ID="startValuations"
                    runat="server"
                    class="text-center valuation-start">
                    <COG:AutoTransactValuationNextButton ID="startValuationButton"
                        runat="server"
                        Text="Add a Part Exchange"
                        Step="StartValuation"
                        CssClass="button valuation-button" />
                </asp:Panel>
                <%-- AutoTrasnsact Start Process Button --%>
                <%-- Vehicle Info --%>
                <asp:Panel runat="server"
                    ID="valuationVehicleInfoPanel"
                    class="pt-3 border-top">
                    <COG:AutoTransactValuationResetButton ID="resetButton5"
                        runat="server"
                        Text="X"
                        GoToVehicleDetails="false"
                        class="col-12 button text-right" />
                    <div class="text-center">
                        <p class="mb-0">Your current car is:<br>
                            <strong><%=VehicleMake.Text %> <%=VehicleModel.Text %> <%=VehicleDescription.Text %>
                                <%=VehicleReg.Text %></strong>
                        </p>
                        <COG:AutoTransactValuationResetButton ID="resetButton"
                            runat="server"
                            Text="Not your vehicle?"
                            GoToVehicleDetails="false"
                            class="button highlight text-center" />
                    </div>
                </asp:Panel>
                <%-- Vehicle Info --%>
                <%-- Vehicle Details --%>
                <asp:UpdatePanel ID="vehicleDetails"
                    runat="server"
                    class="container"
                    UpdateMode="Conditional">
                    <ContentTemplate>
                        <div class="form">
                            <div class="row py-3 px-3 border-top bg-mid"
                                style="justify-content: center; align-items: center;">
                                <COG:AutoTransactValuationResetButton ID="resetButton4"
                                    Text="Close Part Exchange"
                                    runat="server"
                                    GoToVehicleDetails="false"
                                    class="col-12 button text-right" />
                                <div class="col-12">
                                    <h4 class="text-center">Add the registration of your current car</h4>
                                </div>
                                <div class="col-md-6">
                                    <COG:AutoTransactValuationTextBox runat="server"
                                        DataField="VehicleReg"
                                        Placeholder="Enter Reg"
                                        Required="true"
                                        class="col-12 reg form-control text-center" />
                                </div>
                                <div class="col-md-6">
                                    <COG:AutoTransactValuationTextBox runat="server"
                                        DataField="VehicleMileage"
                                        Required="true"
                                        MinValue="1"
                                        Placeholder="Enter Mileage"
                                        ValidatorType="Number"
                                        class="col-12 form-control text-center" />
                                </div>
                            </div>
                            <div class="row px-3 px-1 mb-2">
                                <div class="col-auto"
                                    id="outstanding-finance">
                                    <small>Any outstanding finance?<span>*</span></small>
                                    <COG:AutoTransactValuationRadioButton ID="hasOutstandingFinanceYes"
                                        runat="server"
                                        DataField="HasOutstandingFinance"
                                        Required="true"
                                        Text="Yes"
                                        Value="true" />
                                    <COG:AutoTransactValuationRadioButton ID="hasOutstandingFinanceNo"
                                        runat="server"
                                        DataField="HasOutstandingFinance"
                                        Required="true"
                                        Text="No"
                                        Value="false" />
                                </div>
                                <%If hasOutstandingFinanceYes.SelectedButton IsNot Nothing AndAlso hasOutstandingFinanceYes.SelectedButton.ValueAsBool = True %>
                                <div class="col-auto col-md-5">
                                    <small>If <strong>yes</strong>, how much?<span>*</span></small>
                                    <COG:AutoTransactOustandingFinanceAmountTextBox runat="server"
                                        MinValue="1"
                                        ValidatorType="Number"
                                        class="col-4 values m-0" />
                                </div>
                                <div class="px-3 py-2 x-small">
                                    </p>
                                    <p>
                                        <COG:AutoTransactContentItemLiteral runat="server"
                                            ContentItem="pxbvfinancetcs" />
                                    </p>
                                </div>
                                <%End If %>
                                <div class="px-3 py-2 x-small">
                                    <p>*
                                        <COG:AutoTransactContentItemLiteral runat="server"
                                            ContentItem="pxbvfinancett" />
                                    </p>
                                </div>
                            </div>
                            <COG:ServerSideValidationErrorsList runat="server"></COG:ServerSideValidationErrorsList>
                            <div class="row justify-content-center">
                                <COG:AutoTransactValuationNextButton ID="step1Submit"
                                    runat="server"
                                    Text="Find vehicle"
                                    class="btn btn-primary small col-md-6 col-8 text-center mb-2"
                                    Step="VehicleDetails" />
                            </div>
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <asp:AsyncPostBackTrigger ControlID="hasOutstandingFinanceYes"
                            EventName="CheckedChanged" />
                        <asp:AsyncPostBackTrigger ControlID="hasOutstandingFinanceNo"
                            EventName="CheckedChanged" />
                    </Triggers>
                </asp:UpdatePanel>
                <%-- Vehicle Details --%>
                <%-- Multiple Vehicle Versions --%>
                <asp:Panel ID="multipleVehicleOptions"
                    runat="server"
                    class="px-4 text-center">
                    <COG:AutoTransactValuationMultipleVehicleOptionsRadioButtonList runat="server" />
                    <COG:AutoTransactValuationNextButton ID="multipleVehicleOptionsSubmit"
                        runat="server"
                        Text="This is my vehicle"
                        class="btn btn-primary small col-md-6 col-8 text-center mb-2"
                        Step="MultipleVehicleOptions" />
                </asp:Panel>
                <%-- Multiple Vehicle Versions --%>
                <%-- Questions --%>
                <asp:Panel ID="questions"
                    runat="server"
                    class="px-4 pb-3 mb-3">
                    <div class="row">
                        <COG:AutoTransactValuationQuestionRepeater runat="server"
                            Template="~/COGTemplates/AutoTransactValuations/Questions.ascx"
                            EmptyTemplate="~/COGTemplates/AutoTransactValuations/QuestionsEmpty.ascx"
                            RenderMultiAs="RadioButton"
                            RenderBoolAs="RadioButton" />
                    </div>
                    <div class="row text-center justify-content-center">
                        <COG:AutoTransactValuationNextButton ID="questionsSubmit"
                            runat="server"
                            Text="Get your valuation"
                            Step="Questions"
                            class="btn btn-primary small col-md-8 col-12 mb-2" />
                        <p class="mb-2 col-12">or</p>
                        <COG:AutoTransactValuationBackButton runat="server"
                            Text="Go Back"
                            Step="Questions"
                            class="btn small col-md-4 col-12 mb-2" />
                    </div>
                </asp:Panel>
                <%-- Questions --%>
                <%-- Valuation Success Panel --%>
                <asp:Panel ID="success"
                    runat="server"
                    class="px-4 mb-0">
                    <%If autotransactOrderControl.Order.Valuation.ValuationLog.ValuationGiven Then %>
                    <div class="row ">
                        <div class="text-center col-12 mt-2">
                            <h4 class="mb-0">Your valuation is:</h4>
                            <p class="text-center"><span class="display-4"><strong><%=partExAmount.Text %>*</strong></span><br>
                                <a href="<%=ValuationCertificateURL.Text %>"><span class="highlight"><small><i class="icon icon-check-circle"></i> Download valuation
                                            certificate</span></small>
                            </p></a>
                        </div>
                        <div class="col-12">
                            <%If HasOutstandingFinance.Text = "True" %>
                            <p class="valuation_details">Your vehicle:<strong><%=VehicleValuation.Text %></strong></p>
                            <p class="valuation_details"> Outstanding finance:<strong><%=OutstandingFinanceAmount.Text %></strong></p>
                            <%End If %>
                        </div>
                    </div>
                    <%End If %>
                    <div class="px-2">
                        <COG:AutoTransactSuccessMessengingRepeater runat="server">
                            <ItemTemplate>
                                <asp:Literal runat="server"
                                    id="message"></asp:Literal>
                                <div runat="server"
                                    id="tooltipContainer">
                                    <asp:Literal runat="server"
                                        id="tooltip"></asp:Literal>
                                </div>
                            </ItemTemplate>
                        </COG:AutoTransactSuccessMessengingRepeater>
                    </div>
                    <%If autotransactOrderControl.Order.Valuation.ValuationLog.ValuationGiven AndAlso autotransactOrderControl.Order.Valuation.CannotBeUsedAsPartExReason Is Nothing Then %>
                    <div class="py-2 x-small text-center">
                        <COG:AutoTransactContentItemLiteral runat="server"
                            ContentItem="pxsvtcsnip" />
                    </div>
                    <%End If %>
                    <%-- Buttons --%>
                    <div class="row my-4 pb-4 text-center justify-content-center">
                        <%If autotransactOrderControl.Order.Valuation.ValuationLog.ValuationGiven AndAlso autotransactOrderControl.Order.Valuation.CanBeUsedAsPartEx Then %>
                        <div class="col-sm-8 col-12 mb-2">
                            <COG:AutoTransactValuationNextButton runat="server"
                                Text="Add as Part EX"
                                ContentItem="pxsvaddpxsa"
                                Step="Success"
                                class="btn btn-primary  small col-12" />
                        </div>
                        <p class="mb-2 col-12">or</p>
                        <%End If %>
                        <%If Not autotransactOrderControl.Order.Valuation.ValuationLog.ValuationGiven OrElse Not autotransactOrderControl.Order.Valuation.CanBeUsedAsPartEx Then %>
                        <div class="col-sm-8 col-12 mb-2">
                            <COG:AutoTransactValuationResetButton runat="server"
                                Text="Start Again"
                                ContentItem="pxvevaloth"
                                GoToVehicleDetails="true"
                                class="btn btn-primary small col-12" />
                        </div>
                        <%End If %>
                        <div class="col-sm-8 mb-2">
                            <COG:AutoTransactValuationResetButton runat="server"
                                Text="Start again"
                                ContentItem="pxsvcontwosa"
                                class="btn small col-12" />
                        </div>
                    </div>
                    <%-- Buttons --%>
                </asp:Panel>
                <%-- Valuation Success Panel --%>
                <%-- Part Ex Finance Purchase Without negative --%>
                <asp:Panel ID="partEx"
                    runat="server">
                    <div class="px-4">
                        <%If autotransactOrderControl.Order.PurchaseType = Bluesky.AutoTransact.Data.Models.PurchaseTypes.Finance Then %>
                        <%-- Finance Deposit explaination --%>
                        <%If Not autotransactOrderControl.OrderHelper.HasNegativeEquity Then%>
                        <div class="row">
                            <div class="col-6 mt-2 text-center">
                                <h4 class="mb-0">Your PX contribution is:</h4>
                                <p><span class="display-4"><strong><%=partExAmount.Text %>*</strong></span><br>
                                    <a href="<%=ValuationCertificateURL.Text %>"><span class="highlight"><small><i class="icon icon-arrow-alt-circle-down"></i> Download valuation
                                                certificate</span></small>
                                </p></a>
                            </div>
                            <div class="col-6 mt-2 text-center">
                                <p class="mb-0">Part exchange added</p>
                                <span class="display-4 mb-0"><i class="icon icon-check-circle highlight"></i></span><br>
                                <COG:AutoTransactValuationResetButton ID="resetButton2"
                                    runat="server"
                                    Text="Remove this part exchange"
                                    GoToVehicleDetails="false"
                                    class="reset_button highlight" />
                            </div>
                            <div class="col-12">
                                <%If Not autotransactOrderControl.OrderHelper.HasNegativeEquity Then%>
                                <p class="valuation_details">Your Cash Deposit:
                                    <strong><%=FinancePartExCashDeposit.Text %></strong>
                                </p>
                                <p class="valuation_details">Your Part Exchange:<strong><%=partExAmount.Text %></strong></p>
                                <p class="valuation_details">Cashback Payable To You:
                                    <strong><%=FinancePartExCashback.Text %></strong>
                                </p>
                                <%End If %>
                                <%If autotransactOrderControl.OrderHelper.ShowCashback AndAlso autotransactOrderControl.Order.Valuation.CashbackAmount.HasValue Then %>
                                <p class="valuation_details">Towards your new
                                    car:<strong><%= TowardsYourNewCarValue.Text %></strong></p>
                                <p class="valuation_details">Cashback payable to you:
                                    <strong><%=FinancePartExCashback.Text %></strong>
                                </p>
                                <%End If %>
                                <%If autotransactOrderControl.OrderHelper.RemainingBalanceBelowPurchaseTypeMinimum Then %>
                                <p class="valuation_details">Deposit to hold
                                    vehicle:<strong><%=PurchaseTypeMinimumValue.Text %></strong></p>
                                <%End If %>
                            </div>
                        </div>
                        <div class="row">
                            <div class="x-small mt-2 px-3 text-center">
                                <p>You can amend your finance preferences above if you wish to edit how much you're putting towards your deposit.</p>
                                <%If autotransactOrderControl.Order.Valuation.ValuationLog.ValuationGiven AndAlso autotransactOrderControl.Order.Valuation.CannotBeUsedAsPartExReason Is Nothing Then %>
                                <COG:AutoTransactContentItemLiteral runat="server"
                                    ContentItem="pxsvtcsnip" />
                                <%End If %>
                            </div>
                        </div>
                    </div>
                    <%-- Part Ex Finance Purchase without negative --%>
                    <%Else %>
                    <%-- Part Ex Finance Purchase with negative --%>
                    <div class="row">
                        <div class="col-6 mt-2 text-center">
                            <h4 class="mb-0">Your valuation is:</h4>
                            <p><span class="display-4"><strong><%=partExAmount.Text %>*</strong></span><br>
                                <a href="<%=ValuationCertificateURL.Text %>"><span class="highlight"><small><i class="icon icon-arrow-alt-circle-down"></i> Download valuation
                                            certificate</span></small>
                            </p></a>
                        </div>
                        <div class="col-6 mt-2 text-center">
                            <p class="mb-0">Part exchange added</p>
                            <span class="display-4 mb-0"><i class="icon icon-check-circle highlight"></i></span><br>
                            <COG:AutoTransactValuationResetButton ID="resetButton6"
                                runat="server"
                                Text="Remove this part exchange"
                                GoToVehicleDetails="false"
                                class="reset_button highlight" />
                        </div>
                        <div class="x-small mt-2 px-2 text-center">
                            <p>You can amend your
                                finance preferences above if you wish to edit how much you're putting towards your deposit.</p>
                            <%If autotransactOrderControl.Order.Valuation.ValuationLog.ValuationGiven AndAlso autotransactOrderControl.Order.Valuation.CannotBeUsedAsPartExReason Is Nothing Then %>
                            <COG:AutoTransactContentItemLiteral runat="server"
                                ContentItem="pxsvtcsnip" />
                            <%End If %>
                        </div>
                    </div>
                    </div>
                    <%-- Part Ex Finance Purchase with negative --%>
                    <%End If %>
                    <%Else %>
                    <%-- Reserve & Full Purchase explanation --%>
                    <div class="row text-center">
                        <div class="col-6 mt-2">
                            <h4 class="mb-0">Your valuation is:</h4>
                            <p class="text-center"><span class="display-4"><strong><%=partExAmount.Text %>*</strong></span><br>
                                <a href="<%=ValuationCertificateURL.Text %>"><span class="highlight"><small><i class="icon icon-arrow-alt-circle-down"></i> Download valuation
                                            certificate</span></small>
                            </p></a>
                        </div>
                        <div class="col-6 mt-2">
                            <p class="mb-0">Part exchange added</p>
                            <span class="display-4 mb-0"><i class="icon icon-check-circle highlight"></i></span><br>
                            <COG:AutoTransactValuationResetButton ID="resetButton3"
                                runat="server"
                                Text="Remove this part exchange"
                                GoToVehicleDetails="false"
                                class="reset_button highlight text-center" />
                        </div>
                    </div>
                    <div class="col-12">
                        <p class="valuation_details">Vehicle Price:<strong><%=VehiclePrice.Text %></strong></p>
                        <p class="valuation_details"> Part Exchange:<strong><%=partExAmount.Text %></strong></p>
                        <%If autotransactOrderControl.OrderHelper.ShowCashback AndAlso autotransactOrderControl.Order.Valuation.CashbackAmount.HasValue Then %>
                        <p class="valuation_details">Towards your new
                            car:<strong><%= TowardsYourNewCarValue.Text %></strong></p>
                        <p class="valuation_details">Cashback Payable To You:
                            <strong> <%=CashbackAmount.Text %></strong>
                        </p>
                        <%End If %>
                        <p class="valuation_details">Remaining Balance:<strong><%=PartExRemainingBalance.Text %></strong>
                            <%If autotransactOrderControl.OrderHelper.RemainingBalanceBelowPurchaseTypeMinimum Then %>
                        <p class="valuation_details">Deposit to hold
                            vehicle:<strong><%=PurchaseTypeMinimumValue.Text %></strong></p>
                        <%End If %>
                    </div>
                    <div class="x-small mt-3 text-center">
                        <%If autotransactOrderControl.Order.Valuation.ValuationLog.ValuationGiven AndAlso autotransactOrderControl.Order.Valuation.CannotBeUsedAsPartExReason Is Nothing Then %>
                        <COG:AutoTransactContentItemLiteral runat="server"
                            ContentItem="pxsvtcsnip" />
                        <%End If %>
                    </div>
                    <%End If %>
                    <%-- Terms --%>
                    </div>
                </asp:Panel>
                <%-- ErrorPanel --%>
                <asp:Panel ID="error"
                    runat="server"
                    Visible="false"
                    class="p-4 text-center border-top">
                    <asp:Label runat="server" />
                    <COG:AutoTransactValuationResetButton ID="resetErrorButton"
                        runat="server"
                        Text="Start Again"
                        GoToVehicleDetails="false"
                        class="btn btn-primary small col-md-6 col-8" />
                </asp:Panel>
                <%-- ErrorPanel --%>
            </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>
    <%-- AutoTrasnsact Valuations --%>
    <asp:UpdatePanel ID="nextStepbuttons"
        runat="server"
        UpdateMode="Always">
        <ContentTemplate>
            <%-- Next Step Button --%>
            <div class="px-3 px-lg-4 my-4 border-top">
                <%If ATCanFinance.Text = "True" Or ATCanReserve.Text = "True" Then %>
                <div class="row mt-4">
                    <div class="col-12 col-lg-6 hero-side__ctas">
                        <% If purchaseType.SelectedPurchaseType = Bluesky.AutoTransact.Data.Models.PurchaseTypes.Finance %>
                        <% If ATCanReserve.Text = "True" %>
                        <COG:AutoTransactCTAButton runat="server"
                            Intent="Reservation"
                            CssClass="btn btn-primary green mb-2 col-12">
                            Reserve This Vehicle for £99
                        </COG:AutoTransactCTAButton>
                        <%End If %>
                        <%End If %>
                    </div>
                    <%If purchaseType.SelectedPurchaseType = Bluesky.AutoTransact.Data.Models.PurchaseTypes.FullPurchase %>
                    <div class="col-12 col-lg-6">
                        <%else %>
                        <div class="col-12 col-lg-6">
                            <%End If %>
                            <%  If Request.RawUrl.Contains("/mg/") then %>
                            <a href="/mg/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                                class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                                Ask A Question</a>
                            <% Else If Request.RawUrl.Contains("/lotus/") then %>
                            <a href="/lotus/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                                class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                                Ask A Question</a>
                            <% Else If Request.RawUrl.Contains("/audi/") then %>
                            <a href="/audi/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                                class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                                Ask A Question</a>
                            <% else If Request.RawUrl.Contains("/seat/") then %>
                            <a href="/seat/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                                class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                                Ask A Question</a>
                            <% else If Request.RawUrl.Contains("/skoda/") then %>
                            <a href="/skoda/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                                class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                                Ask A Question</a>
                            <% else If Request.RawUrl.Contains("/vauxhall/") then %>
                            <a href="/vauxhall/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                                class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                                Ask A Question</a>
                            <% else If Request.RawUrl.Contains("/volvo/") then %>
                            <a href="/volvo/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                                class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                                Ask A Question</a>
                            <% else If Request.RawUrl.Contains("/volkswagen/") then %>
                            <a href="/volkswagen/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                                class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                                Ask A Question</a>
                            <% else %>
                            <a href="/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                                class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                                Ask A Question</a>
                            <%End If %>
                        </div>
                    </div>
                    <% End If %>
                    <%If ATCanFinance.Text = "True" Or ATCanReserve.Text = "True" Then %>
                    <div class="row">
                        <div class="col-12 col-lg-6 hero-side__ctas">
                            <%If purchaseType.SelectedPurchaseType = Bluesky.AutoTransact.Data.Models.PurchaseTypes.Finance %>
                            <% If ATCanFullPurchase.Text = "True" Then %>
                            <COG:AutoTransactCTAButton runat="server"
                                Intent="FullPurchase"
                                CssClass="btn btn-primary col-12 mb-2 green">
                                Buy Online
                            </COG:AutoTransactCTAButton>
                            <%End If %>
                            <%End If %>
                        </div>
                    </div>
                </div>
                <% End If %>
                <%  If ATCanReserve.Text = "False" Then %>
                <div class="row">
                    <div class="col-12 col-lg-6 hero-side__ctas mt-4">
                        <a href="//services.codeweavers.net/navigator/redirectToApplication/motor-credit-check?apiKey=GUy2fR2hjjp5rdnCZl&quoteReference=<%=litQuoteRef.Text %>"
                            class="cw-no-view-count btn btn-primary col-12 mb-2 green"
                            target="_blank"><span class="cw-text-content">Free Credit Check</span></a>
                    </div>
                    <div class="col-12 col-lg-6 hero-side__ctas mt-4">
                        <%  If Request.RawUrl.Contains("/mg/") then %>
                        <a href="/mg/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                            class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                            Ask A Question</a>
                        <% Else If Request.RawUrl.Contains("/lotus/") then %>
                        <a href="/lotus/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                            class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                            Ask A Question</a>
                        <% Else If Request.RawUrl.Contains("/audi/") then %>
                        <a href="/audi/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                            class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                            Ask A Question</a>
                        <% else If Request.RawUrl.Contains("/seat/") then %>
                        <a href="/seat/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                            class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                            Ask A Question</a>
                        <% else If Request.RawUrl.Contains("/skoda/") then %>
                        <a href="/skoda/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                            class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                            Ask A Question</a>
                        <% else If Request.RawUrl.Contains("/vauxhall/") then %>
                        <a href="/vauxhall/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                            class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                            Ask A Question</a>
                        <% else If Request.RawUrl.Contains("/volvo/") then %>
                        <a href="/volvo/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                            class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                            Ask A Question</a>
                        <% else If Request.RawUrl.Contains("/volkswagen/") then %>
                        <a href="/volkswagen/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                            class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                            Ask A Question</a>
                        <% else %>
                        <a href="/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&MainYear=<%=RegYear.Text%>&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>&MainPrice=<%=Price.Text%>&MainMileage=<%=Mileage.Text%>&MainDoors=<%=Doors.Text%>&MainTransmission=<%=Transmission.Text%>&MainDoors=<%=Doors.Text%>&MainEngineSize=<%=EngineSize.Text%>&MainFuelType=<%=FuelType.Text%>&Image_Link=&FinanceDeposit=<%=litDeposit.Text %>&FinancePayment=<%=litRegularPayment.Text %>&FinanceMileage=<%=litAnnualMileage.Text %>&FinanceType=<%=litType.Text %>&FinanceTerm=<%=litTerm.Text %>&ValuationCertificateId=<%=ValuationCertificateId.Text %>"
                            class="btn btn-primary mb-2 col-12 gtm-track--btn_email">
                            Ask A Question</a>
                        <%End If %>
                    </div>
                </div>
                <% End If %>
            </div>
            <%-- Next Step Button --%>
        </ContentTemplate>
    </asp:UpdatePanel>
    <%-- Next Step Buttons Reserved & Sold --%>
    <% If  IsSold.Text = "True" Then%>
    <div class="col-12 text-center py-3 my-3 border-top border-bottom">
        <p class="display-5 mb-2">This <%=Manufacturer.Text%> <%=Model.Text%> has been sold</p>
        <% 
							If Repeater_Carousel.GetCount = 0 Then
							Similar.Visible = False
							End If
							%>
        <asp:Panel runat="server"
            ID="Similar">
            <a id="similar"
                href="#YouMightLike"
                class="btn btn-primary col-12 mb-2">
                View other similar cars </a>
        </asp:Panel>
    </div>
    <% Else %>
    <%End If %>
    <%  If IsReserved.Text = "true" Then%>
    <div class="col-12 text-center py-3 my-3 border-top border-bottom">
        <p class="display-5 mb-2">This <%=Manufacturer.Text%> <%=Model.Text%> has been reserved</p>
    </div>
    <% Else %>
    <%End If %>
    <%-- Next Step Buttons Reserved & Sold --%>
</section>