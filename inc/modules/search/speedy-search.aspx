<script runat="server">
  ReadOnly _cogCmsusedCarResultsusedCarSearch As CogCmsPanelItem = CmsPanelService.GetPanel("usedCarResultsusedCarSearch")
</script>

<!-- START: # speedy-search tabs nav -->
<ul class="nav nav-tabs" id="speedy-search-tab" role="tablist">
  <li class="nav-item">
    <a class="nav-link active" id="used-car-search-tab" data-toggle="tab" href="#used-car-search" role="tab" aria-controls="used-car-search" aria-selected="true">Used Car Search</a>
  </li>
  <li class="nav-item">
    <a class="nav-link" id="used-car-shortlist-tab" data-toggle="tab" href="#used-car-shortlist" role="tab" aria-controls="used-car-shortlist" aria-selected="false">Shortlist</a>
  </li>
</ul> <!-- END: # speedy-search tabs nav -->

<!-- START: # used-car-search tab-content -->
<div class="tab-content" id="speedy-search-tabContent">

  <!-- START: ## used-car-search tabs pane -->
  <div class="tab-pane active used-car-search" id="used-car-search" role="tabpanel" aria-labelledby="used-car-search">

    <h2>We have <span class="count"><COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResultsSearch" runat="server" /></span> used cars currently in stock.</h2>

    <!-- START: ### search fields -->
    <fieldset class="used-car-search__fields">
      <legend class="used-car-search__legend">
        <%=_cogCmsusedCarResultsusedCarSearch.Grid %>
      </legend>
      <div class="used-car-search__field">
        <label for="LocationField_DD">Location</label>
        <COG:COGDynamicSearchField_v1 id="LocationField" runat="server" topvalue="All Locations" datatype="DealerDropdown" RunJavaScriptFunctionOnPostback="updateCount()" CssClass="used-car-search__input"/>
      </div>
      <div class="used-car-search__field">
        <label for="MakeField_DD">Make</label>
        <COG:COGDynamicSearchField_v1 id="MakeField" runat="server" dbfield="Manufacturer" topvalue="All Makes" parentfield1="LocationField" DisplayUpperCase="False" ShowAllWhenParentIsZero="true" ShowRecordCount="True" RunJavaScriptFunctionOnPostback="updateCount()" CssClass="used-car-search__input" /> 
      </div>
      <div class="used-car-search__field">
        <label for="ModelField_DD">Model</label>
        <COG:COGDynamicSearchField_v1 id="ModelField" runat="server" dbfield="Model" topvalue="All Models" parentfield1="LocationField" parentfield2="MakeField" ShowAllWhenParentIsZero="true" DisplayUpperCase="False" ShowRecordCount="True" RunJavaScriptFunctionOnPostback="updateCount()" CssClass="used-car-search__input" />
      </div>

      <!-- START: #### payment tabs nav -->
      <ul class="nav nav-pills price-payment-tab" id="price-payment-tab" role="tablist">
        <li class="nav-item">
          <a class="nav-link active gtm-track--tab_cash" id="cash-price-tab" data-toggle="tab" href="#cash-price" role="tab" aria-controls="cash-price" aria-selected="true">Cash Price</a>
        </li>
        <li class="nav-item">
          <a class="nav-link gtm-track--tab_monthly" id="monthly-price-tab" data-toggle="tab" href="#monthly-price" role="tab" aria-controls="monthly-price" aria-selected="false">Monthly Payment</a>
        </li>
      </ul> <!-- END: #### payment tabs nav -->
      
      <div class="tab-content" id="price-payment-tabContent">

        <!-- START: ##### cash fields -->
        <div class="tab-pane active" id="cash-price" role="tabpanel" aria-labelledby="cash-price-tab">
          <div class="used-car-search__fields">
            <div class="used-car-search__field">
              <label for="MinPrice_DD">Min Price</label>
              <COG:COGDynamicSearchField_v1 id="MinPrice" runat="server" datatype="PriceFromDropDown" topvalue="Min Price" parentfield1="LocationField" parentfield2="MakeField" parentfield3="ModelField" ShowAllWhenParentIsZero="true" RunJavaScriptFunctionOnPostback="updateCount()" CssClass="used-car-search__input" />
            </div>
            <div class="used-car-search__field">
              <label for="MaxPrice_DD">Max Price</label>
              <COG:COGDynamicSearchField_v1 id="MaxPrice" runat="server" datatype="PriceToDropDown" topvalue="Max Price" parentfield1="LocationField" parentfield2="MakeField" parentfield3="ModelField" parentfield4="MinPrice" ShowAllWhenParentIsZero="true" RunJavaScriptFunctionOnPostback="updateCount()" CssClass="used-car-search__input" />
            </div>
          </div>
        </div> <!-- END: ##### cash fields -->

        <!-- START: ##### monthly fields -->
        <div class="tab-pane" id="monthly-price" role="tabpanel" aria-labelledby="monthly-price-tab">
          <div class="used-car-search__fields">
            <div class="used-car-search__field">
              <label for="FinanceMinRegularPayment_DD">Min Monthly Payment</label>
              <COG:COGDynamicSearchField_v1 id="FinanceMinRegularPayment" runat="server" parentfield1="LocationField" parentfield2="MakeField" parentfield3="ModelField" datatype="FinancePriceFromDropDown" topvalue="Min Payment" ShowAllWhenParentIsZero="true" RunJavaScriptFunctionOnPostback="updateCount()" CssClass="used-car-search__input" />
            </div>
            <div class="used-car-search__field">
              <label for="FinanceMaxRegularPayment_DD">Max Monthly Payment</label>
              <COG:COGDynamicSearchField_v1 id="FinanceMaxRegularPayment" runat="server" parentfield1="LocationField" parentfield2="MakeField" parentfield3="ModelField" parentfield4="FinanceMinRegularPayment" datatype="FinancePriceToDropDown" topvalue="Max Payment" ShowAllWhenParentIsZero="true" RunJavaScriptFunctionOnPostback="updateCount()" CssClass="used-car-search__input" />
            </div>
          </div>
        </div> <!-- END: ##### monthly fields -->


      </div>

      <div>
        <cog:COGDynamicSearchButton_v1 id="SearchButton" runat="server" targetpage="/used-car-results.aspx" buttontext="Search" CssClass="btn btn--primary gtm-track--submit_search" />
      </div>
    </fieldset> <!-- END: ### search fields -->

  </div> <!-- END: ## used-car-search tabs pane -->

  <!-- START: ## used-car-shortlist tabs pane -->
  <div class="tab-pane" id="used-car-shortlist" role="tabpanel" aria-labelledby="used-car-shortlist">

    <COG:COGDynamicRepeater_V1 runat="server" ID="Shortlist" CarsPerPage="5" Template="/COGTemplates/Vehicles/ShortList.ascx" EmptyTemplate="/COGTemplates/Vehicles/ShortListEmpty.ascx" ShowGarage="true" ShowGarageInOrderAdded="true" />
                    
    <div style="display: none;">
      <COG:COGGarageButton_V1 ID="AddToGarageHidden" runat="server"/>
    </div> 

  </div> <!-- END: ## used-car-shortlist tabs pane -->

</div> <!-- END: # used-car-search tab-content -->