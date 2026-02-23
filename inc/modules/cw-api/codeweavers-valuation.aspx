<COG:AutoTransactValuationData runat="server"
    JourneyType="VDP"
    ValuationsMainPanel="valuationsPanel"
    StartFromVehicleDetailsStep="false"
    ValuationVehicleInfoPanel="valuationVehicleInfoPanel"
    StartValuationPanel="startValuations"
    VehicleDetailsPanel="vehicleDetails"
    MultipleVehicleOptionsPanel="multipleVehicleOptions"
    QuestionsPanel="questions"
    SuccessPanel="success"
    PartExPanel="partEx"
    PartExAdditionalPanels="partExSuccessAdditional"
    ErrorPanel="error" />
<%-- AutoTransact Loading --%>
<asp:UpdateProgress id="updateProgress"
    runat="server"
    class="loader-bg">
    <ProgressTemplate>
        <div class="loader"></div>
    </ProgressTemplate>
</asp:UpdateProgress>
<%-- AutoTransact Loading --%>
<%-- AutoTransact Valuations --%>
<asp:UpdatePanel runat="server"
    UpdateMode="Conditional">
    <ContentTemplate>
        <asp:Panel runat="server"
            ID="valuationsPanel"
            class="autotransact_body">
            <%-- AutoTransact Start Process Button --%>
            <asp:Panel ID="startValuations"
                runat="server"
                class="text-center valuation-start">
                <COG:AutoTransactValuationNextButton ID="startValuationButton"
                    runat="server"
                    Text="I'd like to part exchange my vehicle"
                    Step="StartValuation"
                    CssClass="valuation-checkbox btn btn-link my-4" />
            </asp:Panel>
            <%-- AutoTransact Start Process Button --%>
            <%-- Vehicle Info --%>
            <asp:Panel runat="server"
                ID="valuationVehicleInfoPanel"
                class="pt-3 border-top mb-3">
                <COG:AutoTransactValuationResetButton ID="resetButton5"
                    runat="server"
                    Text="Close X"
                    GoToVehicleDetails="false"
                    class="col-12 btn btn-link text-end" />
                <div class="text-center">
                    <p class="mb-3">Your current car is:<br>
                        <strong><%=VehicleMake.Text %> <%=VehicleModel.Text %> <%=VehicleDescription.Text %>
                            <%=VehicleReg.Text %></strong>
                    </p>
                    <COG:AutoTransactValuationResetButton ID="resetButton"
                        runat="server"
                        Text="Not your vehicle?"
                        GoToVehicleDetails="false"
                        class="btn btn-primary" />
                </div>
            </asp:Panel>
            <%-- Vehicle Info --%>
            <%-- Vehicle Details --%>
            <asp:UpdatePanel ID="vehicleDetails"
                runat="server"
                class="container p-0"
                UpdateMode="Conditional">
                <ContentTemplate>
                    <div class="form">
                        <div class="row py-3 px-3">
                            <COG:AutoTransactValuationResetButton ID="resetButton4"
                                runat="server"
                                Text="Close X"
                                GoToVehicleDetails="false"
                                class="col-12 btn btn-link text-end" />
                            <div class="col-12">
                                <h4 class="text-center mb-3">Add the registration of your current car</h4>
                            </div>
                            <div class="col-12 mb-4">
                                <COG:AutoTransactValuationTextBox runat="server"
                                    DataField="VehicleReg"
                                    Placeholder="Enter Reg"
                                    Required="true"
                                    class="col-12 form-control text-center reg-plate" />
                            </div>
                            <div class="col-12 mb-4">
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
                            <div class="col-12 mb-3 text-center"
                                id="outstanding-finance">
                                <small class="d-block mb-3">Any outstanding finance?<span>*</span></small>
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
                            <div class="col-12 mb-4 text-center">
                                <small class="mb-3 d-block">If <strong>yes</strong>, how much?<span>*</span></small>
                                <COG:AutoTransactOustandingFinanceAmountTextBox runat="server"
                                    MinValue="1"
                                    Placeholder="Enter Outstanding Amount"
                                    ValidatorType="Number"
                                    class="col-4 form-control m-0 text-center" />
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
                                class="btn btn-primary col-md-6 col-8 text-center mb-2"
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
                class="px-4 text-center d-flex justify-content-center align-items-center flex-column">
                <COG:AutoTransactValuationMultipleVehicleOptionsRadioButtonList runat="server"
                    class="mb-4" />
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
                class="p-4 mb-3">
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
                        class="btn btn-secondary small col-md-4 col-12 mb-2" />
                </div>
            </asp:Panel>
            <%-- Questions --%>
            <%-- Valuation Success Panel --%>
            <asp:Panel ID="success"
                runat="server"
                class="px-4 py-3 mb-0">
                <%If autotransactOrderControl.Order.Valuation.ValuationLog.ValuationGiven Then %>
                <div class="row ">
                    <div class="text-center col-12 mt-2">
                        <h4 class="mb-0">Your valuation is:</h4>
                        <p class="text-center"><span class="display-4"><strong><%=partExAmount.Text %>*</strong></span><br>
                            <a href="<%=ValuationCertificateURL.Text %>"><span class="highlight"><small><i class="icon icon-check-circle"></i> Download valuation certificate</span></small></a>
                        </p>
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
                            class="btn btn-secondary small col-12" />
                    </div>
                </div>
                <%-- Buttons --%>
            </asp:Panel>
            <%-- Valuation Success Panel --%>
            <asp:Panel ID="partEx"
                runat="server">
                <div class="px-4">
                    <%If autotransactOrderControl.Order.PurchaseType = Bluesky.AutoTransact.Data.Models.PurchaseTypes.Finance Then %>
                    <%If Not autotransactOrderControl.OrderHelper.HasNegativeEquity Then%>
                    <%-- Part Ex Finance Purchase Without negative --%>
                    <div class="row d-flex justify-content-center">
                        <div class="col-12 col-md-6 mt-2 mb-xxl-5 text-center">
                            <h4 class="mb-0">Your PX contribution is:</h4>
                            <p><span class="display-4"><strong><%=partExAmount.Text %>*</strong></span><br>
                                <a href="<%=ValuationCertificateURL.Text %>"><span class="highlight"><small><i class="icon icon-arrow-alt-circle-down"></i> Download valuation certificate</span></small></a>
                            </p>
                        </div>
                        <div class="col-12 col-md-6 mt-2 mb-5 text-center">
                            <p class="mb-0">Part exchange added</p>
                            <span class="display-4 mb-0"><i class="icon icon-check-circle highlight"></i></span><br>
                            <COG:AutoTransactValuationResetButton ID="resetButton2"
                                runat="server"
                                Text="Remove this part exchange"
                                GoToVehicleDetails="false"
                                class="btn btn-primary" />
                        </div>
                        <div class="col-12 col-md-8 col-xl-4 mb-3">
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
                    <%-- Part Ex Finance Purchase without negative --%>
                    <%Else %>
                    <%-- Part Ex Finance Purchase with negative --%>
                    <div class="row">
                        <div class="col-6 mt-2 mb-5 text-center">
                            <h4 class="mb-0">Your valuation is:</h4>
                            <p><span class="display-4"><strong><%=partExAmount.Text %>*</strong></span><br>
                                <a href="<%=ValuationCertificateURL.Text %>"><span class="highlight"><small><i class="icon icon-arrow-alt-circle-down"></i> Download valuation certificate</span></small></a>
                            </p>
                        </div>
                        <div class="col-6 mt-2 mb-5 text-center">
                            <p class="mb-0">Part exchange added</p>
                            <span class="display-4 mb-0"><i class="icon icon-check-circle highlight"></i></span><br>
                            <COG:AutoTransactValuationResetButton ID="resetButton6"
                                runat="server"
                                Text="Remove this part exchange"
                                GoToVehicleDetails="false"
                                class="btn btn-primary" />
                        </div>
                        <div class="x-small mt-2 px-2 text-center">
                            <p>You can amend your finance preferences above if you wish to edit how much you're putting towards your deposit.</p>
                            <%If autotransactOrderControl.Order.Valuation.ValuationLog.ValuationGiven AndAlso autotransactOrderControl.Order.Valuation.CannotBeUsedAsPartExReason Is Nothing Then %>
                            <COG:AutoTransactContentItemLiteral runat="server"
                                ContentItem="pxsvtcsnip" />
                            <%End If %>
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
                                <a href="<%=ValuationCertificateURL.Text %>"><span class="highlight"><small><i class="icon icon-arrow-alt-circle-down"></i> Download valuation certificate</span></small></a>
                            </p>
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
                        <p class="valuation_details">Towards your new car:<strong><%= TowardsYourNewCarValue.Text %></strong></p>
                        <p class="valuation_details">Cashback Payable To You:
                            <strong> <%=CashbackAmount.Text %></strong>
                        </p>
                        <%End If %>
                        <p class="valuation_details">Remaining Balance:<strong><%=PartExRemainingBalance.Text %></strong></p>
                        <%If autotransactOrderControl.OrderHelper.RemainingBalanceBelowPurchaseTypeMinimum Then %>
                        <p class="valuation_details">Deposit to hold vehicle:<strong><%=PurchaseTypeMinimumValue.Text %></strong></p>
                        <%End If %>
                    </div>
                    <div class="x-small mt-3 text-center">
                        <%If autotransactOrderControl.Order.Valuation.ValuationLog.ValuationGiven AndAlso autotransactOrderControl.Order.Valuation.CannotBeUsedAsPartExReason Is Nothing Then %>
                        <COG:AutoTransactContentItemLiteral runat="server"
                            ContentItem="pxsvtcsnip" />
                        <%End If %>
                    </div>
                    <%End If %>
                </div>
            </asp:Panel>
            <%-- ErrorPanel --%>
            <asp:Panel ID="error"
                runat="server"
                Visible="false"
                class="p-4 text-center">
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
<%-- AutoTransact Valuations --%>
<asp:UpdatePanel ID="nextStepbuttons"
    runat="server"
    UpdateMode="Always">
    <ContentTemplate>
        <%-- Next Step Button --%>
        <div class="px-3 px-lg-4 my-4">
            <div class="row no-gutters mt-4 justify-content-center">
                <div class="col-12 col-lg-6">
                    <a href="/contact-us/?Dealership=<%=DealerID.Text%>&Stock_ID=<%=Stock_ID.Text%>&amp;Enquiry_Type=Used Car Enquiry&Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Reg=<%=RegNumber.Text%>"
                        class="btn btn-primary col-12 gtm-track--btn_email">
                        Ask A Question</a>
                </div>
            </div>
        </div>
        <%-- Next Step Button --%>
    </ContentTemplate>
</asp:UpdatePanel>