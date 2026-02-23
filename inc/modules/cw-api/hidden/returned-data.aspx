<%-- CW API RETURNED DATA : START --%>
<div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header justify-content: end;">
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div>
                    <p class="text-center">
                        Your <%=Manufacturer.Text %> <%= Model.Text%> for
                        <strong>&pound;<%= litRegularPayment.Text %></strong> a month at
                        <strong><%= litApr.Text %>%</strong> APR <br />
                        <strong>&pound;<%= litResidual.Text %></strong> optional final payment
                    </p>

                    <%-- CW API Data As Table : START --%>
                    <COG:CodeweaversDisplayBlock
                    runat="server"
                    TableCSSClass="cw-api-table table text-start"
                    TRCSSClass="cw-api-table__row"
                    TDCSSClass="cw-api-table__td" />
                    <%-- CW API Data As Table : END --%>

                    <% If TermsAndConditions.text <> "" Then %>
                    <div class="" id="codeweaversTermsAndConditions">
                        <h5 class="text-center mb-2">Terms &amp; Conditions</h5>
                        <p class="text-center"><%=TermsAndConditions.text%></p>
                    </div>
                    <% End If %>
                </div>
            </div>
        </div>
    </div>
</div>
<div id="CWFinanceValuesAsJsonPanel">
    <script id="financeData" type="application/json">
        {
            "litApiError": < %= ToJson(litApiError.text) % > ,
            "litQuoteRef": < %= ToJson(litQuoteRef.text) % > ,
            "litJourneyLauncher": < %= ToJson(litJourneyLauncher.text) % > ,
            "litRegularPayment": < %= ToJson(litRegularPayment.text) % > ,
            "litApr": < %= ToJson(litApr.text) % > ,
            "litResidual": < %= ToJson(litResidual.text) % > ,
            "litAdvancedRentals": < %= ToJson(litAdvancedRentals.text) % > ,
            "litAnnualMileage": < %= ToJson(litAnnualMileage.text) % > ,
            "litBalance": < %= ToJson(litBalance.text) % > ,
            "litChargesForCredit": < %= ToJson(litChargesForCredit.text) % > ,
            "litContractMileage": < %= ToJson(litContractMileage.text) % > ,
            "litExcessMileageRate": < %= ToJson(litExcessMileageRate.text) % > ,
            "litHasExpired": < %= ToJson(litHasExpired.text) % > ,
            "litQuotedAt": < %= ToJson(litQuotedAt.text) % > ,
            "litRateOfInterest": < %= ToJson(litRateOfInterest.text) % > ,
            "litTerm": < %= ToJson(litTerm.text) % > ,
            "litTotalAmountPayable": < %= ToJson(litTotalAmountPayable.text) % > ,
            "litTotalDeposit": < %= ToJson(litTotalDeposit.text) % > ,
            "litTotalPrice": < %= ToJson(litTotalPrice.text) % > ,
            "litValidTo": < %= ToJson(litValidTo.text) % > ,
            "litDeposit": < %= ToJson(litDeposit.text) % > ,
            "litFees": < %= ToJson(litFees.text) % > ,
            "litExternalIdentifier": < %= ToJson(litExternalIdentifier.text) % > ,
            "litIsResidualBased": < %= ToJson(litIsResidualBased.text) % > ,
            "litKey": < %= ToJson(litKey.text) % > ,
            "litLender": < %= ToJson(litLender.text) % > ,
            "litLenderLogo": < %= ToJson(litLenderLogo.text) % > ,
            "litName": < %= ToJson(litName.text) % > ,
            "litTermName": < %= ToJson(litTermName.text) % > ,
            "litType": < %= ToJson(litType.text) % > ,
            "litNotifications": < %= ToJson(litNotifications.text) % > ,
            "litDepositCash": < %= ToJson(litDepositCash.text) % > ,
            "litTaxPayable": < %= ToJson(litTaxPayable.text) % > ,
            "litManufacturerContribution": < %= ToJson(litManufacturerContribution.text) % > ,
            "litRetailerContribution": < %= ToJson(litRetailerContribution.text) % > ,
            "litLenderContribution": < %= ToJson(litLenderContribution.text) % >
        }
    </script>
</div>
<%-- CW API RETURNED DATA : END --%>