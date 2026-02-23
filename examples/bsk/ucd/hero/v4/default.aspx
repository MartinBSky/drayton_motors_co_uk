<div class="container-fluid">
    <div class="row">
        <div class="col-12 px-0">
            <bsk-gallery is="full-width"
                manufacturer="<%=Manufacturer.Text%>"
                model="<%=Model.Text%>"
                version="<%=Version.Text%>"
                mileage="<%=Mileage.Text%>"
                has-video='<%= If(VideoURL.Text <> "~", "true", "false") %>'
                video-url="<%= VideoURL.Text %>"
                images="<%= Images_51.Text %>">
                <span slot="shortlist"
                    class="position-absolute">
                    <bsk-shortlist-local-heart data="<%= PropObj %>"
                        child-class="text-dark"></bsk-shortlist-local-heart>
                </span>
                <span slot="gallery-actions"
                    class="position-absolute">
                    <bsk-launch-gallery></bsk-launch-gallery>
                    <bsk-launch-video></bsk-launch-video>
                </span>
                <span class="badge rounded-pill bg-warning text-dark position-absolute top-0 start-0 m-2"
                    style="z-index: 10">
                    <COG:COGVehicleViewCount ID="VehicleViewCount_4"
                        runat="server"
                        EndingStringSingular=" person viewing this vehicle"
                        EndingStringPlural=" people viewing this vehicle"
                        GetVehicleCount="True"
                        RefreshResults="true"
                        IncrementVehicleCount="True" />
                </span>
            </bsk-gallery>
        </div>
    </div>
</div>
<!--#include file="./gallery-actions.aspx" -->
<section class="bg-light w-100">
    <div class="container-xxl">
        <div class="row py-xl-5">
            <div class="col-12 col-lg-6">
                <!--#include file="./info.aspx" -->
            </div>
            <div class="col-12 col-lg-6">
                <h2 class="flex-c-col bg-white p-5"
                    style="height: max(350px, 30vw)">
                    CW API SECTION
                </h2>
            </div>
        </div>
    </div>
</section>