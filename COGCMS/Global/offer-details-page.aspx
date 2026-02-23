<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<%
  ' Template file used to display offer details from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Offers.CogCmsOffer.html '
  ' Example usage: '
%>
<script runat="server">
  ReadOnly _cogCmsOfferDetails As CogCmsOffer = CmsOffersService.GetOffer()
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
    <title><%=_cogCmsOfferDetails.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsOfferDetails.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsOfferDetails.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsOfferDetails.SeoInformation.CanonicalLink + """ />") %>
        <% End If  %>
        <!-- Open Graph meta tags -->
        <meta property="og:site_name"
            content="<%=Website_Name.Text%>" />
        <meta property="og:type"
            content="article" />
        <meta property="og:locale"
            content="en_GB" />
        <meta property="og:title"
            content="<%=_cogCmsOfferDetails.SeoInformation.MetaTitle %>" />
        <meta property="og:description"
            content="<%=_cogCmsOfferDetails.SeoInformation.MetaDescription %>" />
        <!-- /Open Graph meta tags -->
        <script>
      window.dataLayer = window.dataLayer || [];
      window.dataLayer.push({
        'pageType': 'Offer details page - <%=_cogCmsOfferDetails.Title.Replace("'","\'") %>'
      });

      window.bsk = {pageType: 'Offer Details'}
    </script>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <bsk-page-hero title="<%=_cogCmsOfferDetails.Title%>">
                <% If _cogCmsOfferDetails.Price > 0 %>
                <!-- start: offer price -->
                <p class="offer-details__price mb-2"
                    slot="body-copy-one">
                    From £<%=FormatNumber(_cogCmsOfferDetails.Price)%>
                    <% If _cogCmsOfferDetails.IsMonthlyPrice %>
                    per month
                    <% End If %>
                    <% If _cogCmsOfferDetails.IsPlusVat %>
                    +VAT
                    <% End If %>
                </p>
                <!-- end: offer price -->
                <% End If %>
                <% If _cogCmsOfferDetails.Saving > 0 %>
                <!-- start: offer saving -->
                <p class="offer-details__saving"
                    slot="body-copy-two">
                    Saving £<%=FormatNumber(_cogCmsOfferDetails.Saving)%>
                </p>
                <!-- end: offer saving -->
                <% End If %>
            </bsk-page-hero>
            <!-- start: offer content -->
            <section class="section">
                <div class="container">
                    <div class="row">
                        <div class="col-12">
                            <!-- start: offer grid -->
                            <% modifyAndRenderGrid(_cogCmsOfferDetails.Grid) %>
                            <!-- end: offer grid -->
                            <!-- start: offer cta -->
                            <bsk-enquiry-cta href="/contact-us/"
                                css-class="btn btn-primary"
                                btn-text="Enquire now"
                                page-tags="<%=_cogCmsOfferDetails.TagsAsString%>"
                                page-interest="<%=_cogCmsOfferDetails.Title.Replace(" ","%20")%>">
                            </bsk-enquiry-cta>
                            <!-- end: offer cta -->
                            <!-- start: offer terms -->
                            <p class="offer-details_terms"><strong>Terms and conditions:</strong> <br /><small><%=_cogCmsOfferDetails.Terms%></small></p>
                            <!-- end: offer terms -->
                        </div>
                    </div>
                </div><!-- Container End -->
            </section>
            <!-- end: offer content -->
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>