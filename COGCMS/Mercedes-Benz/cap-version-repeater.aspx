<section class="py-5">
    <div class="container-xxl">
        <h2 class="h1 text-center mb-4">CAP Versions</h2>
        <%
          versionRepeater.Model = CAPModel.Text
          versionRepeater.BodyType = CAPBodyType.Text
          versionRepeater.LoadData()
        %>
        <bsk-standard-carousel unique-target="one-slider" xxl-items="3" arrows="true" dots="true">
            <span slot="cards">
                <COG:CAPVersionRepeater runat="server" ID="versionRepeater" Manufacturer="Mercedes-Benz" LoadOnPageLoad="false"
                    GroupByCAPVersion="True" Template="/COGTemplates/Vehicles/Other/CAPNewCarRepeat.ascx" />
            </span>
        </bsk-standard-carousel>
        <bsk-cap-card-modal modal-id="CAPInfo">
            <div slot="spec">
                <bsk-features-list row-cols="row-cols-sm-2" features="" fa-icon="fa-regular fa-circle-check">
                </bsk-features-list>
            </div>
        </bsk-cap-card-modal>
    </div>
</section>