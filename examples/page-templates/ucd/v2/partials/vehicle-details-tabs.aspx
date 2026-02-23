<div class="container-fluid bg-light py-5">
    <div class="container-xxl">
        <div class="row">
            <div class="col-12 col-lg-6">
                <h2 class="h1 text-center pb-3">Vehicle details</h2>
                <bsk-tabs read-more="true"
                    is="half-row"
                    tabs="Features,Specification"
                    active-index="1">
                    <div slot="features">
                        <h2>Features</h2>
                        <!--#include file="./features-list.aspx" -->
                    </div>
                    <div slot="specification">
                        <h2>Technical Information</h2>
                        <!--#include file="./specs-table.aspx" -->
                    </div>
                </bsk-tabs>
            </div>
            <div class="col-12 col-lg-6 p-5">
                <!--#include file="/inc/modules/cw-api/codeweavers-finance-details.aspx" -->
                <!-- <h2 class="flex-c-col bg-white" style="height: max(350px, 30vw);">CW API SECTION</h2> -->
            </div>
        </div>
    </div>
</div>