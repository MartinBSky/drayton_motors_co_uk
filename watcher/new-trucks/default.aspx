<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<%@ Import Namespace="CogCms.ClientModels.NewTrucks" %>
<script runat="server">
  ReadOnly _cogCmsNewTruckManufacturer As CogCmsNewTruckManufacturer = CmsNewTruckService.GetNewTruckManufacturer("mercedes-benz")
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

    <head runat="server">
        <meta http-equiv="X-UA-Compatible"
            content="IE=edge" />
        <title><%=_cogCmsNewTruckManufacturer.SeoInformation.MetaTitle %></title>
        <%= "<meta name=""description"" content=""" + _cogCmsNewTruckManufacturer.SeoInformation.MetaDescription + """ />" %>
        <meta name="author"
            content="Bluesky Interactive">
        <meta name="robots"
            content="index,follow,noodp,noydir">
        <meta charset="utf-8">
        <asp:PlaceHolder runat="server">
            <% If String.IsNullOrEmpty(_cogCmsNewTruckManufacturer.SeoInformation.CanonicalLink) Then %>
            <COG:SEOCanonical runat="server" />
            <% Else %>
            <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewTruckManufacturer.SeoInformation.CanonicalLink + """ />") %>
            <% End If %>
            <!--#include file="/inc/head/head.aspx" -->
            <link rel="stylesheet"
                href="/css/franchises/${data.global.franchise}.css">
        </asp:PlaceHolder>
        <script>
    window.dataLayer.push({
      'pageTitle': '<%=_cogCmsNewTruckManufacturer.ManufacturerTitle%>'
    });
  </script>
    </head>

<body v-cloak
    class="page ${data.global.franchise}">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
        <!--#include file="/${data.global.franchise.toLowerCase()}/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <section class="section">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-lg-8">
                            <h1><%=_cogCmsNewTruckManufacturer.ManufacturerTitle%></h1>
                            <%=_cogCmsNewTruckManufacturer.ManufacturerBody %>
                        </div>
                        <div class="col-12 col-lg-4">
                            <img src="<%=_cogCmsNewTruckManufacturer.ManufacturerLogo %>?width=100&amp;height=66&amp;scale=both&amp;quality=1"
                                data-src="<%=_cogCmsNewTruckManufacturer.ManufacturerLogo %>?width=100&amp;height=66&amp;scale=both&amp;quality=80"
                                alt="<%=_cogCmsNewTruckManufacturer.ManufacturerTitle%> logo"
                                width="100"
                                height="66"
                                class="lazyload"
                                loading="lazy" />
                        </div>
                    </div>
                    <div class="row">
                        <% For each truck In _cogCmsNewTruckManufacturer.Models %>
                        <!--#include file="/COGTemplates/COGCMS/NewTruckModel.aspx" -->
                        <% Next %>
                    </div>
                </div>
            </section>
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>