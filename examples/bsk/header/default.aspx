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
      pageType: 'Offers'
    }
  </script>
</head>

<body v-cloak
    class="page"
    style="min-height: 200vh;">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <section class="container-fluid px-0">
            <div class="px-4 py-4 mb-0 text-center bg-dark text-white">
                <h1 class="display-5 fw-bold mb-3">Header Component Variations</h1>
                <div class="col-lg-6 mx-auto">
                    <p class="lead mb-4">Bluesky Elements demo page header + sub-components.</p>
                </div>
            </div>
        </section>
        <div class="container-xxl mt-5 py-2 bg-light">
            <h3 class="fs-4 my-3 text-primary text-center">Default with top nav</h3>
        </div>
        <!-- default with top nav -->
        <header class="">
            <bsk-header-top>
                <span slot="left-nav">
                    <!--#include file="/inc/components/header-socials.aspx" -->
                </span>
                <span slot="right-nav"
                    class="ms-auto">
                    <ul class="nav text-white">
                        <li class="nav-item me-4">
                            <a href="/"
                                class="text-decoration-none text-white">Latest News</a>
                        </li>
                        <li class="nav-item me-4">
                            <a href="/"
                                class="text-decoration-none text-white">Careers</a>
                        </li>
                        <li class="nav-item me-0">
                            <a href="/"
                                class="text-decoration-none text-white">Contact Us</a>
                        </li>
                    </ul>
                </span>
            </bsk-header-top>
            <bsk-header hamburger="spin"
                expand="navbar-expand-xl"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
                img-width="183"
                img-height="40">
                <span slot="shortlist">
                    <bsk-shortlist-global-heart child-class="text-dark"></bsk-shortlist-global-heart>
                </span>
                <span slot="nav"
                    class="ms-auto">
                    <!--#include file="/examples/bsk/header/dummy-nav.aspx" -->
                </span>
            </bsk-header>
        </header>
        <div class="container-xxl mt-5 py-2 bg-light">
            <h3 class="fs-4 my-3 text-primary text-center">Default with dropdowns</h3>
        </div>
        <!-- default -->
        <bsk-header hamburger="spin"
            expand="navbar-expand-xl"
            img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
            img-width="183"
            img-height="40">
            <span slot="shortlist">
                <bsk-shortlist-global-heart child-class="text-dark"></bsk-shortlist-global-heart>
            </span>
            <span slot="nav"
                class="ms-auto">
                <!--#include file="/examples/bsk/header/dummy-nav.aspx" -->
            </span>
        </bsk-header>
        <div class="container-xxl mt-5 py-2 bg-light">
            <h3 class="fs-4 my-3 text-primary text-center">Default with mega menu</h3>
        </div>
        <!-- default with mega menu -->
        <bsk-header hamburger="spin"
            expand="navbar-expand-xl"
            img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
            img-width="183"
            img-height="40">
            <span slot="shortlist">
                <bsk-shortlist-global-heart child-class="text-dark"></bsk-shortlist-global-heart>
            </span>
            <span slot="nav"
                class="ms-auto">
                <bsk-mega-menu>
                    <span slot="mega-nav">
                        <!--#include file="/examples/bsk/header/dummy-nav.aspx" -->
                    </span>
                </bsk-mega-menu>
            </span>
        </bsk-header>
        <div class="container-xxl mt-5 py-2 bg-light">
            <h3 class="fs-4 my-3 text-primary text-center">Centred</h3>
        </div>
        <!-- centred -->
        <bsk-header is="centre"
            hamburger="spin"
            expand="navbar-expand-xl"
            img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
            img-width="183"
            img-height="40">
            <!-- left (smaller) nav -->
            <span slot="left-nav">
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <a class="nav-link"
                            href="/">Homepage</a>
                    </li>
                    <li class="nav-item"><a class="nav-link"
                            href="/find-us/">Find Us</a></li>
                    <li class="nav-item"><a class="nav-link"
                            href="/contact-us/">Contact Us</a></li>
                </ul>
            </span>
            <!-- Right (main) Nav -->
            <span slot="nav"
                class="">
                <ul class="navbar-nav justify-content-start justify-content-center w-100">
                    <li class="nav-item">
                        <a class="nav-link"
                            href="/">Homepage</a>
                    </li>
                    <li class="nav-item"><a class="nav-link"
                            href="/find-us/">Find Us</a></li>
                    <li class="nav-item"><a class="nav-link"
                            href="/contact-us/">Contact Us</a></li>
                    <!-- Show These on Mob Only :START -->
                    <li class="nav-item d-xl-none">
                        <a class="nav-link"
                            href="/">Homepage</a>
                    </li>
                    <li class="nav-item d-xl-none"><a class="nav-link"
                            href="/find-us/">Find Us</a></li>
                    <li class="nav-item d-xl-none"><a class="nav-link"
                            href="/contact-us/">Contact Us</a></li>
                    <!-- Show These on Mob Only :END -->
                    <!-- <li class="nav-item d-flex align-items-center">
                    <bsk-shortlist-global-heart child-class="text-dark"></bsk-shortlist-global-heart>
                </li> -->
                </ul>
            </span>
        </bsk-header>
        <div class="container-xxl mt-5 py-2 bg-light">
            <h3 class="fs-4 my-3 text-primary text-center">mega menu</h3>
        </div>
        <!-- mega menu -->
        <bsk-header hamburger="spin"
            expand="test"
            is="mega-menu"
            img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
            img-width="183"
            img-height="40">
            <span slot="left-nav">
                <ul class="navbar-nav flex-row gap-4 d-none d-lg-flex">
                    <li class="nav-item">
                        <a class="nav-link"
                            href="/">Homepage</a>
                    </li>
                    <li class="nav-item"><a class="nav-link"
                            href="/find-us/">Find Us</a></li>
                    <li class="nav-item"><a class="nav-link"
                            href="/contact-us/">Contact Us</a></li>
                </ul>
            </span>
            <span slot="nav"
                class="ms-auto">
                <!--#include file="/examples/bsk/header/dummy-nav.aspx" -->
            </span>
        </bsk-header>
        <div class="container-xxl mt-5 py-2 bg-light">
            <h3 class="fs-4 my-3 text-primary text-center">Offcanvas Menu Left</h3>
        </div>
        <!-- offcanvas menu left -->
        <bsk-header hamburger="spin"
            expand="test"
            is="mega-menu"
            offcanvas="main-navigation"
            img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
            img-width="183"
            img-height="40">
            <span slot="left-nav">
                <ul class="navbar-nav flex-row gap-4 d-none d-lg-flex">
                    <li class="nav-item">
                        <a class="nav-link"
                            href="/">Homepage</a>
                    </li>
                    <li class="nav-item"><a class="nav-link"
                            href="/find-us/">Find Us</a></li>
                    <li class="nav-item"><a class="nav-link"
                            href="/contact-us/">Contact Us</a></li>
                </ul>
            </span>
            <bsk-offcanvas-menu position="left">
                <span slot="nav">
                    <!--#include file="/examples/bsk/header/dummy-nav.aspx" -->
                </span>
            </bsk-offcanvas-menu>
        </bsk-header>
        <div class="container-xxl mt-5 py-2 bg-light">
            <h3 class="fs-4 my-3 text-primary text-center">Offcanvas Menu Right</h3>
        </div>
        <!-- offcanvas menu right -->
        <bsk-header hamburger="spin"
            expand="test"
            is="mega-menu"
            offcanvas="other-nav"
            img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
            img-width="183"
            img-height="40">
            <span slot="left-nav">
                <ul class="navbar-nav flex-row gap-4 d-none d-lg-flex">
                    <li class="nav-item">
                        <a class="nav-link"
                            href="/">Homepage</a>
                    </li>
                    <li class="nav-item"><a class="nav-link"
                            href="/find-us/">Find Us</a></li>
                    <li class="nav-item"><a class="nav-link"
                            href="/contact-us/">Contact Us</a></li>
                </ul>
            </span>
            <bsk-offcanvas-menu position="right"
                target-id="other-nav">
                <span slot="nav">
                    <!--#include file="/examples/bsk/header/dummy-nav.aspx" -->
                </span>
            </bsk-offcanvas-menu>
        </bsk-header>
        <div class="container-xxl mt-5 py-2 bg-light">
            <h3 class="fs-4 my-3 text-primary text-center">Centred with offcanvas menu</h3>
        </div>
        <!--#include file="./days.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>