<a class="skippy visually-hidden visually-hidden-focusable" href="#main"><span class="skippy__text">Skip to main content</span></a>

<!--#include file="/inc/tracking/tracking-body.aspx" -->

<header class="shadow-sm header header_theme_default">

  <div class="navbar navbar-light navbar-expand-lg navbar-top bg-light py-lg-2 d-none d-lg-block small">
    <div class="container-xxl">
      <div class="d-lg-flex justify-content-between align-items-center w-100">
        <ul class="nav">
          <li class="nav-item me-4">Call Us: <strong><COG:COGDealerRepeater_V1 ID="DealerHeaderTel" runat="server" DealerID="8685" Template="/COGTemplates/Dealer/DealerTelephone.ascx" LoadOnPostBack="True" /></strong></li>

        </ul>
        <ul class="nav ms-a">
          <li class="nav-item"><a class="nav-link" href="#">Facebook</a></li>
          <li class="nav-item"><a class="nav-link" href="#">Twitter</a></li>
          <li class="nav-item"><a class="nav-link" href="#">LinkedIn</a></li>
          <li class="nav-item"><a class="nav-link" href="#">YouTube</a></li>
        </ul>
      </div>
    </div>
  </div>

  <div class="navbar navbar-light navbar--header-main py-lg-3 navbar-expand-xl">
    <div class="container-xxl">
      <a class="navbar-brand" href="/" aria-label="<%=Website_Name.Text %>"><img src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png" width="183" height="40" alt="<%=Website_Name.Text%>" />
      </a>
      <bsk-shortlist-global-heart child-class="text-dark"></bsk-shortlist-global-heart>
      <!-- <a href="/shortlist/" style="text-decoration: none" v-scope="GlobalHeart({childClass : 'text-secondary'})"></a> -->
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navBar" aria-controls="navBar" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>
      <nav class="collapse navbar-collapse" id="navBar">
        <!--#include file="/inc/components/nav.aspx" -->
      </nav>
    </div>
  </div>

</header>
