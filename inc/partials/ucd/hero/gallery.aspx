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
</bsk-gallery>