<div class="container-fluid bg-white py-5">
    <div class="container">
        <div class="row">
            <div class="col-12">
                <h2 class="h1 text-center pb-3">Vehicle details</h2>
                <bsk-tabs tabs="Features,Specification,Opening Hours"
                    active-index="1">
                    <div slot="features">
                        <h2>Features</h2>
                        <!--#include file="./features-list.aspx" -->
                    </div>
                    <div slot="specification">
                        <h2>Technical Information</h2>
                        <!--#include file="./specs-table.aspx" -->
                    </div>
                    <div slot="opening-hours">
                        <!--#include file="./dealer-info.aspx" -->
                    </div>
                </bsk-tabs>
            </div>
        </div>
    </div>
</div>