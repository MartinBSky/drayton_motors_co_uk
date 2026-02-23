<bsk-gallery manufacturer="<%=Manufacturer.Text%>"
    model="<%=Model.Text%>"
    version="<%=Version.Text%>"
    mileage="<%=Mileage.Text%>"
    has-video='<%= If(VideoURL.Text <> "~", "true", "false") %>'
    video-url="<%= VideoURL.Text %>"
    images="<%= Images_51.Text %>">
    <span slot="shortlist">
        <bsk-shortlist-local-heart data="<%= PropObj %>"
            child-class="text-dark"></bsk-shortlist-local-heart>
    </span>
    <span slot="gallery-actions">
        <bsk-launch-gallery></bsk-launch-gallery>
        <bsk-launch-video></bsk-launch-video>
    </span>
    <span class="badge rounded-pill bg-warning text-dark position-absolute top-0 start-0 m-2"
        style="z-index: 10">
        <COG:COGVehicleViewCount ID="VehicleViewCount_2"
            runat="server"
            EndingStringSingular=" person viewing this vehicle"
            EndingStringPlural=" people viewing this vehicle"
            GetVehicleCount="True"
            RefreshResults="true"
            IncrementVehicleCount="True" />
    </span>
</bsk-gallery>
<bsk-gallery-actions is="buttons">
    <span slot="actions">
        <bsk-launch-page-share>
            <bsk-page-share></bsk-page-share>
        </bsk-launch-page-share>
        <bsk-launch-gallery></bsk-launch-gallery>
        <bsk-launch-video></bsk-launch-video>
        <bsk-launch-three-sixty></bsk-launch-three-sixty>
        <bsk-launch-print-details link-url="/COG/COGPDF/COGCreatePDF.aspx?INCLUDE=_PRINT&ID=<%=Stock_ID.Text %>">
        </bsk-launch-print-details>
    </span>
</bsk-gallery-actions>