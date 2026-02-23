<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<%
  ' Template file used to display new car details from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.NewCars.CogCmsNewCarModel.html '
  ' Example usage: '
%>

<script runat="server">
  ReadOnly _cogCmsNewCarModel As CogCmsNewCarModel = CmsNewCarService.GetNewCarModel()

  <%-- Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load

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

  End Sub --%>

</script>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsNewCarModel.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsNewCarModel.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">

  <asp:PlaceHolder runat="server">

  <% If String.IsNullOrEmpty(_cogCmsNewCarModel.SeoInformation.CanonicalLink) Then %>
    <COG:SEOCanonical runat="server" />
  <% Else %>
    <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewCarModel.SeoInformation.CanonicalLink + """ />") %>
  <% End If %>

  <meta property="og:site_name" content="<%=Website_Name.Text%>" />
  <meta property="og:type" content="article" />
  <meta property="og:locale" content="en_GB" />
  <% If _cogCmsNewCarModel.IsRangePage Then %>
  <meta property="og:title" content="The new <%=_cogCmsNewCarModel.Title%>" />
  <meta property="og:description" content="The new <%=_cogCmsNewCarModel.Title%>, available at <%=Website_Name.Text%>. We offer a range of <%=_cogCmsNewCarModel.Title%> deals. Book your test drive today." />
  <% Else %>
  <meta property="og:title" content="<%=_cogCmsNewCarModel.SeoInformation.MetaTitle%>" />
  <meta property="og:description" content="<%=_cogCmsNewCarModel.SeoInformation.MetaDescription%>" />
  <meta property="og:image" content="<%=_cogCmsNewCarModel.ModelForList.ListImage%>" />
  <meta property="og:image:type" content="image/jpeg" />
  <meta property="og:image:alt" content="<%=_cogCmsNewCarModel.Title%>" />
  <% End If %>

  <% If _cogCmsNewCarModel.IsRangePage Then %>
    <!--#include file="/inc/tracking/datalayer/datalayer-new-car-range.aspx" -->
  <% Else %>
    <!--#include file="/inc/tracking/datalayer/datalayer-new-car-details.aspx" -->
  <% End If %>

  <!--#include file="/inc/head/head.aspx" -->

  </asp:PlaceHolder>

</head>
<body v-cloak class="page">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>
      <!--#include file="/inc/partials/ncd/setup.aspx" -->
      <!--#include file="/inc/modules/template-logic/return-key-value-pair.aspx" -->

    <!--#include file="/inc/components/header.aspx" -->

    <% If _cogCmsNewCarModel.IsRangePage Then %>
      <main class="main" id="main">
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
        <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
      </main>
    <% End If %>

    <% If Not _cogCmsNewCarModel.IsRangePage Then %>

      <main class="main" id="main">
        <!--#include file="/inc/partials/ncd/hero.aspx" -->
        <!--#include file="/inc/partials/ncd/list-images.aspx" -->
        <!--#include file="/inc/partials/ncd/links.aspx" -->
        <!--#include file="/inc/partials/ncd/specification.aspx" -->
        <!--#include file="/inc/partials/ncd/video.aspx" -->
        <!--#include file="/inc/partials/ncd/version-select.aspx" -->
        <!--#include file="/inc/partials/ncd/technical-details.aspx" -->
        <!--#include file="/inc/partials/ncd/gallery.aspx" -->
        <!--#include file="/inc/partials/ncd/reviews.aspx" -->
        <!--#include file="/inc/partials/ncd/grid.aspx" -->
        <!--#include file="/inc/partials/ncd/offers.aspx" -->
          <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->

      </main>

    <% End If %>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->

  <!--<div style="display: none;">
    <div id="blueskybox"><a href="#"><img src="img/offers/dummy-offer.png" width="940" alt="A Dummy Offer Image"></a></div>
  </div>-->
</body>
</html>