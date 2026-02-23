---
{
title : "Offers",
dealers : [124, 032, 0001],
newProp : "Hello from the template"
}
---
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
    class="no-js"><!--<![endif]-->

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
        <link rel="stylesheet"
            href="/css/franchises/${data.global.franchise}.css">
    </asp:PlaceHolder>
    <script>
    window.dataLayer.push({
      'pageType': '<%=_cogCmsOffersSection.Title%>'
    });

    window.bsk = {pageType: '<%=_cogCmsOffersSection.Title%>'}
  </script>
</head>

<body v-cloak
    class="page ${data.global.franchise}">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <%
      ' Get offer count '
      Dim offerCount As Integer
      For each offer In _cogCmsOffersSection.Offers
        offerCount += 1
      Next
    %>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <!-- start: page content -->
            <section class="section">
                <div class="container">
                    <h1><%=_cogCmsOffersSection.Title %> </h1>
                    <%=_cogCmsOffersSection.Body %>
                    <div class="row">
                        <div class="col-12 md-5">
                            <p>
                                We have <strong><%=offerCount%></strong> offers available
                                <% If Request.QueryString("filter") <> "" Then %>
                                that match your search category
                                <% End If %>
                            </p>
                        </div>
                        <div class="col-12 col-md-4 col-lg-3 mb-3">
                            <div class="card">
                                <div class="card-header">
                                    <h2 class="card-title h5">Filter Offers</h2>
                                </div>
                                <div class="card-body">
                                    <%
                        Dim filterOptions As String() = {"Option 1", "Option 2", "Option 3", "Different To Group"}
                        Session("filterOptions") = filterOptions
                      %>
                                    <!--#include file="/inc/modules/offers/filter-offers.aspx" -->
                                    <% Session.Remove("filterOptions") %>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 col-md-8 col-lg-9">
                            <div class="row">
                                <% If _cogCmsOffersSection.Offers.Any() Then %>
                                <% For each offer In _cogCmsOffersSection.Offers %>
                                <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
                                <% Next %>
                                <% Else %>
                                <div class="col-12">
                                    <p>Sorry, we do not have any offers available<% If Request.QueryString("filter") <> "" Then %> that match your search category<% End If %>.</p>
                                </div>
                                <% End If %>
                            </div>
                        </div>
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
            <hr />
            <% End If %>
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
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>