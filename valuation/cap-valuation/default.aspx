<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Valuation")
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
        content="Bluesky Interactive" />
    <meta name="robots"
        content="index,follow,noodp,noydir" />
    <meta charset="utf-8" />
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
      'pageType': 'CAP Valuation - Form'
    });

    window.bsk = {pageType: 'CAP Valuation - Form'}
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <COG:ParasolPage ID="ParasolPage"
            runat="server"
            DynamicLoad="True"
            PageType="Custom" />
        <%
      Dim pageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgePageType

      If String.IsNullOrWhiteSpace(pageType) Then
          ParasolPage.CustomPageType = "CMS Page"
      Else
          If pageType.ToLower() = "custom" Then
              ParasolPage.CustomPageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgeCustomPageType
          Else
              ParasolPage.DynamicPageType = _cogCmsPageFolder.AutoEdgeFields.AutoEdgePageType
          End If
      End if

      ParasolPage.TrackEvent()
    %>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <asp:UpdatePanel ID="UpdatePanel1"
                runat="server">
                <ContentTemplate>
                    <asp:Panel ID="lookup"
                        runat="server">
                        <div class="scroll-snap first">
                            <div class="container-fluid p-3 pt-5">
                                <div class="d-flex align-items-center justify-content-center w-100 h-100">
                                    <div class="home-fold">
                                        <div class="home-fold__content container">
                                            <div class="row mb-5">
                                                <div class="col-12 text-center mb-5">
                                                    <h3>Enter Your Vehicle</h3>
                                                </div>
                                                <div class="col-12 col-md-6 form-group clearfix mb-3">
                                                    <COG:CarWebTextBox ID="regNumber"
                                                        runat="server"
                                                        DataField="VehicleRegNumber"
                                                        Placeholder="Your Registration"
                                                        Required="true"
                                                        CssClass="form-control" />
                                                </div>
                                                <div class="form-group clearfix col-12 col-md-6 mb-3">
                                                    <span onClick="_gaq.push(['_trackEvent', 'Valuation', 'Find My Vehicle Click']);">
                                                        <COG:CarWebRegLookup ID="regLookup"
                                                            runat="server"
                                                            SuccessPanel="success"
                                                            FailurePanel="failure"
                                                            NoValuationPanel="noValuation"
                                                            TimeoutPanel="timeout"
                                                            Timeout="1500"
                                                            Text="Find My Vehicle"
                                                            Mode="ForValuation"
                                                            OnClientClick="return isFormValid();"
                                                            CssClass="btn btn-primary w-100" />
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                    </asp:Panel>
                    <div class="bg_secondary pt-5">
                        <div class="container-fluid container_wide">
                            <div class="row">
                                <form class="form-horizontal">
                                    <asp:Panel ID="success"
                                        runat="server"
                                        cssClass="row m-0">
                                        <div class="scroll-snap first">
                                            <div class="container-fluid p-3">
                                                <div class="scroll-snap__row bg-light shadow-sm text-center  py-5">
                                                    <h2>Tell us about you and your vehicle</h2>
                                                    <div class="container-sm">
                                                        <div class="row mt-3">
                                                            <!-- Your Vehilce-->
                                                            <div class="col-12 col-md-6 mb-4">
                                                                <div class="your-vehicle">
                                                                    <h4 class="mb-5">Your Vehicle</h4>
                                                                    <div class="form-group clearfix">
                                                                        <div class="cap-image">
                                                                            <div class="mb-4 mt-4 bg-white border p-4">
                                                                                <h4 class="text-uppercase">
                                                                                    <COG:CarWebDataFieldLiteral runat="server"
                                                                                        DataField="VehicleMake"></COG:CarWebDataFieldLiteral>
                                                                                    <COG:CarWebDataFieldLiteral runat="server"
                                                                                        DataField="VehicleModel"></COG:CarWebDataFieldLiteral>
                                                                                </h4>
                                                                                <h6>
                                                                                    <COG:CarWebDataFieldLiteral runat="server"
                                                                                        DataField="VehicleVersion"></COG:CarWebDataFieldLiteral>
                                                                                </h6>
                                                                                <p>
                                                                                    <COG:CarWebDataFieldLiteral runat="server"
                                                                                        DataField="VehicleYear"></COG:CarWebDataFieldLiteral>
                                                                                    <COG:CarWebDataFieldLiteral runat="server"
                                                                                        DataField="VehicleBodyType"></COG:CarWebDataFieldLiteral>
                                                                                    <COG:CarWebDataFieldLiteral runat="server"
                                                                                        DataField="VehicleFuelType"></COG:CarWebDataFieldLiteral>
                                                                                </p>
                                                                                <br>
                                                                            </div>
                                                                        </div>
                                                                        <div class="row justify-content-center">
                                                                            <div class="col-12 col-md-6">
                                                                                <COG:ValuationTextBox ID="mileage"
                                                                                    runat="server"
                                                                                    DataField="VehicleMileage"
                                                                                    Placeholder="Enter Mileage"
                                                                                    Required="true"
                                                                                    MinValue="1"
                                                                                    CssClass="form-control mb-3" />
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <!-- Your Details-->
                                                            <div class="col-12 col-md-6 d-flex  text-center bg_primary mb-4">
                                                                <div class="your-details">
                                                                    <h4 class="mb-5">Your Details</h4>
                                                                    <div class="row">
                                                                        <div class="form-group clearfix col-12 col-sm-6 col-md-12 col-xl-6 mb-4">
                                                                            <COG:CustomerContactDropDown ID="title"
                                                                                runat="server"
                                                                                DataField="ContactTitle"
                                                                                DefaultOptionText="Title"
                                                                                DropDownValues="Mr,Mrs,Miss"
                                                                                Required="true"
                                                                                CssClass="form-control" />
                                                                        </div>
                                                                        <div class="form-group clearfix col-12 col-sm-6 col-md-12 col-xl-6 mb-4">
                                                                            <COG:CustomerContactTextBox ID="firstname"
                                                                                runat="server"
                                                                                DataField="ContactFirstName"
                                                                                Placeholder="First name"
                                                                                Required="true"
                                                                                CssClass="form-control" />
                                                                        </div>
                                                                        <div class="form-group clearfix col-12 col-sm-6 col-md-12 col-xl-6 mb-4">
                                                                            <COG:CustomerContactTextBox ID="lastname"
                                                                                runat="server"
                                                                                DataField="ContactLastName"
                                                                                Placeholder="Last name"
                                                                                Required="true"
                                                                                CssClass="form-control" />
                                                                        </div>
                                                                        <div class="form-group clearfix col-12 col-sm-6 col-md-12 col-xl-6 mb-4">
                                                                            <COG:CustomerContactTextBox ID="tel"
                                                                                runat="server"
                                                                                DataField="ContactTelNumber"
                                                                                Placeholder="Phone Number"
                                                                                Required="true"
                                                                                CssClass="form-control" />
                                                                        </div>
                                                                        <div class="form-group clearfix col-12 col-sm-6 col-md-12 col-xl-6 mb-4">
                                                                            <COG:CustomerContactTextBox ID="email"
                                                                                runat="server"
                                                                                DataField="ContactEmailAddress"
                                                                                Placeholder="Your Email"
                                                                                ValidatorType="email"
                                                                                Required="true"
                                                                                CssClass="form-control" />
                                                                        </div>
                                                                        <div class="form-group clearfix col-12 col-sm-6 col-md-12 col-xl-6 mb-4">
                                                                            <COG:DealerSelect ID="dealerid"
                                                                                runat="server"
                                                                                CssClass="form-control"
                                                                                SortBy="NameAsc"
                                                                                DefaultOptionText="Which dealership?"
                                                                                Required="true"
                                                                                DealerIdsToExclude="1418,1391,7870,7871,7872,7873,7874,7875,7876,7878,7879,8653"
                                                                                SelectDealerIdFromQueryString="True"></COG:DealerSelect>
                                                                        </div>
                                                                    </div>
                                                                    <div class="whole text-start text-danger fw-bold">
                                                                        <COG:ServerSideValidationErrorsList ID="errors2"
                                                                            runat="server"></COG:ServerSideValidationErrorsList>
                                                                    </div>
                                                                    <div class="form-group clearfix text-center d-flex flex-wrap justify-content-center mb-4">
                                                                        <p>Please select all the methods by which you are happy to be contacted in future:</p>
                                                                        <div class="form-group clearfix text-center d-flex flex-wrap justify-content-md-between">
                                                                            <div class="checkbox mx-2">
                                                                                <label>
                                                                                    <COG:CustomerContactOptIn ID="opt_in_post"
                                                                                        runat="server"
                                                                                        Type="Post"
                                                                                        CssClass="chkbox"></COG:CustomerContactOptIn> Post
                                                                                </label>
                                                                            </div>
                                                                            <div class="checkbox mx-2">
                                                                                <label>
                                                                                    <COG:CustomerContactOptIn ID="opt_in_email"
                                                                                        runat="server"
                                                                                        Type="Email"
                                                                                        CssClass="chkbox"></COG:CustomerContactOptIn> Email
                                                                                </label>
                                                                            </div>
                                                                            <div class="checkbox mx-2">
                                                                                <label>
                                                                                    <COG:CustomerContactOptIn ID="opt_in_text"
                                                                                        runat="server"
                                                                                        Type="SMS"
                                                                                        CssClass="chkbox"></COG:CustomerContactOptIn> Text
                                                                                </label>
                                                                            </div>
                                                                            <div class="checkbox mx-2">
                                                                                <label>
                                                                                    <COG:CustomerContactOptIn ID="opt_in_phone"
                                                                                        runat="server"
                                                                                        Type="Phone"
                                                                                        CssClass="chkbox"></COG:CustomerContactOptIn> Phone
                                                                                </label>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                    <div class="row">
                                                                        <div class="col-12 col-md-6">
                                                                            <p><a class="btn btn-outline-dark w-100"
                                                                                    href="">Is this the wrong vehicle?</a></p>
                                                                        </div>
                                                                        <div class="form-group clearfix col-12 col-md-6">
                                                                            <span onClick="_gaq.push(['_trackEvent', 'Valuation', 'Get My Valuation Click']);">
                                                                                <COG:ValuationGetValuation runat="server"
                                                                                    SendFailedPageUrl="/valuation/cap-valuation/error/default.aspx"
                                                                                    ThankYouPageUrl="/valuation/cap-valuation/thankyou/default.aspx"
                                                                                    Text="Get My Valuation"
                                                                                    CssClass="btn btn-primary"
                                                                                    FailurePanel="failure"
                                                                                    NoValuationPanel="noValuation"
                                                                                    TimeoutPanel="timeout"
                                                                                    Timeout="1500"
                                                                                    SendToBlueskyLMS="true">
                                                                                    <COG:DealerToCustomerEmailParams ID="cep3"
                                                                                        runat="server"
                                                                                        EmailSubject="Your Car Valuation"
                                                                                        EmailTemplate="/valuation/cap-valuation/ToCustomer.html" />
                                                                                    <COG:CustomerToDealerEmailParams ID="dep3"
                                                                                        runat="server"
                                                                                        EmailSubject="New Valuation Request"
                                                                                        EmailTemplate="/valuation/cap-valuation/ToDealer.html"
                                                                                        EnquiryType="Valuation Request"
                                                                                        EnquiryTarget="Dealer" />
                                                                                </COG:ValuationGetValuation>
                                                                            </span>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div><!-- Col End -->
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:Panel>
                                    <asp:Panel ID="failure"
                                        runat="server">
                                        <p class="text-center h5 text-danger mb-5"><strong>Sorry, we couldn't find your vehicle's details.</strong></p>
                                    </asp:Panel>
                                    <asp:Panel ID="timeout"
                                        runat="server">
                                        <p class="text-center h5 text-danger mb-5"><strong>Sorry, we can't check your vehicle's details at this time.</strong></p>
                                    </asp:Panel>
                                    <asp:Panel ID="noValuation"
                                        runat="server">
                                        <p class="text-center h5 text-danger mb-5"><strong>Unfortunately we cannot provide an instant valuation for your vehicle at this time.</strong></p>
                                    </asp:Panel>
                                </form>
                            </div><!-- Row End -->
                        </div><!-- Container End -->
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
    <script>
    $(document).ready(function () {
    var urlParams = new URLSearchParams(window.location.search);
			var regNumber = (urlParams.get('Registration'));
			if (regNumber != null) {
				$('#regNumber').val(regNumber);
			}
    });
  </script>
</body>

</html>