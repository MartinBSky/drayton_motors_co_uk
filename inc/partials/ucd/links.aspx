<div class="container">
    <div class="row">
      <div class="col-12">
        <ul id="ctas" class="list-unstyled row mb-0">
          <li class="mb-2">
            <bsk-shortlist-local-heart
            data="<%= PropObj %>"
            child-class="text-dark"
            ></bsk-shortlist-local-heart>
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
          <li class="mb-2">
            <button type="button" data-fancybox data-src="#share" class="btn btn-primary ">
              Share vehicle
            </button>
          </li>
        </ul>
      </div>
    </div>
  </div>


<div class="d-none">
  <div id="share" class="rounded px-3 px-md-5 py-6" style="min-width: 30%;">
    <div class="container-fluid">
      <div class="row pb-3">
        <div class="col-12 text-center">
          <h3>Share this page</h3>
        </div>
      </div>
      <div class="row g-2">
        <div class="col-6 col-sm-3 mb-2">
          <a href="https://www.facebook.com/sharer/sharer.php?u=<%=COGUsedURL.Text%>&title=<%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%>" target="_blank" class="btn btn-primary w-100">
            <i class="fab fa-facebook-f fs-4"></i>
          </a>
        </div>
        <div class="col-6 col-sm-3 mb-2">
          <a href="https://twitter.com/intent/tweet?original_referer=<%=COGUsedURL.Text%>&text=<%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%>&url=<%=COGUsedURL.Text%>" target="_blank" class="btn btn-primary w-100">
            <i class="fab fa-twitter fs-4"></i>
          </a>
        </div>
        <div class="col-6 col-sm-3 mb-2">
          <a href="https://www.linkedin.com/shareArticle?mini=true&url=<%=COGUsedURL.Text%>&title=<%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%>&source=<%=Website_URL.Text%>" target="_blank" class="btn btn-primary w-100">
            <i class="fab fa-linkedin-in fs-4"></i>
          </a>
        </div>
        <div class="col-6 col-sm-3 mb-2">
          <a href="mailto:?subject=<%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%> at Fresh Motors Ltd&body=Check out this vehicle at Fresh Motors Ltd <%=COGUsedURL.Text%>" target="_blank" class="btn btn-primary w-100">
            <i class="fa-solid fa-envelope fs-4"></i>
          </a>
        </div>
      </div>
      <div class="row pt-3">
        <div class="col-12">
          <div class="input-group">
            <input id="url-input" type="text" class="form-control" placeholder="<%=COGUsedURL.Text%>" value="<%=COGUsedURL.Text%>" aria-label="<%=COGUsedURL.Text%>" aria-describedby="copy-btn">
            <button type="button" class="btn btn-primary btn-blank" id="copy-btn" onclick="copyFunction()">Copy <span class="d-none d-sm-inline">link</span></button>
          </div>
        </div>
        <div class="col-12 text-end pt-2">
          <p class="copy-alert opacity-0 small" style="transition: opacity .3s ease;">Link is now copied to your clipboard</p>
        </div>
      </div>
    </div>
  </div>
</div>

<script type="text/javascript">
  function copyFunction() {
    /* Get the text field */
    var copyText = document.getElementById("url-input");

    /* Select the text field */
    copyText.select();
    copyText.setSelectionRange(0, 99999); /* For mobile devices */

    /* Copy the text inside the text field */
    navigator.clipboard.writeText(copyText.value);

    $(".copy-alert").toggleClass("opacity-0");

    setTimeout(function() {
      $(".copy-alert").addClass("opacity-0");
    }, 3000);
  }
  </script>