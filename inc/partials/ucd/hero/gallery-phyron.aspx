<script>
    function phyronStateToWindow(name, data) {
      window.phyronState = {
            state : name,
            player: data.player
        };
      }
</script>
<script async
    src="https://bluesky-358.cust.uk.phyron.com/phyron2.js"></script>
<bsk-gallery uses-phyron="true"
    manufacturer="<%=Manufacturer.Text%>"
    is="thumbs"
    model="<%=Model.Text%>"
    version="<%=Version.Text%>"
    stock-id="<%=Stock_ID.Text%>"
    mileage="<%=Mileage.Text%>"
    has-video="<%= If (VideoURL.Text <> "~", "true", "false") %>"
    images="<%= Images_51.Text %>">
    <span slot="phyron">
        <div id="phyronWrap"
            style="display: none">
            <video class="phyron-video"
                data-campaign="bluesky-358"
                data-product-key="<%=Stock_ID.Text%>"
                data-file="1024x768"
                data-tracking-source="phyron"
                data-callback="phyronStateToWindow"
                src="https://bluesky-358.cust.uk.phyron.com/repo/<%=Stock_ID.Text%>/1024x768.mp4"
                poster="https://bluesky-358.cust.uk.phyron.com/repo/<%=Stock_ID.Text%>/1024x768.jpg"
                preload="none"></video>
        </div>
    </span>
</bsk-gallery>