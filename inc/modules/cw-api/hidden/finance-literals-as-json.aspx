<%-- CW API RETURNED DATA AS JSON : START --%>
<asp:UpdatePanel ID="CWPanel_Literals"
    runat="server"
    UpdateMode="Conditional">
    <ContentTemplate>
        <div id="CWFinanceValuesAsJsonPanel">
            <script id="financeData"
                type="application/json">
        {
            "litApiError": <%= ToJson(litApiError.text) %>,
            "litQuoteRef": <%= ToJson(litQuoteRef.text) %>,
            "litJourneyLauncher": <%= ToJson(litJourneyLauncher.text) %>,
            "litRegularPayment": <%= ToJson(litRegularPayment.text) %>,
            "litApr": <%= ToJson(litApr.text) %>,
            "litResidual": <%= ToJson(litResidual.text) %>,
            "litAdvancedRentals": <%= ToJson(litAdvancedRentals.text) %>,
            "litAnnualMileage": <%= ToJson(litAnnualMileage.text) %>,
            "litBalance": <%= ToJson(litBalance.text) %>,
            "litChargesForCredit": <%= ToJson(litChargesForCredit.text) %>,
            "litContractMileage": <%= ToJson(litContractMileage.text) %>,
            "litExcessMileageRate": <%= ToJson(litExcessMileageRate.text) %>,
            "litHasExpired": <%= ToJson(litHasExpired.text) %>,
            "litQuotedAt": <%= ToJson(litQuotedAt.text) %>,
            "litRateOfInterest": <%= ToJson(litRateOfInterest.text) %>,
            "litTerm": <%= ToJson(litTerm.text) %>,
            "litTotalAmountPayable": <%= ToJson(litTotalAmountPayable.text) %>,
            "litTotalDeposit": <%= ToJson(litTotalDeposit.text) %>,
            "litTotalPrice": <%= ToJson(litTotalPrice.text) %>,
            "litValidTo": <%= ToJson(litValidTo.text) %>,
            "litDeposit": <%= ToJson(litDeposit.text) %>,
            "litFees": <%= ToJson(litFees.text) %>,
            "litExternalIdentifier": <%= ToJson(litExternalIdentifier.text) %>,
            "litIsResidualBased": <%= ToJson(litIsResidualBased.text) %>,
            "litKey": <%= ToJson(litKey.text) %>,
            "litLender": <%= ToJson(litLender.text) %>,
            "litLenderLogo": <%= ToJson(litLenderLogo.text) %>,
            "litName": <%= ToJson(litName.text) %>,
            "litTermName": <%= ToJson(litTermName.text) %>,
            "litType": <%= ToJson(litType.text) %>,
            "litNotifications": <%= ToJson(litNotifications.text) %>,
            "litDepositCash": <%= ToJson(litDepositCash.text) %>,
            "litTaxPayable": <%= ToJson(litTaxPayable.text) %>,
            "litManufacturerContribution": <%= ToJson(litManufacturerContribution.text) %>,
            "litRetailerContribution": <%= ToJson(litRetailerContribution.text) %>,
            "litLenderContribution": <%= ToJson(litLenderContribution.text) %>
        }
      </script>
        </div>
    </ContentTemplate>
</asp:UpdatePanel>
<%-- CW API RETURNED DATA AS JSON : END --%>