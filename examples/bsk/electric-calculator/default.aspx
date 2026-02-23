<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
    ReadOnly _cogCmsOffersSection As CogCmsOffersSection = CmsOffersService.GetOffersSection()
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
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <section class="container-fluid px-0">
                <div class="px-4 py-4 mb-2 mb-md-5 text-center bg-dark text-white">
                    <h1 class="display-5 fw-bold mb-3">BSK Electric Calculator</h1>
                    <div class="col-lg-6 mx-auto">
                        <p class="lead mb-4">Bluesky Elements demo page Electric Calculator component.</p>
                    </div>
                </div>
            </section>
            <section class="container-xxl py-5">
                <bsk-electric-calculator>
                    <div slot="general">
                        <h3>Find out if an electric car is right for you</h3>
                        <h5 class="fw-normal">Check if an electric car could be suitable for you by filling out our quick and simple calculator below</h5>
                    </div>
                    <div slot="step1">
                        <p>step 1 content</p>
                    </div>
                    <div slot="step2">
                        <p>step 2 content</p>
                    </div>
                    <div slot="step3">
                        <p>step 3 content</p>
                    </div>
                    <div slot="step4">
                        <p>step 4 content</p>
                    </div>
                </bsk-electric-calculator>
            </section>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>