<script runat="server">
  ReadOnly _cogCmsfooterTermsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerTerms")
  ReadOnly _cogCmsfooterLinksPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerLinks")
  ReadOnly _cogCmsfooterCompanyDetailsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerCompanyDetails")
</script>

<footer class="footer pt-5 mt-5">
  <hr class="horizontal dark mb-5">
  <div class="container">
    <div class="row">

      <div class="col-md-3 mb-4 ms-auto">
        <a href="/" title="<%=Website_Name.Text%>">
          <img src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png" width="183" height="40" alt="<%=Website_Name.Text%>" />
        </a>
        <h5 class="text-primary font-weight-bolder"><%=Website_Name.Text%></h5>
        <h6 class="mt-3 mb-2">Social</h6>
        <ul class="d-flex flex-row ms-3 nav">
          <li class="nav-item">
            <a href="#" class="nav-link">
              <i class="fa-brands fa-facebook"></i>
            </a>
          </li>
          <li class="nav-item">
            <a href="#" class="nav-link">
              <i class="fa-brands fa-twitter"></i>
            </a>
          </li>
          <li class="nav-item">
            <a href="#" class="nav-link">
              <i class="fa-brands fa-instagram"></i>
            </a>
          </li>
        </ul>
      </div>
      
      <div class="col-6 col-md-2 mb-4">
        <h6 class="text-primary text-sm">Brands</h6>
        <ul class="d-flex flex-column nav">
          <COG:COGDynamicManufacturerMenu_v1
            ID="COGDynamicManufacturerMenu_V1"
            runat="server"
            TargetPage="used-car-results.aspx"
            ShowCount="True"
          />
        </ul>
      </div>

      <div class="col-6 col-md-2 mb-4">
        <h6 class="text-primary text-sm">Popular Models</h6>
        <ul class="flex-column nav">
          <COG:COGDynamicModelMenu_v1
            ID="COGDynamicModelMenu_V1"
            runat="server"
            TargetPage="used-car-results.aspx"
            ShowCount="True"
          />
        </ul>
      </div>

      <div class="col-6 col-md-2 mb-4 footer__grid">
        <h6 class="text-primary text-sm">Useful Links</h6>
        <% 
        If Not String.IsNullOrEmpty(_cogCmsfooterLinksPanel.Grid) Then
          Response.Write(_cogCmsfooterLinksPanel.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
        End If
        %>
      </div>

      <div class="col-6 col-md-2 mb-4 me-auto">
        <h6 class="text-primary text-sm">Locations</h6>
          <ul class="flex-column nav">
            <COG:COGDealerRepeater_V2
              ID="FooterLocations"
              runat="server"
              Template="/COGTemplates/Dealer/ListDealerLocation.ascx"
            />
          </ul>
      </div>

      <div class="col-12 opacity-75">
        <div class="text-center">
          <% 
          If Not String.IsNullOrEmpty(_cogCmsfooterCompanyDetailsPanel.Grid) Then
            Response.Write(_cogCmsfooterCompanyDetailsPanel.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
          End If
          %>
        </div>
      </div>

      <div class="col-12 opacity-75">
        <% 
        If Not String.IsNullOrEmpty(_cogCmsfooterTermsPanel.Grid) Then
          Response.Write(_cogCmsfooterTermsPanel.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
        End If
        %>
        <p>&copy; <%=Year(Now)%> <a href="<%=Website_Url.Text%>" target="_blank" rel="noopener" class="footer__sitename sitename"><%=Website_Name.Text%></a>, Automotive website provided by <a href="https://www.blueskyinteractive.co.uk" target="_blank" rel="noopener" class="footer__website-provider website-provider">Bluesky Interactive Ltd</a></p>
      </div>
    </div>
  </div>

  <!--#include file="/inc/modules/cookies/cookie-compliance.aspx" -->

</footer>
