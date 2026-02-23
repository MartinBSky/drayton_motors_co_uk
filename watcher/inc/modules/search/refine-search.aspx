---
{
searchRef : "refine-search",
modelRef : "ModelField",
makeRef : "MakeField",
locationRef : "LocationField",
minPriceRef : "MinPrice",
maxPriceRef : "MaxPrice",
}
---
<script runat="server">
  ReadOnly _cogCmsusedCarResultsRefineSearch As CogCmsPanelItem = CmsPanelService.GetPanel("usedCarResultsRefineSearch")
</script>
<div class="card mb-4"
    id="refine-search">
    <div class="card-header">
        <h4 class="card-title">Refine Search</h4>
    </div>
    <div class="card-body">
        <% modifyAndRenderGrid(_cogCmsusedCarResultsRefineSearch.Grid) %>
    </div>
    <div class="list-group list-group-flush">
        <div class="list-group-item">
            <div class="col-12 mb-3">
                <label for="LocationField"
                    class="form-label">Dealership</label>
                <COG:COGDynamicSearchField_v1 id="LocationField"
                    runat="server"
                    topvalue="All Locations"
                    datatype="DealerDropdown"
                    RunJavaScriptFunctionOnPostback="updateCount()"
                    CssClass="form-select" />
            </div>
            <div class="col-12 mb-3">
                <label for="MakeField_DD">Make</label>
                <COG:COGDynamicSearchField_v1 id="MakeField"
                    runat="server"
                    dbfield="Manufacturer"
                    topvalue="All Makes"
                    parentfield1="LocationField"
                    DisplayUpperCase="False"
                    ShowAllWhenParentIsZero="true"
                    ShowRecordCount="True"
                    RunJavaScriptFunctionOnPostback="updateCount()"
                    CssClass="form-select" />
            </div>
            <div class="col-12 mb-3">
                <label for="ModelField_DD">Model</label>
                <COG:COGDynamicSearchField_v1 id="ModelField"
                    runat="server"
                    dbfield="Model"
                    topvalue="All Models"
                    parentfield1="LocationField"
                    parentfield2="MakeField"
                    DisplayUpperCase="False"
                    ShowAllWhenParentIsZero="true"
                    ShowRecordCount="True"
                    RunJavaScriptFunctionOnPostback="updateCount()"
                    CssClass="form-select" />
            </div>
        </div>
        <div class="list-group-item">
            <ul class="nav nav-pills mb-1"
                role="tablist">
                <li class="nav-item"
                    role="presentation">
                    <button class="nav-link active"
                        id="pills-cash-tab"
                        data-bs-toggle="pill"
                        data-bs-target="#cash-price-tab"
                        role="tab"
                        aria-controls="cash-price-tab"
                        aria-selected="true"
                        onClick="event.preventDefault();">
                        Cash
                    </button>
                </li>
                <li class="nav-item"
                    role="presentation">
                    <button class="nav-link"
                        id="pills-finance-tab"
                        data-bs-toggle="pill"
                        data-bs-target="#monthly-price"
                        role="tab"
                        aria-controls="monthly-price"
                        aria-selected="false"
                        onClick="event.preventDefault();">
                        Finance
                    </button>
                </li>
            </ul>
            <div class="tab-content">
                <div class="tab-pane active"
                    id="cash-price-tab"
                    role="tablpanel"
                    aria-labelledby="pills-cash-tab">
                    <div class="col-12 mb-3">
                        <label class="form-label"
                            for="MinPrice_DD">Min Price</label>
                        <COG:COGDynamicSearchField_v1 id="MinPrice"
                            runat="server"
                            datatype="PriceFromDropDown"
                            topvalue="Min Price"
                            parentfield1="LocationField"
                            parentfield2="MakeField"
                            parentfield3="ModelField"
                            ShowAllWhenParentIsZero="true"
                            RunJavaScriptFunctionOnPostback="updateCount()"
                            CssClass="form-select" />
                    </div>
                    <div class="col-12 mb-3">
                        <label class="form-label"
                            for="MaxPrice_DD">Max Price</label>
                        <COG:COGDynamicSearchField_v1 id="MaxPrice"
                            runat="server"
                            datatype="PriceToDropDown"
                            topvalue="Max Price"
                            parentfield1="LocationField"
                            parentfield2="MakeField"
                            parentfield3="ModelField"
                            parentfield4="MinPrice"
                            ShowAllWhenParentIsZero="true"
                            RunJavaScriptFunctionOnPostback="updateCount()"
                            CssClass="form-select" />
                    </div>
                </div>
                <div class="tab-pane"
                    id="monthly-price"
                    role="tablpanel"
                    aria-labelledby="pills-finance-tab">
                    <div class="col-12 mb-3">
                        <label for="FinanceMinRegularPayment_DD"
                            class="form-label">Min Monthly Payment</label>
                        <COG:COGDynamicSearchField_v1 id="FinanceMinRegularPayment"
                            runat="server"
                            parentfield1="LocationField"
                            parentfield2="MakeField"
                            parentfield3="ModelField"
                            datatype="FinancePriceFromDropDown"
                            topvalue="Min Payment"
                            ShowAllWhenParentIsZero="true"
                            RunJavaScriptFunctionOnPostback="updateCount()"
                            CssClass="form-select" />
                    </div>
                    <div class="col-12 mb-3">
                        <label for="FinanceMaxRegularPayment_DD"
                            class="form-label">Max Monthly Payment</label>
                        <COG:COGDynamicSearchField_v1 id="FinanceMaxRegularPayment"
                            runat="server"
                            parentfield1="LocationField"
                            parentfield2="MakeField"
                            parentfield3="ModelField"
                            parentfield4="FinanceMinRegularPayment"
                            datatype="FinancePriceToDropDown"
                            topvalue="Max Payment"
                            ShowAllWhenParentIsZero="true"
                            RunJavaScriptFunctionOnPostback="updateCount()"
                            CssClass="form-select" />
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="card-body text-end">
        <cog:COGDynamicSearchButton_v1 id="SearchButton"
            runat="server"
            targetpage="/used-cars/"
            buttontext="Search"
            CssClass="btn btn-primary gtm-track--submit_search" />
    </div>
</div>