<a class="skippy visually-hidden visually-hidden-focusable" href="#main"><span class="skippy__text">Skip to main content</span></a>

<!--#include file="/inc/tracking/tracking-body.aspx" -->
<!--#include file="/inc/modules/cookies/cookie-compliance.aspx" -->

<header class="header page__header">

  <div class="header__main">
    <div class="container">
      <div class="row">
        <a class="header__logo" href="/" title="#sitename#">
          <img src="/assets/img/header/logo.png" width="200" height="57" alt="#sitename#">
        </a>
          
        <p class="header__tel">
          Call Us: <strong><COG:COGDealerRepeater_V1 ID="DealerHeaderTel" runat="server" DealerID="710710" Template="/COGTemplates/Dealer/DealerTelephone.ascx" LoadOnPostBack="True" /></strong>	
        </p>

        <p class="header__livechat">
          <COG:COGDealerRepeater_V1 ID="DealerHeaderLiveChat" runat="server" DealerID="710710" Template="/COGTemplates/Dealer/LiveChat.ascx" LoadOnPostBack="True" />
        </p>
      </div>
    </div>
  </div>

  <div class="header__navigation">
    <div class="container">
      <!--#include file="/inc/components/nav.aspx" -->
    </div>
  </div>

</header>