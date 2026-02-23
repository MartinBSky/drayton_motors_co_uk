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
<html lang="en" class="no-js">
<!--<![endif]-->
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
    window.bsk = {
      pageType: '<%=_cogCmsOffersSection.Title%>'
    }
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <%
      ' Get offer count '
      Dim offerCount As Integer
      For each offer In _cogCmsOffersSection.Offers
        offerCount += 1
      Next
    %>
    <!--#include file="/inc/modules/template-logic/return-key-value-pair.aspx" -->

    <main class="main mb-5" id="main">

      <section class="container-fluid px-0">
        <div class="px-4 py-4 mb-2 mb-md-5 text-center bg-dark text-white">
          <h1 class="display-5 fw-bold mb-3">Offer Card Components</h1>
          <div class="col-lg-6 mx-auto">
            <p class="lead mb-4">Bluesky Elements demo page offer cards components.</p>
          </div>
        </div>
      </section>

      <!-- start: page content -->
      <section class="section">
        <div class="container-fluid">
          <!-- <h1><%=_cogCmsOffersSection.Title %> </h1>
          <%=_cogCmsOffersSection.Body %> -->
          <div class="row">

            <div class="col-12 md-5 mb-5">
              <h2 class="mb-5">Static Examples</h2>
              <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4">
                <bsk-offer-card
                  img-src="/img/kona.jpeg"
                  title="Hyundai Motability Offer"
                  offer-url="/offers/hyundai-motability-offer"
                  offer-text="0% APR for first 3 months finance. Terms & conditions apply."
                  offer-price="£199PM"
                  button-text="View Offer"
                ></bsk-offer-card>
                <bsk-offer-card
                  is="btn-link"
                  img-src="/img/kona.jpeg"
                  title="Hyundai Motability Offer"
                  offer-text="0% APR for first 3 months finance. Terms & conditions apply."
                  offer-url="/offers/hyundai-motability-offer"
                  offer-price="£299PM"
                ></bsk-offer-card>
                <bsk-offer-card
                  img-src="/img/kona.jpeg"
                  title="Hyundai Motability Offer"
                  offer-url="/offers/hyundai-motability-offer"
                  offer-text="0% APR for first 3 months finance. Terms & conditions apply."
                  offer-price="£199PM"
                  button-text="View Offer"
                ></bsk-offer-card>
                <bsk-offer-card
                  img-src="/img/kona.jpeg"
                  title="Hyundai Motability Offer"
                  offer-url="/offers/hyundai-motability-offer"
                  offer-text="0% APR for first 3 months finance. Terms & conditions apply."
                  offer-price="£199PM"
                  button-text="View Offer"
                ></bsk-offer-card>
              </div>

            </div>

            <div class="col-12 md-5 mb-5">
              <h2 class="mb-5">Dynamic Examples</h2>
              <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4">
                <% If _cogCmsOffersSection.Offers.Any() Then %>
                  <% For each offer In _cogCmsOffersSection.Offers %>
                  <bsk-offer-card
                    img-src="<%=offer.ListImage %>"
                    title="<%=offer.ListTitle %>"
                    offer-url="<%=offer.Url %>"
                    offer-text="<%=offer.Synopsis %>"
                    offer-price="£<%=FormatNumber(offer.Price) %>"
                    button-text="View Offer"
                  >
                  </bsk-offer-card>
                  <% Next %>
                <% Else %>
                <div class="col-12">
                  <p>Sorry, we do not have any offers available<% If Request.QueryString("filter") <> "" Then %> that
                    match your search category<% End If %>.</p>
                </div>
                <% End If %>
              </div>
            </div>
          </div>
        </div>
      </section>
      <!-- end: page content -->

      <% If _cogCmsInlineOffers.Any() %>
      <!-- start: offers inline -->
      <section class="section">
        <div class="container-fluid">
          <div class="row">
            <div class="col-12">
              <h2 class="mb-3 mb-5">Dynamic Inline Offer Example</h2>
            </div>
            <% For each offer In _cogCmsInlineOffers %>
            <bsk-inline-offer-card
              offer-title="<%= offer.Title %>"
              offer-finance-details="<%= If(offer.FinanceDetails.Any(), returnKeyValuePairStringified(offer.FinanceDetails), "") %>"
              offer-body="<%= offer.body %>"
              offer-url="<%= offer.CallToActionUrl %>"
              offer-image="<%=offer.Image %>"
              line-clamp-length="3"
            >
            </bsk-inline-offer-card>
            <% Next %>
          </div>
        </div>
      </section>
      <!-- end: offers inline -->
      <hr />
      <% End If %>
      <% If _cogCmsOffers.Any() %>
      <!-- start: offers -->
      <section class="section d-none">
        <div class="container">
          <div class="row">
            <div class="col-12">
              <h2 class="mb-3">Offers</h2>
            </div>
          </div>
          <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4">
            <% For each offer In _cogCmsOffers %>
            <bsk-offer-card img-src="/img/kona.jpeg" title="Hyundai Motability Offer"
              offer-url="/offers/hyundai-motability-offer"
              offer-text="0% APR for first 3 months finance. Terms & conditions apply." offer-price="£199PM"
              button-text="View Offer"></bsk-offer-card>
            <% Next %>
          </div>
        </div>
      </section>
      <!-- end: offers -->
      <% End If %>
    </main>
    <!--#include file="/inc/components/footer.aspx" -->
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>