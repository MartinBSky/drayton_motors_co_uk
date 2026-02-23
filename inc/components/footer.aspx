<script runat="server">
  ReadOnly _cogCmsfooterTermsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerTerms")
  ReadOnly _cogCmsfooterLinksPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerLinks")
  ReadOnly _cogCmsfooterCompanyDetailsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerCompanyDetails")
</script>

<footer class="footer page__footer">

  <!-- start: footer links -->
  <div class="footer__links">

    <div class="container">

      <div class="row">

        <div class="col-12 col-md-6 col-lg-3">

          <h4 class="footer__heading">Brands</h4>

          <ul>
            <COG:COGDynamicManufacturerMenu_v1 ID="COGDynamicManufacturerMenu_V1" runat="server" TargetPage="used-car-results.aspx" ShowCount="True"  />
          </ul>

        </div>

        <div class="col-12 col-md-6 col-lg-3">

          <h4 class="footer__heading">Popular Models</h4>

          <ul>
            <COG:COGDynamicModelMenu_v1 ID="COGDynamicModelMenu_V1" runat="server" TargetPage="used-car-results.aspx" ShowCount="True"  />
          </ul>

        </div>

        <div class="col-12 col-md-6 col-lg-3">

          <h4 class="footer__heading">Useful Links</h4>

          <%=_cogCmsfooterLinksPanel.Grid %>

        </div>

        <div class="col-12 col-md-6 col-lg-3">

          <h4 class="footer__heading">Locations</h4>

          <ul>
            <COG:COGDealerRepeater_V2 ID="FooterLocations" runat="server" Template="/COGTemplates/Dealer/ListDealerLocation.ascx" />
          </ul>

        </div>

      </div><!-- Row End -->

    </div><!-- Container End -->

  </div>
  <!-- end: footer links -->

  <!-- start: footer company -->
  <div class="footer__company">

    <div class="container">

      <div class="row">

        <div class="col-12 col-lg-4">

          <a class="footer__logo" href="/" title="#sitename#">
            <img src="/img/header/logo.png" width="200" height="57" alt="#sitename#">
          </a>

        </div>

        <div class="col-12 col-lg-8">

          <div class="footer__company-details">
              
            <%=_cogCmsfooterCompanyDetailsPanel.Grid %>

          </div>

        </div><!-- Col End -->

      </div>


    </div><!-- Container End -->

  </div>
  <!-- end: footer company -->

  <!-- start: footer terms -->
  <div class="footer__terms">

    <div class="container">

      <div class="row">

        <div class="col-12">

          <%=_cogCmsfooterTermsPanel.Grid %>

        </div>

      </div>

    </div>
    
  </div>
  <!-- end: footer terms -->

  <!-- start: footer copyright -->
  <div class="footer__copyright">

    <div class="container">

      <div class="row">

        <div class="col-12">
              
          <p>&copy; <%=Year(Now)%> <a href="https://www.blueskyinteractive.co.uk" target="_blank" rel="noopener" class="footer__sitename sitename">#sitename#</a>, Automotive website provided by <a href="https://www.blueskyinteractive.co.uk" target="_blank" rel="noopener" class="footer__website-provider website-provider">Bluesky Interactive Ltd</a></p>

        </div><!-- Col End -->

      </div>


    </div><!-- Container End -->

  </div>
  <!-- end: footer copyright -->

</footer>
