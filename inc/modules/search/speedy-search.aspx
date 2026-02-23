<script runat="server">
  ReadOnly _cogCmsusedCarResultsusedCarSearch As CogCmsPanelItem = CmsPanelService.GetPanel("usedCarResultsusedCarSearch")
</script>
<div class="card"
    id="speedy-search">
    <div class="card-header">
        <ul class="nav nav-pills card-header-pills"
            role="tablist">
            <li class="nav-item">
                <a class="nav-link active"
                    id="used-car-search-tab"
                    data-bs-toggle="tab"
                    href="#used-car-search"
                    role="tab"
                    aria-controls="used-car-search"
                    aria-selected="true">Used Car Search</a>
            </li>
            <li class="nav-item">
                <a class="nav-link"
                    id="used-car-shortlist-tab"
                    data-bs-toggle="tab"
                    href="#used-car-shortlist"
                    role="tab"
                    aria-controls="used-car-shortlist"
                    aria-selected="false">Shortlist</a>
            </li>
        </ul>
    </div>
    <div class="card-body">
        <div class="tab-content"
            id="speedy-search-tabContent">
            <div class="tab-pane active used-car-search"
                id="used-car-search"
                role="tabpanel"
                aria-labelledby="used-car-search">
                <h3>We have <span class="count">
                        <COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResultsSearch"
                            runat="server" />
                    </span> used cars currently in stock.</h3>
                <% modifyAndRenderGrid(_cogCmsusedCarResultsusedCarSearch.Grid) %>
                <fieldset class="mb-1">
                    <div class="row">
                        <div class="col-12 col-md-4">
                            <div class="mb-3">
                                <label for="LocationField_DD"
                                    class="form-label">Location</label>
                                <COG:COGDynamicSearchField_v1 id="LocationField"
                                    runat="server"
                                    topvalue="All Locations"
                                    datatype="DealerDropdown"
                                    RunJavaScriptFunctionOnPostback="updateCount()"
                                    CssClass="form-select" />
                            </div>
                        </div>
                        <div class="col-12 col-md-4">
                            <div class="mb-3">
                                <label for="MakeField_DD"
                                    class="form-label">Make</label>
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
                        </div>
                        <div class="col-12 col-md-4">
                            <div class="mb-3">
                                <label for="ModelField_DD"
                                    class="form-label">Model</label>
                                <COG:COGDynamicSearchField_v1 id="ModelField"
                                    runat="server"
                                    dbfield="Model"
                                    topvalue="All Models"
                                    parentfield1="LocationField"
                                    parentfield2="MakeField"
                                    ShowAllWhenParentIsZero="true"
                                    DisplayUpperCase="False"
                                    ShowRecordCount="True"
                                    RunJavaScriptFunctionOnPostback="updateCount()"
                                    CssClass="form-select" />
                            </div>
                        </div>
                    </div>
                </fieldset>
                <fieldset class="mb-1">
                    <ul class="nav nav-pills nav-fill bg-light mb-3"
                        id="price-payment-tab"
                        role="tablist">
                        <li class="nav-item">
                            <a class="nav-link active gtm-track--tab_cash"
                                id="cash-price-tab"
                                data-bs-toggle="tab"
                                href="#cash-price"
                                role="tab"
                                aria-controls="cash-price"
                                aria-selected="true">Cash Price</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link gtm-track--tab_monthly"
                                id="monthly-price-tab"
                                data-bs-toggle="tab"
                                href="#monthly-price"
                                role="tab"
                                aria-controls="monthly-price"
                                aria-selected="false">Monthly Payment</a>
                        </li>
                    </ul>
                    <div class="tab-content"
                        id="price-payment-tabContent">
                        <div class="tab-pane active"
                            id="cash-price"
                            role="tabpanel"
                            aria-labelledby="cash-price-tab">
                            <div class="row">
                                <div class="col-12 col-md-6">
                                    <div class="mb-3">
                                        <label for="MinPrice_DD"
                                            class="form-label">Min price</label>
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
                                </div>
                                <div class="col-12 col-md-6">
                                    <div class="mb-3">
                                        <label for="MaxPrice_DD"
                                            class="form-label">Max price</label>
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
                            </div>
                        </div>
                        <div class="tab-pane"
                            id="monthly-price"
                            role="tabpanel"
                            aria-labelledby="monthly-price-tab">
                            <div class="row">
                                <div class="col-12 col-md-6">
                                    <div class="mb-3">
                                        <label for="FinanceMinRegularPayment_DD"
                                            class="form-label">Min monthly payment</label>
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
                                </div>
                                <div class="col-12 col-md-6">
                                    <div class="mb-3">
                                        <label for="FinanceMaxRegularPayment_DD"
                                            class="form-label">Max monthly payment</label>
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
                </fieldset>
                <div class="d-grid">
                    <cog:COGDynamicSearchButton_v1 id="SearchButton"
                        runat="server"
                        targetpage="/used-cars/"
                        buttontext="Search"
                        CssClass="btn btn-primary  gtm-track--submit_search" />
                </div>
            </div>
            <div class="tab-pane"
                id="used-car-shortlist"
                role="tabpanel"
                aria-labelledby="used-car-shortlist">
                <bsk-shortlist-summary></bsk-shortlist-summary>
            </div>
        </div>
    </div>
</div>