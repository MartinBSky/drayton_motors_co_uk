<section class="bg-light w-100"
    style="margin-top: -6px;">
    <div class="container-xxl">
        <div class="row">
            <div class="col-12">
                <bsk-gallery-actions is="buttons"
                    class="d-block">
                    <span slot="actions">
                        <bsk-launch-page-share>
                            <bsk-page-share></bsk-page-share>
                        </bsk-launch-page-share>
                        <bsk-launch-gallery></bsk-launch-gallery>
                        <bsk-launch-print-details link-url="/COG/COGPDF/COGCreatePDF.aspx?INCLUDE=_PRINT&ID=<%=Stock_ID.Text %>">
                        </bsk-launch-print-details>
                    </span>
                </bsk-gallery-actions>
            </div>
        </div>
    </div>
</section>