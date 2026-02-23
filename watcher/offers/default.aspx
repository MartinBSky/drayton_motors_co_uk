<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsOffersSection As CogCmsOffersSection = CmsOffersService.GetOffersSection("${data.global.franchise}")
  ReadOnly _cogCmsOffersSectionTags As List(Of CogCmsOfferForList) = CmsOffersService.GetOffersByTag("${data.global.franchise}")

  Function GetFilteredOffers() As IEnumerable(Of CogCmsOfferForList)
      Dim filterParam As String = Request.QueryString("filter")
      If String.IsNullOrEmpty(filterParam) Then
          Return _cogCmsOffersSectionTags
      End If
      Return _cogCmsOffersSectionTags.Where(Function(offer) offer.TagsAsString.ToLower().Contains(filterParam.ToLower()))
  End Function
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
    <title>${data.global.franchise} - <%=_cogCmsOffersSection.SeoInformation.MetaTitle %></title>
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
    window.bsk = {pageType: 'Offers'}
  </script>
    <link rel="stylesheet"
        href="/css/franchises/${data.global.franchise.toLowerCase()}.css">
</head>

<body v-cloak
    class="page ${data.global.franchise}">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <!--#include file="/inc/modules/template-logic/return-key-value-pair.aspx" -->
        <!--#include file="/${data.global.franchise.toLowerCase()}/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <!--#include file="./offers-hero.aspx" -->
            <!--#include file="./offers-with-filters.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>