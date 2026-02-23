<a class="skippy visually-hidden visually-hidden-focusable" href="#main"><span class="skippy__text">Skip to main
    content</span></a>
<!--#include file="/inc/tracking/tracking-body.aspx" -->
<header class="shadow-sm header header_theme_default">
  <bsk-header-top>
    <span slot="left-nav">
      <bsk-header-top-socials facebook="https://www.facebook.com/BlueskyInteractive"
        twitter="https://twitter.com/Bluesky_Int" instagram="https://www.instagram.com/blueskyinteractive/">
      </bsk-header-top-socials>
    </span>
    <span slot="right-nav" class="ms-auto">
      <ul class="nav text-white">
        <li class="nav-item me-4">
          <a href="/" class="text-decoration-none text-white">Latest News</a>
        </li>
        <li class="nav-item me-4">
          <a href="/" class="text-decoration-none text-white">Careers</a>
        </li>
        <li class="nav-item me-4">
          <a href="/" class="text-decoration-none text-white">Contact Us</a>
        </li>
        <li class="nav-item me-0 flex-c">
          <bsk-dealer-finder-toggler text="Dealer Finder"></bsk-dealer-finder-toggler>
        </li>
      </ul>
    </span>
  </bsk-header-top>
  <bsk-header hamburger="spin" expand="navbar-expand-xl"
    img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png" img-width="183" img-height="40">
    <span slot="shortlist" class="flex-c gap-2">
      <bsk-shortlist-global-heart child-class="text-dark"></bsk-shortlist-global-heart>
      <bsk-dealer-finder-toggler icon-class="text-primary"></bsk-dealer-finder-toggler>
    </span>
    <span slot="nav" class="ms-auto">
      <!--#include file="/inc/components/nav.aspx" -->
    </span>
  </bsk-header>
  <%-- Dealer Finder One Grid --%>
  <%--
  <bsk-dealer-finder offset-top="15vh" offset-top-mob="7vh" row-cols="row-cols-3 row-cols-xl-auto">
    <div slot="dealerships">
        <bsk-remove-repeater-div class="row">
          <COG:COGDealerRepeater_V2 ID="FindUsRepeater2" runat="server" Template="/COGTemplates/Dealer/DealerFinder.ascx"
          OrderByField="GenericHTML14" DealersToInclude="8685,8719,8720,8761" />
        </bsk-remove-repeater-div>
    </div>
  </bsk-dealer-finder>
  --%>
  <%-- Dealer Finder with Tabs --%>
  <bsk-dealer-finder tabs="ford,peugeot,fiat,ineos,hiq,nissan" offset-top="15vh" offset-top-mob="7vh"
    row-cols="row-cols-3 row-cols-xl-auto">
    <div slot="ford">
      <bsk-remove-repeater-div class="row">
        <COG:COGDealerRepeater_V2 ID="FindUsRepeater2" runat="server" Template="/COGTemplates/Dealer/DealerFinder.ascx"
          OrderByField="GenericHTML14" DealersToInclude="8685,8719,8720,8761" />
      </bsk-remove-repeater-div>
    </div>
    <div slot="peugeot">
      <bsk-remove-repeater-div class="row">
        <COG:COGDealerRepeater_V2 ID="FindUsRepeater3" runat="server" Template="/COGTemplates/Dealer/DealerFinder.ascx"
          DealersToInclude="8685,8719,8720,8761" />
      </bsk-remove-repeater-div>
    </div>
    <div slot="fiat">
      <bsk-remove-repeater-div class="row">
        <COG:COGDealerRepeater_V2 ID="FindUsRepeater4" runat="server" Template="/COGTemplates/Dealer/DealerFinder.ascx"
          DealersToInclude="8685,8719,8720,8761" />
      </bsk-remove-repeater-div>
    </div>
    <div slot="ineos">
      <bsk-remove-repeater-div class="row">
        <COG:COGDealerRepeater_V2 ID="FindUsRepeater5" runat="server" Template="/COGTemplates/Dealer/DealerFinder.ascx"
          DealersToInclude="8685,8719,8720,8761" />
      </bsk-remove-repeater-div>
    </div>
    <div slot="hiq">
      <bsk-remove-repeater-div class="row">
        <COG:COGDealerRepeater_V2 ID="FindUsRepeater6" runat="server" Template="/COGTemplates/Dealer/DealerFinder.ascx"
          DealersToInclude="8685,8719,8720,8761" />
      </bsk-remove-repeater-div>
    </div>
    <div slot="nissan">
      <bsk-remove-repeater-div class="row">
        <COG:COGDealerRepeater_V2 ID="FindUsRepeater7" runat="server" Template="/COGTemplates/Dealer/DealerFinder.ascx"
          DealersToInclude="8685,8719,8720,8761" />
      </bsk-remove-repeater-div>
    </div>
  </bsk-dealer-finder>
</header>