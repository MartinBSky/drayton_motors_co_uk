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
            <div class="px-4 py-4 mb-2 mb-md-5 text-center bg-dark text-white">
                <h1 class="display-5 fw-bold mb-3">BSK Gallery Components</h1>
                <div class="col-lg-6 mx-auto">
                    <p class="lead mb-4">Bluesky Elements demo page gallery component variations.</p>
                </div>
            </div>
        </section>
        <main class="main"
            id="main">
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">default</h3>
            </div>
            <section class="container-xxl px-0 px-lg-8 py-4">
                <div class="row">
                    <div class="col-12">
                        <bsk-accordion-group>
                            <span slot="accordion-items">
                                <bsk-accordion-item title="Accordion One"
                                    show="true">
                                    <span slot="content">Hello Hello Hello</span>
                                </bsk-accordion-item>
                                <bsk-accordion-item title="Accordion Two">
                                    <span slot="content">Goodbye Goodbye</span>
                                </bsk-accordion-item>
                                <bsk-accordion-item title="Accordion Three">
                                    <span slot="content">Again Again Again</span>
                                </bsk-accordion-item>
                            </span>
                        </bsk-accordion-group>
                    </div>
                </div>
            </section>
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">flush</h3>
            </div>
            <section class="container-xxl px-0 px-lg-8 py-4">
                <div class="row">
                    <div class="col-12">
                        <bsk-accordion-group flush="true">
                            <span slot="accordion-items">
                                <bsk-accordion-item title="Accordion One"
                                    show="true">
                                    <span slot="content">Hello Hello Hello</span>
                                </bsk-accordion-item>
                                <bsk-accordion-item title="Accordion Two">
                                    <span slot="content">Goodbye Goodbye</span>
                                </bsk-accordion-item>
                                <bsk-accordion-item title="Accordion Three">
                                    <span slot="content">Again Again Again</span>
                                </bsk-accordion-item>
                            </span>
                        </bsk-accordion-group>
                    </div>
                </div>
            </section>
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Always Open</h3>
            </div>
            <section class="container-xxl px-0 px-lg-8 py-4">
                <div class="row">
                    <div class="col-12">
                        <bsk-accordion-group always-open="true">
                            <span slot="accordion-items">
                                <bsk-accordion-item title="Accordion One"
                                    show="true">
                                    <span slot="content">Hello Hello Hello</span>
                                </bsk-accordion-item>
                                <bsk-accordion-item title="Accordion Two">
                                    <span slot="content">Goodbye Goodbye</span>
                                </bsk-accordion-item>
                                <bsk-accordion-item title="Accordion Three">
                                    <span slot="content">Again Again Again</span>
                                </bsk-accordion-item>
                            </span>
                        </bsk-accordion-group>
                    </div>
                </div>
            </section>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>