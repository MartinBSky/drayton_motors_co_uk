<script runat="server">
  ReadOnly _cogCmsfooterTermsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerTerms")
</script>

<footer class="footer page__footer">
	<div class="container"> 
    <div class="row">
      <div class="col">
        <ul>
          <COG:COGDynamicManufacturerMenu_v1 ID="COGDynamicManufacturerMenu_V1" runat="server" TargetPage="used-car-results.aspx" ShowCount="True"  />
        </ul>
          
        <ul>
          <COG:COGDynamicModelMenu_v1 ID="COGDynamicModelMenu_V1" runat="server" TargetPage="used-car-results.aspx" ShowCount="True"  />
        </ul>
        
        <%--
        <section id="latest-tweets">
          <h4>Latest Tweets</h4>
          <ul class="latest-tweets" data-twitter-screenname="blueskyteam" data-twitter-count="10" data-twitter-show-images="false">
            <li>Loading Latest Tweets...</li>
          </ul>
        </section>
        --%>

        <%=_cogCmsfooterTermsPanel.Grid %>
          
        <p class="copyright">&copy; <%=Year(Now)%> <a href="https://www.blueskyinteractive.co.uk" target="_blank" rel="noopener">Bluesky Interactive Ltd</a></p>
      </div><!-- Col End -->
    </div><!-- Row End -->
  </div><!-- Container End -->
</footer>
