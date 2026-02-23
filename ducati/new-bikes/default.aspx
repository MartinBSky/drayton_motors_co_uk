<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsNewBikeManufacturer  As CogCmsNewBikeManufacturer = CmsNewBikeService.GetNewBikeManufacturer("ducati", "", True, True)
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
    <title><%=_cogCmsNewBikeManufacturer.ManufacturerTitle%> - <%=Website_Name.Text %></title>
    <meta name="description"
        content="<%=_cogCmsNewBikeManufacturer.ManufacturerSynopsis%>" />
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.dataLayer.push({
      'pageTitle': '<%=_cogCmsNewBikeManufacturer .ManufacturerTitle%>'
    });
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <section class="section">
                <div class="container">
                    <div class="row">
                        <div class="col-12 col-lg-8">
                            <h1><%=_cogCmsNewBikeManufacturer .ManufacturerTitle%></h1>
                            <%=_cogCmsNewBikeManufacturer .ManufacturerBody %>
                        </div>
                        <div class="col-12 col-lg-4">
                            <img src="<%=_cogCmsNewBikeManufacturer .ManufacturerLogo %>?width=100&amp;height=66&amp;scale=both&amp;quality=1"
                                data-src="<%=_cogCmsNewBikeManufacturer .ManufacturerLogo %>?width=100&amp;height=66&amp;scale=both&amp;quality=80"
                                alt="<%=_cogCmsNewBikeManufacturer .ManufacturerTitle%> logo"
                                width="100"
                                height="66"
                                class="lazyload"
                                loading="lazy" />
                        </div>
                    </div>
                    <div class="row">
                        <% For each car In _cogCmsNewBikeManufacturer .Models %>
                        <!--#include file="/COGTemplates/COGCMS/NewCarModel.aspx" -->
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