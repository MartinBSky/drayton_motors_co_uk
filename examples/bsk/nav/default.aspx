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
<body v-cloak class="page" style="min-height: 200vh;">

  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <section class="container-fluid px-0">
      <div class="px-4 py-4 mb-0 text-center bg-dark text-white">
        <h1 class="display-5 fw-bold mb-3">Nav Component Variations</h1>
        <div class="col-lg-6 mx-auto">
          <p class="lead mb-4">
            Bluesky Elements demo page header + sub-components.
          </p>
        </div>
      </div>
    </section>

    <div class="container-xxl">
      <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">
        default horizontal
      </h3>
    </div>

    <!-- default -->
    <bsk-header
      hamburger="spin"
      expand="navbar-expand-xl"
      img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
      img-width="183"
      img-height="40"
    >
      <span slot="shortlist">
        <bsk-shortlist-global-heart
          child-class="text-dark"
        ></bsk-shortlist-global-heart>
      </span>
      <span slot="nav" class="ms-auto">
        <!--#include file="./navs/horizontal.aspx" -->
      </span>
    </bsk-header>

    <div class="container-xxl">
      <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">
        horizontal - nested items overlay
      </h3>
    </div>

    <!-- overlay -->
    <bsk-header
      hamburger="spin"
      expand="navbar-expand-xl"
      img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
      img-width="183"
      img-height="40"
    >
      <span slot="shortlist">
        <bsk-shortlist-global-heart
          child-class="text-dark"
        ></bsk-shortlist-global-heart>
      </span>
      <span slot="nav" class="ms-auto">
        <!--#include file="./navs/horizontal-overlay.aspx" -->
      </span>
    </bsk-header>

    <div class="container-xxl">
      <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">
        horizontal - inc mega menu
      </h3>
    </div>
    <!-- horizontal - mega menu -->
    <bsk-header
      hamburger="spin"
      expand="navbar-expand-xl"
      img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
      img-width="183"
      img-height="40"
    >
      <span slot="shortlist">
        <bsk-shortlist-global-heart
          child-class="text-dark"
        ></bsk-shortlist-global-heart>
      </span>
      <span slot="nav" class="ms-auto">
        <!--#include file="./navs/horizontal-mega-menu.aspx" -->
      </span>
    </bsk-header>

    <div class="container-xxl">
      <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">
        vertical - offcanvas
      </h3>
    </div>

    <!-- offcanvas menu -->
    <bsk-header
      hamburger="spin"
      expand="test"
      is="mega-menu"
      offcanvas="main-navigation"
      img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
      img-width="183"
      img-height="40"
    >
      <span slot="left-nav">
        <ul class="navbar-nav flex-row gap-4 d-none d-lg-flex">
          <li class="nav-item">
            <a class="nav-link" href="/">Homepage</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="/find-us/">Find Us</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="/contact-us/">Contact Us</a>
          </li>
        </ul>
      </span>

      <div
        class="offcanvas offcanvas-top"
        tabindex="-1"
        id="main-navigation"
        aria-labelledby="main-navigationLabel"
      >
        <div class="offcanvas-header">
          <h5 id="main-navigationLabel">Offcanvas top</h5>
          <button
            type="button"
            class="btn-close text-reset"
            data-bs-dismiss="offcanvas"
            aria-label="Close"
          ></button>
        </div>
        <div class="offcanvas-body">
          <!--#include file="./navs/vertical-mega-menu.aspx" -->
        </div>
      </div>
    </bsk-header>

    <!-- mega menu -->
    <bsk-header
      hamburger="spin"
      expand="test"
      is="mega-menu"
      img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
      img-width="183"
      img-height="40"
    >
      <span slot="left-nav">
        <ul class="navbar-nav flex-row gap-4 d-none d-lg-flex">
          <li class="nav-item">
            <a class="nav-link" href="/">Homepage</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="/find-us/">Find Us</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="/contact-us/">Contact Us</a>
          </li>
        </ul>
      </span>
      <span slot="nav" class="ms-auto">
        <!--#include file="./navs/horizontal-mega-menu.aspx" -->
      </span>
    </bsk-header>


    <hr>



  <div class="container-xxl">
    <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Centred</h3>
</div>


<!-- centred -->
<bsk-header is="centre-with-burger" hamburger="spin" offcanvas="header-navigation"
    img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png" img-width="183" img-height="40">

    <span slot="left-nav">
        <!--#include file="./small-nav-desktop-left.aspx" -->
    </span>
    <span slot="nav" class="d-flex gap-3">
        <!--#include file="./small-nav-desktop-right.aspx" -->
    </span>

    <!-- Main Offcanvas Nav : START -->
    <div class="offcanvas offcanvas-start" tabindex="-1" id="header-navigation" aria-labelledby="header-navigationLabel">
        <div class="offcanvas-header">
            <h5 id="header-navigationLabel">Offcanvas left</h5>
            <button type="button" class="btn-close text-reset" data-bs-dismiss="offcanvas" aria-label="Close"></button>
        </div>
        <div class="offcanvas-body">
              <!--#include file="./navs/sm4c.aspx" -->
        </div>
    </div>
    <!-- Main Offcanvas Nav : END -->

</bsk-header>

  </form>


  <!--#include file="/inc/foot/foot.aspx" -->
</body>
</html>