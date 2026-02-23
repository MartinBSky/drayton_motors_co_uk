<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsadvencedSearchRegistrationFinder As CogCmsPanelItem = CmsPanelService.GetPanel("advencedSearchRegistrationFinder")
  ReadOnly _cogCmsadvancedSearchNeedHelp As CogCmsPanelItem = CmsPanelService.GetPanel("advancedSearchNeedHelp")
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Advanced Search")
</script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js"><!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title><%=_cogCmsPageFolder.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsPageFolder.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsPageFolder.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsPageFolder.SeoInformation.CanonicalLink + """ />") %>
        <% End If  %>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
		window.dataLayer.push({
			'pageType': 'Advanced Search'
		});

		window.bsk = {pageType: 'Advanced Search'}
	</script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <div class="section pb-0">
                <div class="container">
                    <div class="row">
                        <div class="col-12">
                            <h1>Used Car Search</h1>
                            <p>We have <strong>
                                    <COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResultsList"
                                        runat="server" />
                                </strong> vehicles in stock. Use the form below to find your perfect car from our extensive stock of approved vehicles. If you can't find what you're looking for, why not <a href="/contact-us/">contact us</a> - we're sure we'll be able to help.</p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="section">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-lg-7">
                            <fieldset class="advanced-search p-4">
                                <legend>Search Criteria</legend>
                                <div class="mb-3">
                                    <label class="form-label"
                                        for="FilterLocationField_DD">Select Dealer Location</label>
                                    <COG:COGDynamicSearchField_v1 id="FilterLocationField"
                                        runat="server"
                                        topvalue="All Locations"
                                        datatype="DealerDropdown"
                                        RunJavaScriptFunctionOnPostback="searchFilterPostback()"
                                        CssClass="form-select" />
                                </div>
                                <div class="mb-3">
                                    <label class="form-label"
                                        for="FilterMakeField_DD">Select Vehicle Manufacturer</label>
                                    <COG:COGDynamicSearchField_v1 id="FilterMakeField"
                                        runat="server"
                                        dbfield="Manufacturer"
                                        topvalue="All Makes"
                                        parentfield1="FilterLocationField"
                                        DisplayUpperCase="False"
                                        ShowAllWhenParentIsZero="true"
                                        ShowRecordCount="True"
                                        RunJavaScriptFunctionOnPostback="searchFilterPostback()"
                                        CssClass="form-select" />
                                </div>
                                <div class="mb-3">
                                    <label class="form-label"
                                        for="FilterModelField_DD">Select Vehicle Model</label>
                                    <COG:COGDynamicSearchField_v1 id="FilterModelField"
                                        runat="server"
                                        dbfield="Model"
                                        topvalue="All Models"
                                        parentfield1="FilterLocationField"
                                        parentfield2="FilterMakeField"
                                        DisplayUpperCase="False"
                                        ShowRecordCount="True"
                                        ShowAllWhenParentIsZero="true"
                                        RunJavaScriptFunctionOnPostback="searchFilterPostback()"
                                        CssClass="form-select" />
                                </div>
                                <div class="mb-3">
                                    <label class="form-label"
                                        for="FilterVersionField_DD">Select Vehicle Version</label>
                                    <COG:COGDynamicSearchField_v1 id="FilterVersionField"
                                        runat="server"
                                        dbfield="Version"
                                        topvalue="All Versions"
                                        parentfield1="FilterLocationField"
                                        parentfield2="FilterMakeField"
                                        parentfield3="FilterModelField"
                                        DisplayUpperCase="False"
                                        ShowRecordCount="True"
                                        ShowAllWhenParentIsZero="true"
                                        RunJavaScriptFunctionOnPostback="searchFilterPostback()"
                                        CssClass="form-select" />
                                </div>
                                <div class="mb-3">
                                    <label class="form-label"
                                        for="FilterBodystyleField_DD">Select Vehicle Body Type</label>
                                    <COG:COGDynamicSearchField_v1 id="FilterBodystyleField"
                                        runat="server"
                                        dbfield="BodyType"
                                        topvalue="All Bodystyles"
                                        DataType="ListBox"
                                        CSSClass="generate-proxy-list visually-hidden"
                                        parentfield1="FilterLocationField"
                                        parentfield2="FilterMakeField"
                                        parentfield3="FilterModelField"
                                        parentfield4="FilterVersionField"
                                        ShowAllWhenParentIsZero="true"
                                        DisplayUpperCase="False"
                                        ShowRecordCount="True"
                                        RunJavaScriptFunctionOnPostback="searchFilterPostback()" />
                                </div>
                                <div class="mb-3">
                                    <label class="form-label"
                                        for="FilterFuelField_DD">Select Vehicle Fuel Type</label>
                                    <COG:COGDynamicSearchField_v1 id="FilterFuelField"
                                        runat="server"
                                        dbfield="FuelType"
                                        topvalue="All Fuel Types"
                                        DataType="ListBox"
                                        CSSClass="generate-proxy-list visually-hidden"
                                        parentfield1="FilterLocationField"
                                        parentfield2="FilterMakeField"
                                        parentfield3="FilterModelField"
                                        parentfield4="FilterVersionField"
                                        parentfield5="FilterBodystyleField"
                                        DisplayUpperCase="False"
                                        ShowRecordCount="True"
                                        ShowAllWhenParentIsZero="true"
                                        RunJavaScriptFunctionOnPostback="searchFilterPostback()" />
                                </div>
                                <div class="mb-3">
                                    <label class="form-label"
                                        for="FilterTransmissionField_DD">Select Vehicle Transmission Type</label>
                                    <COG:COGDynamicSearchField_v1 id="FilterTransmissionField"
                                        runat="server"
                                        dbfield="Transmission"
                                        topvalue="All Transmissions"
                                        DataType="ListBox"
                                        CSSClass="generate-proxy-list visually-hidden"
                                        parentfield1="FilterLocationField"
                                        parentfield2="FilterMakeField"
                                        parentfield3="FilterModelField"
                                        parentfield4="FilterVersionField"
                                        parentfield5="FilterBodystyleField"
                                        parentfield6="FilterFuelField"
                                        DisplayUpperCase="False"
                                        ShowRecordCount="True"
                                        ShowAllWhenParentIsZero="true"
                                        RunJavaScriptFunctionOnPostback="searchFilterPostback()" />
                                </div>
                                <div class="row">
                                    <div class="col-12 col-lg-6 mb-3">
                                        <label for="FilterMinMileageField_DD">Select Mileage From</label>
                                        <COG:COGDynamicSearchField_v1 id="FilterMinMileageField"
                                            runat="server"
                                            datatype="MileageFromDropDown"
                                            TopValue="0"
                                            ShowAllWhenParentIsZero="true"
                                            parentfield1="FilterLocationField"
                                            parentfield2="FilterMakeField"
                                            parentfield3="FilterModelField"
                                            parentfield4="FilterVersionField"
                                            parentfield5="FilterBodystyleField"
                                            parentfield6="FilterFuelField"
                                            parentfield7="FilterTransmissionField"
                                            RunJavaScriptFunctionOnPostback="searchFilterPostback()"
                                            CssClass="form-select" />
                                    </div>
                                    <div class="col-12 col-lg-6 mb-3">
                                        <label for="FilterMaxMileageField_DD">Select Mileage To</label>
                                        <COG:COGDynamicSearchField_v1 id="FilterMaxMileageField"
                                            runat="server"
                                            datatype="MileageToDropDown"
                                            BottomValue="Any"
                                            ShowAllWhenParentIsZero="true"
                                            parentfield1="FilterLocationField"
                                            parentfield2="FilterMakeField"
                                            parentfield3="FilterModelField"
                                            parentfield4="FilterVersionField"
                                            parentfield5="FilterBodystyleField"
                                            parentfield6="FilterFuelField"
                                            parentfield7="FilterTransmissionField"
                                            parentfield8="FilterMinMileageField"
                                            RunJavaScriptFunctionOnPostback="searchFilterPostback()"
                                            CssClass="form-select" />
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label"
                                        for="FilterAgeField_DD">Select Age</label>
                                    <COG:COGDynamicSearchField_v1 id="FilterAgeField"
                                        runat="server"
                                        dbfield="VehicleAge"
                                        BottomValue="Any Age"
                                        ShowAllWhenParentIsZero="true"
                                        parentfield1="FilterLocationField"
                                        parentfield2="FilterMakeField"
                                        parentfield3="FilterModelField"
                                        parentfield4="FilterVersionField"
                                        parentfield5="FilterBodystyleField"
                                        parentfield6="FilterFuelField"
                                        parentfield7="FilterTransmissionField"
                                        parentfield8="FilterMinMileageField"
                                        parentfield9="FilterMaxMileageField"
                                        RunJavaScriptFunctionOnPostback="searchFilterPostback()"
                                        CssClass="form-select" />
                                </div>
                                <div class="colour-group mb-3">
                                    <label class="form-label"
                                        for="FilterColourGroupField_DD">Colour</label>
                                    <COG:COGDynamicSearchField_v1 id="FilterColourGroupField"
                                        runat="server"
                                        dbfield="ColourGroup"
                                        topvalue="All Colours"
                                        DataType="ListBox"
                                        DisplayUpperCase="False"
                                        ShowRecordCount="True"
                                        ShowAllWhenParentIsZero="true"
                                        CSSClass="generate-proxy-list visually-hidden"
                                        parentfield1="FilterLocationField"
                                        parentfield2="FilterMakeField"
                                        parentfield3="FilterModelField"
                                        parentfield4="FilterVersionField"
                                        parentfield5="FilterBodystyleField"
                                        parentfield6="FilterFuelField"
                                        parentfield7="FilterTransmissionField"
                                        parentfield8="FilterMinMileageField"
                                        parentfield9="FilterMaxMileageField"
                                        parentfield10="FilterAgeField"
                                        RunJavaScriptFunctionOnPostback="searchFilterPostback()" />
                                </div>
                                <div class="mb-3">
                                    <label class="form-label"
                                        for="FilterOrderByField_DD">Sort Vehicles By</label>
                                    <COG:COGDynamicSearchField_v1 id="FilterOrderByField"
                                        runat="server"
                                        datatype="OrderByDropDown"
                                        TopValue="Eco Filter"
                                        OrderByDescriptions="CO2 Emissions,Economy,Tax"
                                        OrderByValues="CO2,MPGDESC,TAXCOST"
                                        CssClass="form-select" />
                                </div>
                                <ul class="nav nav-tabs mb-3"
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
                                            <div class="col-12 col-lg-6 mb-3 visually-hidden">
                                                <label for="FilterMinPrice_DD">Min Price</label>
                                                <COG:COGDynamicSearchField_v1 id="FilterMinPrice"
                                                    runat="server"
                                                    datatype="PriceFromDropDown"
                                                    topvalue="Min Price"
                                                    parentfield1="FilterLocationField"
                                                    parentfield2="FilterMakeField"
                                                    parentfield3="FilterModelField"
                                                    parentfield4="FilterVersionField"
                                                    parentfield5="FilterBodystyleField"
                                                    parentfield6="FilterFuelField"
                                                    parentfield7="FilterTransmissionField"
                                                    parentfield8="FilterMinMileageField"
                                                    parentfield9="FilterMaxMileageField"
                                                    parentfield10="FilterAgeField"
                                                    parentfield11="FilterColourGroupField"
                                                    ShowAllWhenParentIsZero="true"
                                                    RunJavaScriptFunctionOnPostback="searchFilterPostback()"
                                                    CssClass="form-control" />
                                            </div>
                                            <div class="col-12 col-lg-6 mb-3 visually-hidden">
                                                <label for="FilterMaxPrice_DD">Max Price</label>
                                                <COG:COGDynamicSearchField_v1 id="FilterMaxPrice"
                                                    runat="server"
                                                    datatype="PriceToDropDown"
                                                    topvalue="Max Price"
                                                    parentfield1="FilterLocationField"
                                                    parentfield2="FilterMakeField"
                                                    parentfield3="FilterModelField"
                                                    parentfield4="FilterVersionField"
                                                    parentfield5="FilterBodystyleField"
                                                    parentfield6="FilterFuelField"
                                                    parentfield7="FilterTransmissionField"
                                                    parentfield8="FilterMinMileageField"
                                                    parentfield9="FilterMaxMileageField"
                                                    parentfield10="FilterAgeField"
                                                    parentfield11="FilterColourGroupField"
                                                    parentfield12="FilterMinPrice"
                                                    ShowAllWhenParentIsZero="true"
                                                    RunJavaScriptFunctionOnPostback="searchFilterPostback()"
                                                    CssClass="form-control" />
                                            </div>
                                            <div class="col-12">
                                                <label class="price-value slider-value mb-3"></label>
                                                <div class="search-slider mb-3"
                                                    id="price-slider"></div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="tab-pane"
                                        id="monthly-price"
                                        role="tabpanel"
                                        aria-labelledby="monthly-price-tab">
                                        <div class="row">
                                            <div class="col-12 col-lg-6 mb-3 visually-hidden">
                                                <label for="FilterMinPayment_DD">Min Monthly Payment</label>
                                                <COG:COGDynamicSearchField_v1 id="FilterMinPayment"
                                                    runat="server"
                                                    parentfield1="FilterLocationField"
                                                    parentfield2="FilterMakeField"
                                                    parentfield3="FilterModelField"
                                                    parentfield4="FilterVersionField"
                                                    parentfield5="FilterBodystyleField"
                                                    parentfield6="FilterFuelField"
                                                    parentfield7="FilterTransmissionField"
                                                    parentfield8="FilterMinMileageField"
                                                    parentfield9="FilterMaxMileageField"
                                                    parentfield10="FilterAgeField"
                                                    parentfield11="FilterColourGroupField"
                                                    parentfield12="FilterMinPrice"
                                                    parentfield13="FilterMaxPrice"
                                                    datatype="FinancePriceFromDropDown"
                                                    topvalue="Min Payment"
                                                    ShowAllWhenParentIsZero="true"
                                                    RunJavaScriptFunctionOnPostback="searchFilterPostback()"
                                                    CssClass="form-control" />
                                            </div>
                                            <div class="col-12 col-lg-6 mb-3 visually-hidden">
                                                <label for="FilterMaxPayment_DD">Max Monthly Payment</label>
                                                <COG:COGDynamicSearchField_v1 id="FilterMaxPayment"
                                                    runat="server"
                                                    parentfield1="FilterLocationField"
                                                    parentfield2="FilterMakeField"
                                                    parentfield3="FilterModelField"
                                                    parentfield4="FilterVersionField"
                                                    parentfield5="FilterBodystyleField"
                                                    parentfield6="FilterFuelField"
                                                    parentfield7="FilterTransmissionField"
                                                    parentfield8="FilterMinMileageField"
                                                    parentfield9="FilterMaxMileageField"
                                                    parentfield10="FilterAgeField"
                                                    parentfield11="FilterColourGroupField"
                                                    parentfield12="FilterMinPrice"
                                                    parentfield13="FilterMaxPrice"
                                                    parentfield14="FilterMinPayment"
                                                    datatype="FinancePriceToDropDown"
                                                    topvalue="Max Payment"
                                                    ShowAllWhenParentIsZero="true"
                                                    RunJavaScriptFunctionOnPostback="searchFilterPostback()"
                                                    CssClass="form-control" />
                                            </div>
                                            <div class="col-12">
                                                <label class="payment-value slider-value mb-3"></label>
                                                <div class="search-slider mx-4 mb-3"
                                                    id="payment-slider"></div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <COG:COGDynamicSearchButton_v1 id="FilterSearchButton"
                                        runat="server"
                                        targetpage="/used-cars/"
                                        ButtonText="Search Used Cars"
                                        CssClass="btn btn-primary" />
                                </div>
                            </fieldset>
                        </div>
                        <div class="col-12 col-lg-5">
                            <fieldset class="reg-finder"
                                id="reg-finder">
                                <legend>Registration Finder</legend>
                                <% modifyAndRenderGrid(_cogCmsadvencedSearchRegistrationFinder.Grid) %>
                                <div class="mb-3">
                                    <label class="form-label"
                                        for="regfinder">Registration Number</label>
                                    <input type="text"
                                        id="regfinder"
                                        class="regplate-bg COGAutoCompleteTextBox form-control"
                                        onKeyPress="return stopEnterKey(event);"></input>
                                </div>
                                <button class="btn btn-primary"
                                    onClick="regfinderredirect(); return false;">Search by Registration</button>
                                <% If Request("error") = "true" Then%>
                                <p class="bg-danger"><strong>This registration number could not be found, please try again.</strong></p>
                                <% End If %>
                            </fieldset>
                            <section class="latest-stock-aside">
                                <h2>Latest Stock</h2>
                                <div class="carousel_aside">
                                    <cog:cogdynamicrepeater_v1 id="Repeater_Carousel"
                                        runat="server"
                                        datatype="UsedCarData"
                                        carsperpage="3"
                                        template="/COGTemplates/Vehicles/FeaturedCars.ascx"
                                        orderby="DATEADDED"
                                        orderbydirection="DESC"
                                        ShowOnlyCarsWithImages="True" />
                                </div>
                            </section>
                            <div class="card">
                                <div class="card-body">
                                    <h2>Need help?</h2>
                                    <% modifyAndRenderGrid(_cogCmsadvancedSearchNeedHelp.Grid) %>
                                    <a href="/contact-us/?Enquiry_Type=Used%20Car%20Enquiry"
                                        class="btn btn-secondary">Talk to us</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
    <script defer="defer"
        src="/js/search-counter.js"></script>
    <script>
	function stopEnterKey(evt) {
	  var evt = (evt) ? evt : ((event) ? event : null);
	  var node = (evt.target) ? evt.target : ((evt.srcElement) ? evt.srcElement : null);
	  if ((evt.keyCode == 13) && (node.type == "text")) {
		regfinderredirect();
		return false;
	  }
	}
	function regfinderredirect() {
	  var url
	  url = "/used-car-details.aspx?RegNumber=" + document.getElementById("regfinder").value.replace(" ", "")
	  //alert(url)
	  window.location.href = url;
	}
  </script>
</body>

</html>