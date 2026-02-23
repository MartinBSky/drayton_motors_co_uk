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
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsOffersSection.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsOffersSection.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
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
    window.bsk = {pageType: '<%=_cogCmsOffersSection.Title%>'}
  </script>
</head>
<body v-cloak class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
   <!--#include file="/inc/modules/template-logic/return-key-value-pair.aspx" -->
    <%
      ' Get offer count '
      Dim offerCount As Integer
      For each offer In _cogCmsOffersSection.Offers
        offerCount += 1
      Next
    %>
		<!--#include file="/inc/components/header.aspx" -->
        <main class="main" id="main">

          <!-- hero : START -->
          <bsk-page-hero
            title="<%= _cogCmsOffersSection.Title %>"
            offer-count="<%=offerCount%>"
          >

            <span slot="body-copy-one">
              <%= _cogCmsOffersSection.Body.replace("<p>", "<p class='mb-2'>") %>
            </span>

            <span slot="body-copy-two">
                We have <strong class="text-primary"><%=offerCount%></strong> offers available
                <% If Request.QueryString("filter") <> "" Then %>
                that match your search category
                <% End If %>
            </span>

          </bsk-page-hero>
          <!-- hero : END -->

          <!--#include file="/offers/offers-with-filters.aspx" -->
          <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->

        </main>
        <!--#include file="/inc/components/footer.aspx" -->
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
