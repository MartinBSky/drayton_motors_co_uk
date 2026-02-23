<bsk-recently-viewed count="<%=COGLastViewed.GetCount %>">
    <div slot="recently-viewed-cards">
        <bsk-standard-carousel is="vehicle-range"
            unique-target="one-slider"
            sm-items="1"
            md-items="2"
            lg-items="3"
            rm-repeater="true"
            dots="false">
            <span slot="cards">
                <cog:cogdynamicrepeater_v1 id="COGLastViewed"
                    runat="server"
                    datatype="UsedCarData"
                    carsperpage="8"
                    template="/COGTemplates/Vehicles/LastViewed.ascx"
                    showhistory="true" />
            </span>
        </bsk-standard-carousel>
    </div>
</bsk-recently-viewed>