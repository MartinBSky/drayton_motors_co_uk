<COG:CodeWeaversData runat="server"
    MonthlyPaymentPanel="MonthlyPaymentPanel"
    DepositPanel="DepositPanel"
    OnlyShowMileageForPCP="true"
    MileagePanel="mileagePanel"
    HPDetailsPanel="hpPanel"
    PCPDetailsPanel="pcpPanel"
    CSDetailsPanel="csPanel"
    UpdateMode="Automatic"
    UseCWDisplayBlocks="true" />
<% If (litApiError.Text.ToLower() = "true") Then %>
No quote available
<% Else %>
<div class="finance-calculator mt-lg-0">
    <asp:UpdatePanel ID="CWPanel"
        runat="server"
        UpdateMode="Conditional">
        <ContentTemplate>
            <COG:CodeWeaversLiteral runat="server"
                DataField="APIError"
                ID="litApiError"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="QuoteReference"
                ID="litQuoteRef"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="JourneyLauncherURL"
                ID="litJourneyLauncher"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="Notifications"
                ID="litNotifications"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="RegularPayment"
                ID="litRegularPayment"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="Apr"
                ID="litApr"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="Residual"
                ID="litResidual"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="AdvancedRentals"
                ID="litAdvancedRentals"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="AnnualMileage"
                ID="litAnnualMileage"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="Balance"
                ID="litBalance"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="ChargesForCredit"
                ID="litChargesForCredit"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="ContractMileage"
                ID="litContractMileage"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="ExcessMileageRate"
                ID="litExcessMileageRate"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="HasExpired"
                ID="litHasExpired"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="QuotedAt"
                ID="litQuotedAt"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="RateOfInterest"
                ID="litRateOfInterest"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="Term"
                ID="litTerm"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="TotalAmountPayable"
                ID="litTotalAmountPayable"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="TotalDeposit"
                ID="litTotalDeposit"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="TotalPrice"
                ID="litTotalPrice"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="ValidTo"
                ID="litValidTo"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="Deposit"
                ID="litDeposit"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="Fees"
                ID="litFees"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="ExternalIdentifier"
                ID="litExternalIdentifier"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="IsResidualBased"
                ID="litIsResidualBased"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="Key"
                ID="litKey"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="Lender"
                ID="litLender"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="LenderLogo"
                ID="litLenderLogo"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="Name"
                ID="litName"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="TermName"
                ID="litTermName"
                visible="false" />
            <COG:CodeWeaversLiteral runat="server"
                DataField="Type"
                ID="litType"
                visible="false" />
            <section class="py-7 finance"
                id="ucdFinance">
                <div class="container">
                    <h2>Finance</h2>
                    <div class="col-12 my-5 py-4 justify-content-center d-flex bg__grey mb-0">
                        <COG:AutoTransactPurchaseTypeRadioButtonList ID="purchaseType"
                            runat="server"
                            FinanceTypeOrder="CS,PCP,HP"
                            DefaultFinanceType="pcp"
                            RepeatDirection="Horizontal"
                            AutoPostBack="true"
                            HPDisplayName="HP"
                            PCPDisplayName="pcp"
                            CSDisplayName="CS"
                            ShowFullPurchase="false"
                            ShowReserve="false"
                            ReserveDisplayName="Reserve"
                            ShowFinance="true"
                            PurchaseTypeOrder="Finance" />
                    </div>
                    <div class="px-4 border">
                        <div class="row align-items-center p-4 p-lg-8">
                            <div class="col-xl-5 px-2 px-lg-5 order-2">
                                <h2>What to do next?</h2>
                                <p>If you are interested in buying this car on finance, we would be happy to talk you through the process or you can follow the process online.</p>
                                <COG:AutoTransactCTAButton runat="server"
                                    Intent="Finance"
                                    CssClass="btn btn-primary gtm-track--btn_continue-quote col-lg-auto col-12 mb-2">
                                    Apply for finance
                                </COG:AutoTransactCTAButton>
                                <a class="btn btn-secondary col-lg-auto col-12 mb-2"
                                    href="<%=Session(" brandURL")%>/contact-us/?Make=
                        <%=Manufacturer.Text.Replace(" ","")%>&amp;Model=<%=Model.Text.Replace(" ","")%>&amp;Reg=<%=RegNumber.Text.Replace(" ","")%>&amp;Dealership=<%=DealerID.Text%>&amp;Enquiry_Type=Used<% if IsVan.Text="True" Then %> Van <% else %> Car <% End If%>Enquiry"
                                    class="gtm-track--btn_used">Enquire today</a>
                            </div>
                            <div class="col-xl-7 order-1 border-end">
                                <asp:UpdatePanel ID="UpdatePanel2"
                                    runat="server"
                                    UpdateMode="Always">
                                    <ContentTemplate>
                                        <h2 class="text-center">&pound;<%=litRegularPayment.Text %> per month</h2>
                                        <p class="text-center"><small>*Subject to terms & conditions <a class="w-100 gtm-track--btn_table"
                                                    data-fancybox
                                                    data-src="#quote"
                                                    href="javascript:;">Finance breakdown</small></a> </p>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                                <div class="col-12 tab-content p-2 p-lg-8">
                                    <%-- Deposit Slider --%>
                                    <asp:Panel id="DepositPanel"
                                        runat="server">
                                        <div class="form-group clearfix row">
                                            <div class="col-6 p-0 px-lg-4"><strong>Deposit</strong></div>
                                            <div class="col-6 text-end px-lg-4">
                                                <div class="values"> <span class="slider-value">£<span class="deposit-value"></span></span>
                                                </div>
                                            </div>
                                            <COG:CodeWeaversTextBox runat="server"
                                                ID="txtDeposit"
                                                ControlType="Deposit"
                                                CssClass="d-none"
                                                Increment="50"
                                                AutoPostBack="true"
                                                DepositIsFreeText="true" />
                                            <div class="col-12 mb-4 p-0 px-lg-4 mb-4">
                                                <COG:CodeWeaversDropdown runat="server"
                                                    ID="deposit"
                                                    ControlType="Deposit"
                                                    Increment="50"
                                                    CssClass="form-control d-none"
                                                    DepositIsFreeText="true"
                                                    AutoPostBack="true" />
                                                <div id="deposit-slider"></div>
                                            </div>
                                        </div>
                                    </asp:Panel>
                                    <%-- Deposit Slider --%>
                                    <%-- Mileage Slider --%>
                                    <asp:Panel id="mileagePanel"
                                        runat="server">
                                        <div class="form-group clearfix row">
                                            <div class="col-6 p-0 px-lg-4"><strong>Mileage</strong></div>
                                            <div class="col-6 text-end p-0 px-lg-4">
                                                <div class="values"><span class="slider-value"><span class="mileage-value"></span> Miles</span>
                                                </div>
                                            </div>
                                            <div class="col-12 mb-4 p-0 px-lg-4 mb-4">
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
                                    <div class="form-group clearfix term row">
                                        <div class="col-6 p-0 px-lg-4"><strong>Term</strong></div>
                                        <div class="col-6 text-end p-0 px-lg-4">
                                            <div class="values"> <span class="slider-value"><span class="term-value"></span> months</span>
                                            </div>
                                        </div>
                                        <div class="col-12 mb-4 p-0 px-lg-4 mb-4">
                                            <COG:CodeWeaversDropDown runat="server"
                                                ID="term"
                                                ControlType="Term"
                                                Increment="1"
                                                CssClass="d-none"
                                                AutoPostBack="true" />
                                            <div id="term-slider"></div>
                                        </div>
                                    </div>
                                    <%-- Terms Slider --%>
                                </div>
                                <div class="row mt-5">
                                    <div class="col-auto">
                                    </div>
                                    <div class="col-auto">
                                        <%If ATCanReserve.Text = "True" %>
                                        <COG:AutoTransactCTAButton runat="server"
                                            Intent="Reservation"
                                            CssClass="btn btn-primary">
                                            Reserve for <%=ATReservationFee.Text %>
                                        </COG:AutoTransactCTAButton>
                                        <%End If %>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
            <%-- Finance Table Popup --%>
            <div style="display: none;"
                id="quote">
                <p>Your <%=Manufacturer.Text %> <%= Model.Text%> for <strong>&pound;<%= litRegularPayment.Text %></strong> a month at <strong><%= litApr.Text %>%</strong> APR <br />
                    <strong>&pound;<%= litResidual.Text %></strong> optional final payment
                </p>
                <COG:CodeweaversDisplayBlock runat="server"
                    TableCSSClass="table"
                    TRCSSClass="test2"
                    TDCSSClass="test3" />
                <p>subject to status & availability. t&cs apply. 18+.</p>
            </div>
            <%-- Finance Table Popup --%>
        </ContentTemplate>
    </asp:UpdatePanel>
    <%-- END --%>
    <% End If %>
</div>