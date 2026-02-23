<script runat="server">
  ReadOnly _cogCmsfooterTermsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerTerms")
  ReadOnly _cogCmsfooterLinksPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerLinks")
  ReadOnly _cogCmsfooterCompanyDetailsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerCompanyDetails")
</script>

<bsk-footer>
  <div slot="one">
      <bsk-footer-address address="Boilerplate UI,123 Somewhere Street, Town,City,CH34 F45"></bsk-footer-address>
      <bsk-footer-contact
      telephone="01284 623127"
      ></bsk-footer-contact>

  </div>

  <div slot="two">
      <bsk-footer-content title="Quick links">
          <ul class="mb-0" slot="content">
              <li><a class="text-white" href="/used-car-results.aspx">Used Vehicles</a></li>
              <li><a class="text-white" href="/new-cars/">New Vehicles</a></li>
              <li><a class="text-white" href="/offers/">Offers</a></li>
              <li><a class="text-white" href="/service/">Servicing</a></li>
              <li><a class="text-white" href="/business/">Business</a></li>
              <li><a class="text-white" href="/news/">News</a></li>
              <li><a class="text-white" href="/contact-us/">Contact Us</a></li>
          </ul>
      </bsk-footer-content>
  </div>

  <div slot="three">
    <bsk-footer-content title="Quick links">
        <ul class="mb-0" slot="content">
            <li><a class="text-white" href="/used-car-results.aspx">Used Vehicles</a></li>
            <li><a class="text-white" href="/new-cars/">New Vehicles</a></li>
            <li><a class="text-white" href="/offers/">Offers</a></li>
            <li><a class="text-white" href="/service/">Servicing</a></li>
            <li><a class="text-white" href="/business/">Business</a></li>
            <li><a class="text-white" href="/news/">News</a></li>
            <li><a class="text-white" href="/contact-us/">Contact Us</a></li>
        </ul>
    </bsk-footer-content>
</div>

  <div slot="four">
    <address class="mb-0 lh-sm">
      Horton Škoda. Kingsley Road, Lincoln,
      <br>
    LN6 3TA Registered In England: 04577284
    </address>

      <p class="mb-0 fw-normal px-1 px-lg-0">
        &copy; 2023 Automotive website designed by Bluesky Interactive
    </p>
  </div>

</bsk-footer>