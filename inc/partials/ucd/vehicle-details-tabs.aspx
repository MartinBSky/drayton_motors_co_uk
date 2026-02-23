<div class="container-fluid bg-light py-5">
    <div class="container">
        <div class="row">
            <div class="col-12">
                <h2 class="h1 text-center pb-3">Vehicle details</h2>
                <bsk-tabs is="accordions" tabs="Features,Specification,Opening Hours,MOT History" active-index="1">
                    <div slot="features">
                        <h2>Features</h2>
                        <!--#include file="/inc/partials/ucd/features-list.aspx" -->
                    </div>
                    <div slot="specification">
                        <h2>Technical Information</h2>
                        <!--#include file="/inc/partials/ucd/specs-table.aspx" -->
                    </div>
                    <div slot="opening-hours">
                        <!--#include file="/inc/partials/ucd/dealer-info.aspx" -->
                    </div>
                    <div slot="mot-history">
                        <h2>MOT History</h2>
                        <bsk-mot is="card" mot-data='<%=MotTestsJson.Text%>'>
                        </bsk-mot>
                    </div>
                </bsk-tabs>
            </div>

        </div>
    </div>
</div>