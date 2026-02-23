<div class="container">
    <div class="row">
      <div class="col-12">
        <ul id="ctas" class="list-unstyled row mb-0">
          <li class="mb-2">
            <!-- <bsk-shortlist-local-heart
            data="<%= PropObj %>"
            child-class="text-dark"
            ></bsk-shortlist-local-heart> -->
          </li>
          <li class="mb-2">
            <a
              href="/COG/COGPDF/COGCreatePDF.aspx?INCLUDE=_PRINT&ID=<%=Stock_ID.Text %>"
              target="_blank"
              class="btn btn-primary gtm-track--btn_print"
            >Print Details</a>
          </li>
          <li class="mb-2">
            <a
              href="<%= dynamicPath( Session("brand"), "/contact-us/?Make=" + Manufacturer.Text.Replace(" ","%20") + "&amp;Model=" + Model.Text.Replace(" ","%20") + "%20" + Version.Text.Replace(" ","%20") + "%20" + BodyType.Text.Replace(" ","%20") + "&amp;Reg=" + RegNumber.Text.Replace(" ","%20") + "&amp;Dealership=" + DealerID.Text.Replace(" ","%20") + "&amp;Enquiry_Type=Used%20Car%20Enquiry&amp;Auto_ID=" + Auto_ID.Text)%>"
              class="btn btn-primary gtm-track--btn_email"
            >Email Enquiry</a>
          </li>
          <li class="mb-2">
            <a
            href="<%= dynamicPath( Session("brand"), "/contact-us/?Make=" + Manufacturer.Text.Replace(" ","%20") + "&amp;Model=" + Model.Text.Replace(" ","%20") + "%20" + Version.Text.Replace(" ","%20") + "%20" + BodyType.Text.Replace(" ","%20") + "&amp;Reg=" + RegNumber.Text.Replace(" ","%20") + "&amp;Dealership=" + DealerID.Text.Replace(" ","%20") + "&amp;Enquiry_Type=Test%20Drive%20Enquiry&amp;Auto_ID=" + Auto_ID.Text)%>"
              class="btn btn-primary gtm-track--btn_testdrive"
            >Book a test drive</a>
          </li>
          <li class="mb-2">
            <a
            href="<%= dynamicPath( Session("brand"), "/valuation/?Make=" + Manufacturer.Text.Replace(" ","%20") + "&amp;Model=" + Model.Text.Replace(" ","%20") + "%20" + Version.Text.Replace(" ","%20") + "%20" + BodyType.Text.Replace(" ","%20") + "&amp;Reg=" + RegNumber.Text.Replace(" ","%20"))%>"
              class="btn btn-primary gtm-track--btn_valuation"
            >Value My Car</a>

          </li>
          <li class="mb-2">
            <a
            href="<%= dynamicPath( Session("brand"), "/contact-us/?Make=" + Manufacturer.Text.Replace(" ","%20") + "&amp;Model=" + Model.Text.Replace(" ","%20") + "%20" + Version.Text.Replace(" ","%20") + "%20" + BodyType.Text.Replace(" ","%20") + "&amp;Reg=" + RegNumber.Text.Replace(" ","%20") + "&amp;Dealership=" + DealerID.Text.Replace(" ","%20") + "&amp;Enquiry_Type=Finance%20Enquiry&amp;Auto_ID=" + Auto_ID.Text)%>"
              class="btn btn-primary gtm-track--btn_finance"
            >Finance Enquiry</a>
          </li>
          <li class="mb-2">
            <a
              data-fancybox data-touch="false" data-src="#CogCastMain" href="javascript:;"
              class="btn btn-primary gtm-track--btn_cogcast"
            >Text/Email Details</a>
          </li>
        </ul>
      </div>
    </div>
  </div>