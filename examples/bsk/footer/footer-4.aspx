<bsk-footer>
    <div slot="one">
        <bsk-footer-logo img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/images/logo.png"
            img-alt="logo">
        </bsk-footer-logo>
        <bsk-footer-address address="Boilerplate UI,123 Somewhere Street, Town,City,CH34 F45"></bsk-footer-address>
        <bsk-footer-contact email="info@boilerplate.co.uk"
            telephone="01284 623127"></bsk-footer-contact>
        <!--#include file="/inc/components/footer-socials.aspx" -->
    </div>
    <div slot="two">
        <bsk-footer-content title="Quick links">
            <ul class="mb-0"
                slot="content">
                <li><a href="/used-cars/">Used Vehicles</a></li>
                <li><a href="/new-cars/">New Vehicles</a></li>
                <li><a href="/offers/">Offers</a></li>
                <li><a href="/service/">Servicing</a></li>
                <li><a href="/business/">Business</a></li>
                <li><a href="/news/">News</a></li>
                <li><a href="/contact-us/">Contact Us</a></li>
            </ul>
        </bsk-footer-content>
    </div>
    <div slot="three">
        <bsk-footer-content title="Legal">
            <ul class="mb-0"
                slot="content">
                <li><a href="/pages/terms-and-conditions/cookie-policy/">Cookie Policy</a></li>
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
            <span slot="text-content">
                &copy; <%=Year(Now)%> <%=Website_Name.Text%>, Automotive website provided by <a href="https://www.blueskyinteractive.co.uk"
                    target="_blank"
                    rel="noopener">Bluesky Interactive
                    Ltd</a>
            </span>
        </bsk-footer-bottom>
    </div>
</bsk-footer>