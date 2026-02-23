<script runat="server">
  ReadOnly _cogCmsfooterTermsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerTerms")
  ReadOnly _cogCmsfooterLinksPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerLinks")
  ReadOnly _cogCmsfooterCompanyDetailsPanel As CogCmsPanelItem = CmsPanelService.GetPanel("footerCompanyDetails")
</script>
<bsk-footer>
    <div slot="one">
        <bsk-footer-logo img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
            img-alt="<%=Website_Name.Text%>">
        </bsk-footer-logo>
        <bsk-footer-address address="Boilerplate UI,123 Somewhere Street, Town,City,CH34 F45"></bsk-footer-address>
        <bsk-footer-contact email="info@boilerplate.co.uk"
            telephone="01284 623127"></bsk-footer-contact>
        <!--#include file="/inc/components/footer-socials.aspx" -->
    </div>
    <div slot="two">
        <bsk-footer-content title="Quick links">
            <span slot="content">
                <% modifyAndRenderGrid(_cogCmsfooterLinksPanel.Grid) %>
            </span>
        </bsk-footer-content>
    </div>
    <div slot="three">
        <bsk-footer-content title="Legal">
            <ul class="mb-0"
                slot="content">
                <li><a href="/pages/cookies/">Cookie Policy</a></li>
                <li><a href="/cookies/preferences/">Cookie Preferences</a></li>
                <li><a href="/pages/terms-and-conditions/data-protection-policy/"
                        data-anchor="#">Data Protection
                        Policy</a></li>
                <li><a href="/pages/terms-and-conditions/terms-and-conditions/"
                        data-anchor="#">Terms &amp;
                        Conditions</a></li>
            </ul>
        </bsk-footer-content>
    </div>
    <div slot="four">
        <bsk-footer-content title="Opening times">
            <table border="0"
                slot="content">
                <tbody>
                    <tr>
                        <td>
                            Monday
                        </td>
                        <td>
                            09:30 - 20:00
                        </td>
                    </tr>
                    <tr>
                        <td>
                            Tuesday
                        </td>
                        <td>
                            09:30 - 20:00
                        </td>
                    </tr>
                    <tr>
                        <td>
                            Wednesday
                        </td>
                        <td>
                            09:30 - 20:00
                        </td>
                    </tr>
                    <tr>
                        <td>
                            Thursday
                        </td>
                        <td>
                            09:30 - 20:00
                        </td>
                    </tr>
                    <tr>
                        <td>
                            Friday
                        </td>
                        <td>
                            09:30 - 20:00
                        </td>
                    </tr>
                    <tr>
                        <td>
                            Saturday
                        </td>
                        <td>
                            Closed
                        </td>
                    </tr>
                    <tr>
                        <td>
                            Sunday
                        </td>
                        <td>
                            09:30 - 20:00
                        </td>
                    </tr>
                </tbody>
            </table>
        </bsk-footer-content>
    </div>
    <div slot="bottom">
        <bsk-footer-bottom>
            <p class="mb-0"
                slot="text-content">&copy; <%=Year(Now)%> <%=Website_Name.Text%>, Automotive website provided by <a href="https://www.blueskyinteractive.co.uk"
                    target="_blank"
                    rel="noopener"
                    class="footer__website-provider website-provider">Bluesky Interactive Ltd</a></p>
        </bsk-footer-bottom>
    </div>
</bsk-footer>