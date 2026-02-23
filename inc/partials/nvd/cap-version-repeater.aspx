<% If _cogCmsNewModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
<div class="container-fluid">
    <h2 class="h1 my-4">CAP Version Repeater</h2>
</div>
<section class="py-5"
    id="version-repeater">
    <div class="container-xxl">
        <%
          versionRepeater.Model = CAPModel.Text
          versionRepeater.BodyType = CAPBodyType.Text
          versionRepeater.FuelType = CAPFuelType.Text
          versionRepeater.LoadData()
        %>
        <bsk-standard-carousel unique-target="one-slider"
            xxl-items="3"
            arrows="true"
            dots="true">
            <span slot="cards">
                <COG:CAPNewVanVersionRepeater runat="server"
                    ID="versionRepeater"
                    LoadOnPageLoad="false"
                    GroupByCAPVersion="True"
                    Template="/COGTemplates/Vehicles/Other/CAPNewCarRepeat.ascx" />
            </span>
        </bsk-standard-carousel>
        <bsk-cap-card-modal modal-id="CAPInfo">
            <div slot="spec"
                class="m-3">
                <bsk-features-list class="text-start"
                    row-cols="row-cols-sm-2 row-cols-lg-3"
                    features=""
                    fa-icon="fa-regular fa-circle-check">
                </bsk-features-list>
            </div>
        </bsk-cap-card-modal>
    </div>
</section>
<% End If %>