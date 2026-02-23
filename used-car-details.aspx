<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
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
    <title>Used (RegYear)(Manufacturer)(Model)(Version)&pound;(Price)(Mileage)miles (Colour)| (Website_Name)</title>
    <meta name="description"
        content="Buy a used (RegYear)(Colour)(Manufacturer)(Model)(Version)with (Mileage)miles on the clock for &pound;(Price)from (Website_Name).">
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <COG:SEOCanonical runat="server" />
        <!--#include file="/inc/head/head.aspx" -->
        <!-- Open Graph meta tags -->
        <%= "<meta property=""og:url"" content=""" + COGUsedURL.Text + """ />" %>
        <meta property="og:site_name"
            content="<%=Website_Name.Text %>" />
        <meta property="og:type"
            content="article" />
        <meta property="og:locale"
            content="en_GB" />
        <%= "<meta property=""og:title"" content=""" + "Used " + RegYear.Text + " " + Manufacturer.Text + " " + Model.Text + " " + Version.Text + " £" + Price.Text + " " + Mileage.Text + " miles - " + Colour.Text + " | " + DealershipName.Text + " | " + Website_Name.Text + """ />" %>
        <%= "<meta property=""og:description"" content=""" + "Buy a used " + RegYear.Text + " " + Colour.Text + " " + Manufacturer.Text + " " + Model.Text + " " + Version.Text + " with " + Mileage.Text + " miles on the clock for" + " £" + Price.Text + " from " + Website_Name.Text + " at " + DealershipName.Text + "." + """ />" %>
        <meta property="og:image"
            content="<%=Images.ImageUrl%>" />
        <meta property="og:image:type"
            content="image/jpeg" />
        <%= "<meta property=""og:image:alt"" content=""" + Colour.Text + " " + RegYear.Text + " " + Manufacturer.Text + " " + Model.Text + " " + Version.Text + """ />" %>
        <!-- /Open Graph meta tags -->
    </asp:PlaceHolder>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <!--#include file="/inc/partials/ucd/setup.aspx" -->
        <!--#include file="/inc/tracking/datalayer/datalayer-used-details.aspx" -->
        <!--#include file="/inc/modules/petite/shortlist-plus/props-object-ucd.aspx" -->
        <!--#include file="/inc/components/header.aspx" -->
        <!--#include file="/inc/partials/ucd/sticky.aspx" -->
        <!--#include file="/inc/tracking/schema/used-car-details.aspx" -->
        <main class="main mb-5"
            id="main">
            <div class="container">
                <bsk-auto-breadcrumbs></bsk-auto-breadcrumbs>
            </div>
            <!--#include file="/inc/partials/ucd/hero/default.aspx" -->
            <!--#include file="/inc/partials/ucd/cap-data-cards.aspx" -->
            <!--#include file="/inc/partials/ucd/vehicle-details-tabs.aspx" -->
            <!--#include file="/inc/partials/ucd/specs-summary.aspx" -->
            <!--#include file="/inc/partials/ucd/notes.aspx" -->
            <!--#include file="/inc/partials/ucd/nextsteps.aspx" -->
            <!--#include file="/inc/partials/ucd/service-hx.aspx" -->
            <!--#include file="/inc/partials/ucd/summary.aspx" -->
            <!--#include file="/inc/partials/shared/part-ex.aspx" -->
            <!--#include file="/inc/partials/ucd/dealership-info-tabs.aspx" -->
            <!--#include file="/inc/partials/ucd/approved-used.aspx" -->
            <!--#include file="/inc/partials/ucd/featured-offers.aspx" -->
            <asp:Literal runat="server"
                ID="PencePerMileHighwayColdDomesticCheap"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileHighwayMildDomesticCheap"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileHighwayWarmDomesticCheap"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCityColdDomesticCheap"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCityMildDomesticCheap"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCityWarmDomesticCheap"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCombinedColdDomesticCheap"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCombinedMildDomesticCheap"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCombinedWarmDomesticCheap"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileHighwayColdDomesticStandard"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileHighwayMildDomesticStandard"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileHighwayWarmDomesticStandard"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCityColdDomesticStandard"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCityMildDomesticStandard"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCityWarmDomesticStandard"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCombinedColdDomesticStandard"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCombinedMildDomesticStandard"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCombinedWarmDomesticStandard"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileHighwayColdPublicCharger"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileHighwayMildPublicCharger"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileHighwayWarmPublicCharger"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCityColdPublicCharger"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCityMildPublicCharger"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCityWarmPublicCharger"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCombinedColdPublicCharger"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCombinedMildPublicCharger"
                visible="false" />
            <asp:Literal runat="server"
                ID="PencePerMileCombinedWarmPublicCharger"
                visible="false" />
            <asp:Literal runat="server"
                ID="RealElectricRangeHighwayCold"
                visible="false" />
            <asp:Literal runat="server"
                ID="RealElectricRangeHighwayMild"
                visible="false" />
            <asp:Literal runat="server"
                ID="RealElectricRangeHighwayWarm"
                visible="false" />
            <asp:Literal runat="server"
                ID="RealElectricRangeCityCold"
                visible="false" />
            <asp:Literal runat="server"
                ID="RealElectricRangeCityMild"
                visible="false" />
            <asp:Literal runat="server"
                ID="RealElectricRangeCityWarm"
                visible="false" />
            <asp:Literal runat="server"
                ID="RealElectricRangeCombinedCold"
                visible="false" />
            <asp:Literal runat="server"
                ID="RealElectricRangeCombinedMild"
                visible="false" />
            <asp:Literal runat="server"
                ID="RealElectricRangeCombinedWarm"
                visible="false" />
            <asp:Literal runat="server"
                ID="PluginVehicleGrant"
                visible="false" />
            <asp:Literal runat="server"
                ID="P111dPriceFrom"
                visible="false" />
            <asp:Literal runat="server"
                ID="ChargerTypesJson"
                visible="false" />
            <asp:Literal runat="server"
                ID="BatteryWarrantyYears"
                visible="false" />
            <asp:Literal runat="server"
                ID="BatteryWarrantyMileage"
                visible="false" />
            <asp:Literal runat="server"
                ID="BatteryOwnership"
                visible="false" />
            <%  Dim realElectricRange As New System.Text.StringBuilder() 
                realElectricRange.Append("{")
                realElectricRange.AppendFormat("""HighwayCold"": {0},", RealElectricRangeHighwayCold.Text)
                realElectricRange.AppendFormat("""HighwayMild"": {0},", RealElectricRangeHighwayMild.Text)
                realElectricRange.AppendFormat("""HighwayWarm"": {0},", RealElectricRangeHighwayWarm.Text)
                realElectricRange.AppendFormat("""CityCold"": {0},", RealElectricRangeCityCold.Text)
                realElectricRange.AppendFormat("""CityMild"": {0},", RealElectricRangeCityMild.Text)
                realElectricRange.AppendFormat("""CityWarm"": {0},", RealElectricRangeCityWarm.Text)
                realElectricRange.AppendFormat("""CombinedCold"": {0},", RealElectricRangeCombinedCold.Text)
                realElectricRange.AppendFormat("""CombinedMild"": {0},", RealElectricRangeCombinedMild.Text)
                realElectricRange.AppendFormat("""CombinedWarm"": {0}", RealElectricRangeCombinedWarm.Text)
                realElectricRange.Append("}")
            %>
            <%  Dim pencePerMileRange As New System.Text.StringBuilder()  
                pencePerMileRange.Append("{")
                pencePerMileRange.AppendFormat("""HighwayColdDomesticCheap"": {0},", PencePerMileHighwayColdDomesticCheap.Text)
                pencePerMileRange.AppendFormat("""HighwayMildDomesticCheap"": {0},", PencePerMileHighwayMildDomesticCheap.Text)
                pencePerMileRange.AppendFormat("""HighwayWarmDomesticCheap"": {0},", PencePerMileHighwayWarmDomesticCheap.Text)
                pencePerMileRange.AppendFormat("""CityColdDomesticCheap"": {0},", PencePerMileCityColdDomesticCheap.Text)
                pencePerMileRange.AppendFormat("""CityMildDomesticCheap"": {0},", PencePerMileCityMildDomesticCheap.Text)
                pencePerMileRange.AppendFormat("""CityWarmDomesticCheap"": {0},", PencePerMileCityWarmDomesticCheap.Text)
                pencePerMileRange.AppendFormat("""CombinedColdDomesticCheap"": {0},", PencePerMileCombinedColdDomesticCheap.Text)
                pencePerMileRange.AppendFormat("""CombinedMildDomesticCheap"": {0},", PencePerMileCombinedMildDomesticCheap.Text)
                pencePerMileRange.AppendFormat("""CombinedWarmDomesticCheap"": {0},", PencePerMileCombinedWarmDomesticCheap.Text)
                pencePerMileRange.AppendFormat("""HighwayColdDomesticStandard"": {0},", PencePerMileHighwayColdDomesticStandard.Text)
                pencePerMileRange.AppendFormat("""HighwayMildDomesticStandard"": {0},", PencePerMileHighwayMildDomesticStandard.Text)
                pencePerMileRange.AppendFormat("""HighwayWarmDomesticStandard"": {0},", PencePerMileHighwayWarmDomesticStandard.Text)
                pencePerMileRange.AppendFormat("""CityColdDomesticStandard"": {0},", PencePerMileCityColdDomesticStandard.Text)
                pencePerMileRange.AppendFormat("""CityMildDomesticStandard"": {0},", PencePerMileCityMildDomesticStandard.Text)
                pencePerMileRange.AppendFormat("""CityWarmDomesticStandard"": {0},", PencePerMileCityWarmDomesticStandard.Text)
                pencePerMileRange.AppendFormat("""CombinedColdDomesticStandard"": {0},", PencePerMileCombinedColdDomesticStandard.Text)
                pencePerMileRange.AppendFormat("""CombinedMildDomesticStandard"": {0},", PencePerMileCombinedMildDomesticStandard.Text)
                pencePerMileRange.AppendFormat("""CombinedWarmDomesticStandard"": {0},", PencePerMileCombinedWarmDomesticStandard.Text)
                pencePerMileRange.AppendFormat("""HighwayColdPublicCharger"": {0},", PencePerMileHighwayColdPublicCharger.Text)
                pencePerMileRange.AppendFormat("""HighwayMildPublicCharger"": {0},", PencePerMileHighwayMildPublicCharger.Text)
                pencePerMileRange.AppendFormat("""HighwayWarmPublicCharger"": {0},", PencePerMileHighwayWarmPublicCharger.Text)
                pencePerMileRange.AppendFormat("""CityColdPublicCharger"": {0},", PencePerMileCityColdPublicCharger.Text)
                pencePerMileRange.AppendFormat("""CityMildPublicCharger"": {0},", PencePerMileCityMildPublicCharger.Text)
                pencePerMileRange.AppendFormat("""CityWarmPublicCharger"": {0},", PencePerMileCityWarmPublicCharger.Text)
                pencePerMileRange.AppendFormat("""CombinedColdPublicCharger"": {0},", PencePerMileCombinedColdPublicCharger.Text)
                pencePerMileRange.AppendFormat("""CombinedMildPublicCharger"": {0},", PencePerMileCombinedMildPublicCharger.Text)
                pencePerMileRange.AppendFormat("""CombinedWarmPublicCharger"": {0}", PencePerMileCombinedWarmPublicCharger.Text)
                pencePerMileRange.Append("}")
            %>
            <%
                Dim HideElectricCalculator As Boolean = True
                If pencePerMileRange.ToString().Contains("~") Then
                    HideElectricCalculator = False
                End If
                If realElectricRange.ToString().Contains("~") Then
                    HideElectricCalculator = False
                End If
            %>
            <% if FuelType.text = "Electric" And HideElectricCalculator Then %>
            <div class="container-xxl py-5">
                <bsk-electric-vehicle-calculator real-electric-range='<%= realElectricRange.ToString() %>'
                    pence-per-mile='<%= pencePerMileRange.ToString() %>'
                    charger-types-json='<%= ChargerTypesJson.Text %>'
                    plugin-vehicle-grant='<%= PluginVehicleGrant.Text %>'
                    p111d-price-from='<%= P111dPriceFrom.Text %>'
                    battery-warranty-years='<%= BatteryWarrantyYears.Text %>'
                    battery-warranty-mileage='<%= BatteryWarrantyMileage.Text %>'
                    battery-ownership='<%= BatteryOwnership.Text %>'>
                </bsk-electric-vehicle-calculator>
            </div>
            <% End If %>
            <!--#include file="/inc/partials/ucd/similar-cars.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
        <COG:CogCastV2 ID="CogCastV21"
            JQueryLoaded="true"
            FancyBoxLoaded="true"
            ShowOptinBox="true"
            runat="server"
            ButtonText="CogCast"
            HideButton="true"
            BackgroundColour="#f3f3f3"
            TextColour="#463b4d"
            ButtonTextColour="#ffffff"
            ButtonColour="#000000"
            SendToBlueskyLMS="True" />
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
    <!-- <script src="/js/used-car-details.js"></script> -->
</body>

</html>