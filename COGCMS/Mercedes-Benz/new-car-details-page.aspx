<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<%
  ' Template file used to display new car details from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.NewCars.CogCmsNewCarModel.html '
  ' Example usage:",
%>
<script runat="server">
  ReadOnly _cogCmsNewCarModel As CogCmsNewCarModel = CmsNewCarService.GetNewCarModel()

  Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load

    'Bind make and model values from cog cms to every cog cap input control on the page'
    Version.Manufacturer = _cogCmsNewCarModel.CapNewCarConfig.Make
    Version.Model = _cogCmsNewCarModel.CapNewCarConfig.Model
    Version.BodyType = _cogCmsNewCarModel.CapNewCarConfig.BodyStyle
    Version.LongModelContains = _cogCmsNewCarModel.CapNewCarConfig.LongModel

    Fuel.Manufacturer = _cogCmsNewCarModel.CapNewCarConfig.Make
    Fuel.Model = _cogCmsNewCarModel.CapNewCarConfig.Model
    Fuel.BodyType = _cogCmsNewCarModel.CapNewCarConfig.BodyStyle
    Fuel.LongModelContains = _cogCmsNewCarModel.CapNewCarConfig.LongModel

    Trim.Manufacturer = _cogCmsNewCarModel.CapNewCarConfig.Make
    Trim.Model = _cogCmsNewCarModel.CapNewCarConfig.Model
    Trim.BodyType = _cogCmsNewCarModel.CapNewCarConfig.BodyStyle
    Trim.LongModelContains = _cogCmsNewCarModel.CapNewCarConfig.LongModel

    Transmission.Manufacturer = _cogCmsNewCarModel.CapNewCarConfig.Make
    Transmission.Model = _cogCmsNewCarModel.CapNewCarConfig.Model
    Transmission.BodyType = _cogCmsNewCarModel.CapNewCarConfig.BodyStyle
    Transmission.LongModelContains = _cogCmsNewCarModel.CapNewCarConfig.LongModel

    'Bind all the values from cog cms to the cog cap details control'
    CapDetails.Manufacturer = _cogCmsNewCarModel.CapNewCarConfig.Make
    CapDetails.Model = _cogCmsNewCarModel.CapNewCarConfig.Model
    CapDetails.LongVersion = _cogCmsNewCarModel.CapNewCarConfig.LongVersion
    CapDetails.BodyType = _cogCmsNewCarModel.CapNewCarConfig.BodyStyle
    CapDetails.LongModelContains = _cogCmsNewCarModel.CapNewCarConfig.LongModel

  End Sub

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
    <title><%=_cogCmsNewCarModel.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsNewCarModel.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsNewCarModel.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewCarModel.SeoInformation.CanonicalLink + """ />") %>
        <% End If %>
        <meta property="og:site_name"
            content="<%=Website_Name.Text%>" />
        <meta property="og:type"
            content="article" />
        <meta property="og:locale"
            content="en_GB" />
        <% If _cogCmsNewCarModel.IsRangePage Then %>
        <meta property="og:title"
            content="The new <%=_cogCmsNewCarModel.Title%>" />
        <meta property="og:description"
            content="The new <%=_cogCmsNewCarModel.Title%>, available at <%=Website_Name.Text%>. We offer a range of <%=_cogCmsNewCarModel.Title%> deals. Book your test drive today." />
        <% Else %>
        <meta property="og:title"
            content="<%=_cogCmsNewCarModel.SeoInformation.MetaTitle%>" />
        <meta property="og:description"
            content="<%=_cogCmsNewCarModel.SeoInformation.MetaDescription%>" />
        <meta property="og:image"
            content="<%=_cogCmsNewCarModel.ModelForList.ListImage%>" />
        <meta property="og:image:type"
            content="image/jpeg" />
        <meta property="og:image:alt"
            content="<%=_cogCmsNewCarModel.Title%>" />
        <% End If %>
        <% If _cogCmsNewCarModel.IsRangePage Then %>
        <!--#include file="/inc/tracking/datalayer/datalayer-new-car-range.aspx" -->
        <% Else %>
        <!--#include file="/inc/tracking/datalayer/datalayer-new-car-details.aspx" -->
        <% End If %>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
</head>

<body class="page">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
        <COG:COGCapDetails_V1 ID="CapDetails"
            runat="server" />
        <COG:ParasolPage ID="ParasolPage"
            runat="server"
            PageType="NewCarDetail" />
        <asp:literal id="CAPManufacturer"
            runat="server"
            visible="false" />
        <asp:literal id="CAPModel"
            runat="server"
            visible="false" />
        <asp:literal id="CAPLongModel"
            runat="server"
            visible="false" />
        <asp:literal id="CAPVersion"
            runat="server"
            visible="false" />
        <asp:literal id="CAPLongVersion"
            runat="server"
            visible="false" />
        <asp:literal id="CAPTotalPrice"
            runat="server"
            visible="false" />
        <asp:literal id="CustomPrice"
            runat="server"
            visible="false" />
        <asp:literal id="CAPGeneralTax"
            runat="server"
            visible="false" />
        <asp:literal id="CAPCo2"
            runat="server"
            visible="false" />
        <asp:literal id="CAPMPGCombined"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipment"
            runat="server"
            visible="false" />
        <asp:literal id="CAPBodyType"
            runat="server"
            visible="false" />
        <asp:literal id="CAPTransmission"
            runat="server"
            visible="false" />
        <asp:literal id="CAPInsurance1to20"
            runat="server"
            visible="false" />
        <asp:literal id="CAPFuelType"
            runat="server"
            visible="false" />
        <asp:literal id="CAPGeneralTaxBand"
            runat="server"
            visible="false" />
        <asp:literal id="CAPNCAPOverall"
            runat="server"
            visible="false" />
        <asp:literal id="CAPCC"
            runat="server"
            visible="false" />
        <asp:literal id="CAPEngineBHP"
            runat="server"
            visible="false" />
        <asp:literal id="CAPEngineTorqueLBS"
            runat="server"
            visible="false" />
        <asp:literal id="CAPTopSpeed"
            runat="server"
            visible="false" />
        <asp:literal id="CAP0to62"
            runat="server"
            visible="false" />
        <asp:literal id="CAPDriveTrain"
            runat="server"
            visible="false" />
        <asp:literal id="CAPDoors"
            runat="server"
            visible="false" />
        <asp:literal id="CAPSeats"
            runat="server"
            visible="false" />
        <asp:literal id="CAPLengthMM"
            runat="server"
            visible="false" />
        <asp:literal id="CAPWidthMM"
            runat="server"
            visible="false" />
        <asp:literal id="CAPHeightCMIncRoofRails"
            runat="server"
            visible="false" />
        <asp:literal id="CAPWeightKG"
            runat="server"
            visible="false" />
        <asp:literal id="CAPFuelTankCapacityLitres"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentDriverConvenience"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentSafety"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentSecurity"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentInteriorFeatures"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentWheels"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentTrim"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentExteriorFeatures"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentTechnical"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentOnTheRoad"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentPacks"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentServiceWarranty"
            runat="server"
            visible="false" />
        <asp:literal id="CAPStandardEquipmentService"
            runat="server"
            visible="false" />
        <asp:literal id="CustomText"
            runat="server"
            visible="false" />
        <asp:literal id="CAPCarID"
            runat="server"
            visible="false" />
        <asp:literal id="CAPID"
            runat="server"
            visible="false" />
        <!--#include file="/inc/modules/template-logic/return-key-value-pair.aspx" -->
        <!--#include file="/inc/modules/template-logic/return-video-id.aspx" -->
        <!--#include file="/inc/components/header.aspx" -->
        <!--include file="/inc/partials/ncd/sticky.aspx" -->
        <% If _cogCmsNewCarModel.IsRangePage Then %>
        <main class="main mb-5"
            id="main">
            <section class="container">
                <!-- <div class="container"> -->
                <h1><%=_cogCmsNewCarModel.Title%></h1>
                <%=_cogCmsNewCarModel.Body %>
                <!-- </div> -->
                <div class="row">
                    <% For each car In _cogCmsNewCarModel.ModelsWithinRange %>
                    <!--#include file="/COGTemplates/COGCMS/NewCarModel.aspx" -->
                    <% Next %>
                </div>
            </section>
        </main>
        <% End If %>
        <% If Not _cogCmsNewCarModel.IsRangePage Then %>
        <main class="main mb-5"
            id="main">
            <!--#include file="/inc/partials/ncd/hero.aspx" -->
            <!--#include file="/inc/partials/ncd/anchor-group.aspx" -->
            <!--#include file="/inc/partials/ncd/cap-version-select.aspx" -->
            <!--#include file="/inc/partials/ncd/cap-version.aspx" -->
            <!--#include file="/inc/partials/ncd/spec.aspx" -->
            <!--#include file="/inc/partials/ncd/cap-version-repeater.aspx" -->
            <!--#include file="/inc/partials/ncd/cms-version-repeater.aspx" -->
            <!--#include file="/inc/partials/ncd/technical-details.aspx" -->
            <!--#include file="/inc/partials/ncd/gallery-masonry-grid.aspx" -->
            <!--#include file="/inc/partials/ncd/video.aspx" -->
            <!--#include file="/inc/partials/ncd/gallery.aspx" -->
            <!--#include file="/inc/partials/shared/part-ex.aspx" -->
            <!--#include file="/inc/partials/ncd/offers-tabs.aspx" -->
            <!--#include file="/inc/partials/ncd/locations.aspx" -->
            <!--#include file="/inc/partials/ncd/similar-vehicles.aspx" -->
            <!--#include file="/inc/partials/ncd/grid.aspx" -->
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
            <!--include file="/inc/partials/ncd/reviews.aspx" -->
            <!--include file="/inc/partials/ncd/offers.aspx" -->
            <!--include file="/inc/partials/ncd/list-images.aspx" -->
        </main>
        <% End If %>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
    <!--<div style="display: none;">
    <div id="blueskybox"><a href="#"><img src="img/offers/dummy-offer.png" width="940" alt="A Dummy Offer Image"></a></div>
  </div>-->
</body>

</html>