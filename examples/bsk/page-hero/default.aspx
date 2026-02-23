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
        <!--#include file="/inc/components/header.aspx" -->
        <section class="container-fluid px-0">
            <div class="px-4 py-4 mb-2 mb-md-5 text-center bg-dark text-white">
                <h1 class="display-5 fw-bold mb-3">Page Hero Components</h1>
                <div class="col-lg-6 mx-auto">
                    <p class="lead mb-4">Bluesky Elements page hero components.</p>
                </div>
            </div>
        </section>
        <main class="main"
            id="main">
            <!-- Page Hero BG Image Default : START -->
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Page Hero BG Image Default</h3>
            </div>
            <bsk-page-hero-img title="CONTACT US"
                body-text="We offer a range of insurance products, all of which have been designed to provide you with quality service and support if you’re in an accident or if your vehicle is stolen."
                img-src="https://cogcms.co.uk/media/yvlj4qxk/road-bg.jpg"
                class="d-block">
            </bsk-page-hero-img>
            <!-- Page Hero BG Image Default : END -->
            <!-- Page Hero BG Image Fixed : START -->
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Page Hero BG Image Fixed</h3>
            </div>
            <bsk-page-hero-img title="CONTACT US"
                is="fixed"
                body-text="We offer a range of insurance products, all of which have been designed to provide you with quality service and support if you’re in an accident or if your vehicle is stolen."
                img-src="https://cogcms.co.uk/media/yvlj4qxk/road-bg.jpg"
                class="d-block">
            </bsk-page-hero-img>
            <!-- Page Hero BG Image Fixed : END -->
            <!-- Page Hero BG Image Large : START -->
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Page Hero BG Image Large</h3>
            </div>
            <bsk-page-hero-img is="lg"
                title="Insurance"
                body-text="All our staff are given first class training and resources to ensure that we provide customers with an exceptional experience, whether you are buying a car, having a service, looking for parts and accessories or using our manufacturer approved body shops."
                img-src="https://cogcms.co.uk/media/h0ibudi2/tyre-bg.jpg"
                hero-height="50vh"
                class="d-block">
            </bsk-page-hero-img>
            <!--  Page Hero BG Image Large : END -->
            <!-- Page Hero BG Custom Background : START -->
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Page Hero BG Custom Background</h3>
            </div>
            <bsk-page-hero-img title="Insurance"
                body-text="All our staff are given first class training and resources to ensure that we provide customers with an exceptional experience, whether you are buying a car, having a service, looking for parts and accessories or using our manufacturer approved body shops."
                background="bg-primary">
            </bsk-page-hero-img>
            <!--  Page Hero BG Custom Background : END -->
            <!-- Page Hero BG Default Background : START -->
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Page Hero BG Default Background</h3>
            </div>
            <bsk-page-hero-img title="Insurance"
                body-text="All our staff are given first class training and resources to ensure that we provide customers with an exceptional experience, whether you are buying a car, having a service, looking for parts and accessories or using our manufacturer approved body shops.">
            </bsk-page-hero-img>
            <!--  Page Hero BG Default Background : END -->
            <!-- Page Hero Default : START -->
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Page Hero Default</h3>
            </div>
            <bsk-page-hero title="Page Hero">
                <span slot="body-copy-one">
                    <p>Lorem, ipsum dolor sit amet consectetur adipisicing elit. Fuga porro iusto esse quasi nulla,
                        culpa sed magni atque accusantium ea amet enim. Similique eum molestias numquam! Ipsam quae
                        aliquid ut.</p>
                </span>
                <span slot="body-copy-two">
                    We have <strong class="text-primary">3</strong> offers available
                    that match your search category
                </span>
            </bsk-page-hero>
            <!-- Page Hero Default : END -->
            <!-- Page Hero with Image : START -->
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Page Hero with Image</h3>
            </div>
            <bsk-page-hero is="image"
                title="Our reviews"
                img-src="https://cogcms.co.uk/media/53rpcn33/reviews-hero.png"
                alt-text="mobile phone with chat app open and speech bubbles coming out, each with a review">
                <span slot="body-copy-one">
                    Lorem, ipsum dolor sit amet consectetur adipisicing elit. Fuga porro iusto esse quasi nulla, culpa
                    sed magni atque accusantium ea amet enim. Similique eum molestias numquam! Ipsam quae aliquid ut.
                </span>
            </bsk-page-hero>
            <!-- Page Hero with Image : END -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>