<bsk-gallery is="thumbs"
    manufacturer="<%=Manufacturer.Text%>"
    model="<%=Model.Text%>"
    version="<%=Version.Text%>"
    mileage="<%=Mileage.Text%>"
    has-video='<%= If(VideoURL.Text <> "~", "true", "false") %>'
    video-url="<%= VideoURL.Text %>"
    images="<%= Images_51.Text %>">
    <span name="shortlist">
        <bsk-shortlist-local-heart data="<%= PropObj %>"
            child-class="text-dark"></bsk-shortlist-local-heart>
    </span>
    <span class="badge rounded-pill bg-warning text-dark position-absolute top-0 start-0 m-2"
        style="z-index: 2;">
        <COG:COGVehicleViewCount ID="VehicleViewCount"
            runat="server"
            EndingStringSingular=" person viewing this vehicle"
            EndingStringPlural=" people viewing this vehicle"
            GetVehicleCount="True"
            RefreshResults="true"
            IncrementVehicleCount="True" />
    </span>
</bsk-gallery>