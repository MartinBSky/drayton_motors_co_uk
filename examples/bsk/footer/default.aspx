<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsOffersSection As CogCmsOffersSection = CmsOffersService.GetOffersSection()
  ReadOnly _cogCmsInlineOffers As List(Of CogCmsOfferInline) = CmsOffersService.GetInlineOffersByTag("")
  ReadOnly _cogCmsOffers As List(Of CogCmsOfferForList) = CmsOffersService.GetOffersByTag("")
</script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js">
<!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title><%=_cogCmsOffersSection.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsOffersSection.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsOffersSection.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsOffersSection.SeoInformation.CanonicalLink + """ />") %>
        <% End If %>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.dataLayer.push({
      'pageType': '<%=_cogCmsOffersSection.Title%>'
    });
    window.bsk = {
      pageType: '<%=_cogCmsOffersSection.Title%>'
    }
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <section class="container-fluid px-0">
            <div class="px-4 py-4 mb-0 text-center bg-dark text-white">
                <h1 class="display-5 fw-bold mb-3">Footer Component Variations</h1>
                <div class="col-lg-6 mx-auto">
                    <p class="lead mb-4">Bluesky Elements demo page footer + sub-components.</p>
                </div>
            </div>
        </section>
        <main class="main mb-0"
            id="main">
        </main>
        <div class="container">
            <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Standard Footer</h3>
        </div>
        <!--#include file="./footer-2.aspx" -->
        <div class="container">
            <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">4 column Footer</h3>
        </div>
        <!--#include file="./footer-4.aspx" -->
        <div class="container">
            <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Standard footer --large-text-column</h3>
        </div>
        <!--#include file="./footer-3.aspx" -->
        <div class="container">
            <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Centered Footer</h3>
        </div>
        <!--#include file="./footer-5.aspx" -->
        <div class="container">
            <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Large Footer</h3>
        </div>
        <!--#include file="./footer-large.aspx" -->
        <div class="container">
            <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Large Footer with Form</h3>
        </div>
        <!--#include file="./footer-large-with-form-variant.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>