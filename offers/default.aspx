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
  </script>
</head>
<body class="page page_offers-results">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <%
      ' Get offer count '
      Dim offerCount As Integer
      For each offer In _cogCmsOffersSection.Offers
        offerCount += 1
      Next 
    %>

		<!--#include file="/inc/components/header.aspx" -->
        
        <main class="main page__main" id="main">         
            
          <!-- start: page content -->
          <section class="section">
            <div class="container">

              <div class="row">
                <div class="col-12">
                  <h1><%=_cogCmsOffersSection.Title %> </h1>
                  <%=_cogCmsOffersSection.Body %>
                </div><!-- Col End -->
              </div><!-- Row End -->

              <!-- start: offer filters -->
              <div class="row">
                <div class="col-12">
                  <div class="form-field">
                    <% Dim filterRequest = Request.QueryString("filter") %>
                    <label for="offers-category">Browse by category:</label>
                    <select id="offers-category" class="input input--full-width js-dd-reload-on-change">
                      <option value="/offers/">All offers</option>
                      <option value="/offers/?filter=option 1" <% If filterRequest = "option 1" Then %>  selected="selected" <%End If %>>Filter option 1</option>
                      <option value="/offers/?filter=option 2" <% If filterRequest = "option 2" Then %>  selected="selected" <%End If %>>Filter option 2</option>
                    </select>
                  </div>
                </div>
              </div>
              <!-- end: offer filters -->

              <div class="row">
                <div class="col-12">
                  <h3>
                    We have <strong><%=offerCount%></strong> offers available 
                    <% If Request.QueryString("filter") <> "" Then %>
                    that match your search category
                    <% End If %>
                  </h3>
                </div>
              </div>

              <% If _cogCmsOffersSection.Offers.Any() Then %>
              <div class="row">

                <% For each offer In _cogCmsOffersSection.Offers %>
                  <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
                <% Next %>

              </div>

              <% Else %>
              <div class="row">
                <div class="col-12">
                  <p>Sorry, we do not have any offers available<% If Request.QueryString("filter") <> "" Then %> that match your search category<% End If %>.</p>
                </div>
              </div>
              <% End If %>

            </div>
          </section>
          <!-- end: page content -->

          <hr />

          <% If _cogCmsInlineOffers.Any() %>
          <!-- start: offers inline -->
          <section class="section">
            <div class="container">
              <div class="row">

                <div class="col-12">
                  <h2>Inline offers</h2>
                </div>

                <% For each offer In _cogCmsInlineOffers %>
                  <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
                <% Next %>

              </div>
            </div>
          </section>
          <!-- end: offers inline -->
          <% End If %>

          <hr />

          <% If _cogCmsOffers.Any() %>
          <!-- start: offers -->
          <section class="section">
            <div class="container">
              <div class="row">

                <div class="col-12">
                  <h2>Offers</h2>
                </div>

                <% For each offer In _cogCmsOffers %>
                  <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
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
