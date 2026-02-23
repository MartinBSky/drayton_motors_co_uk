<div class="text-uppercase py-3 d-flex flex-wrap justify-content-center justify-content-lg-start gap-4">
    <bsk-shortlist-local-heart label="true"
        data="<%= PropObj %>"
        child-class="">
    </bsk-shortlist-local-heart>
    <a class="text-decoration-none me-2 text-black"
        href="/COG/COGPDF/COGCreatePDF.aspx?PAGE=/used-car-details_print.aspx?Stock_ID=<%=Stock_ID.Text%>"
        target="_blank">
        <i class="fa-light fa-print me-1"></i>
        Print
    </a>
    <bsk-launch-page-share btn-text="Share">
        <bsk-page-share></bsk-page-share>
    </bsk-launch-page-share>
</div>