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
            <bsk-autotrader-price-indicator theme="offcanvas"
                rating="<%= PriceIndicatorRating.Text %>">
            </bsk-autotrader-price-indicator>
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
    <bsk-autotrader-price-indicator-content theme="offcanvas">
        <div slot="content">
            <COG:GlobalAttributeDisplay ID="atpriceindicatorexplainer"
                runat="server"
                AttributeKey="PriceIndicatorExplainerContent" />
        </div>
    </bsk-autotrader-price-indicator-content>
    <!-- <script src="/js/used-car-details.js"></script> -->
</body>

</html>