<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<%
  ' Template file used to display new truck details from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.NewTrucks.CogCmsNewTruckModel.html '
  ' Example usage: '
%>
<%@ Import Namespace="CogCms.ClientModels.NewTrucks" %>
<script runat="server">
  ReadOnly _cogCmsNewModel As CogCmsNewTruckModel = CmsNewTruckService.GetNewTruckModel()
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
    <title><%=_cogCmsNewModel.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsNewModel.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsNewModel.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewModel.SeoInformation.CanonicalLink + """ />") %>
        <% End If %>
        <!-- Open Graph meta tags -->
        <meta property="og:site_name"
            content="<%=Website_Name.Text%>" />
        <meta property="og:type"
            content="article" />
        <meta property="og:locale"
            content="en_GB" />
        <meta property="og:title"
            content="<%=_cogCmsNewModel.SeoInformation.MetaTitle%>" />
        <meta property="og:description"
            content="<%=_cogCmsNewModel.SeoInformation.MetaDescription%>" />
        <meta property="og:image"
            content="<%=_cogCmsNewModel.ModelForList.ListImage%>" />
        <meta property="og:image:type"
            content="image/jpeg" />
        <meta property="og:image:alt"
            content="<%=_cogCmsNewModel.Title%>" />
        <!-- /Open Graph meta tags -->
        <!--include file="/inc/tracking/datalayer/datalayer-new-truck-details.aspx" -->
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
</head>

<body class="page">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
        <!--#include file="/inc/modules/template-logic/vehicle-enquiry-type.aspx" -->
        <!--#include file="/inc/modules/template-logic/return-key-value-pair.aspx" -->
        <!--#include file="/inc/components/header.aspx" -->
        <!-- start: model page -->
        <main class="main"
            id="main">
            <!--#include file="/inc/partials/ntd/hero.aspx" -->
            <!--#include file="/inc/partials/ntd/anchor-group.aspx" -->
            <!--#include file="/inc/partials/ntd/spec.aspx" -->
            <!--#include file="/inc/partials/ntd/technical-details.aspx" -->
            <!--#include file="/inc/partials/ntd/gallery-masonry-grid.aspx" -->
            <!--#include file="/inc/partials/ntd/video.aspx" -->
            <!--#include file="/inc/partials/ntd/gallery.aspx" -->
            <!--#include file="/inc/partials/shared/part-ex.aspx" -->
            <!--#include file="/inc/partials/ntd/offers-tabs.aspx" -->
            <!--#include file="/inc/partials/ntd/locations.aspx" -->
            <!--#include file="/inc/partials/ntd/similar-vehicles.aspx" -->
            <!--#include file="/inc/partials/ntd/grid.aspx" -->
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
            <!--include file="/inc/partials/ntd/reviews.aspx" -->
            <!--include file="/inc/partials/ntd/offers.aspx" -->
            <!--include file="/inc/partials/ntd/list-images.aspx" -->
        </main>
        <!-- end: model page -->
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
    <!--<div style="display: none;">
    <div id="blueskybox"><a href="#"><img src="img/offers/dummy-offer.png" width="940" alt="A Dummy Offer Image"></a></div>
  </div>-->
</body>

</html>