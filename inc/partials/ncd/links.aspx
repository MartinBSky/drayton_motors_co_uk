<section class="section">
  <div class="container">
    <div class="btn-group btn-group-lg d-flex mb-4">
        <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
          <a class="btn btn-outline-primary gtm-track--btn_email" hhref="<%= dynamicPath(Session("brand"), "/contact-us/?Make=" + CAPManufacturer.Text.Replace(" ","%20") + "&amp;Model=" + CAPModel.Text.Replace(" ","%20") + "%20" + CAPVersion.Text.Replace(" ","%20") + "%20" + CAPBodyType.Text.Replace(" ","%20") + "&amp;Reg=New%20Car&amp;Enquiry_Type=New%20Car%20Enquiry")%>"
            >Email Enquiry</a>
        <% Else %>
          <a class="btn btn-outline-primary gtm-track--btn_email" href="<%= dynamicPath(Session("brand"), "/contact-us/?Make=" + _cogCmsNewCarModel.DataManufacturer.Replace(" ","%20") + "&amp;Model=" + _cogCmsNewCarModel.DataModel.Replace(" ","%20") + "&amp;Reg=New%20Car&amp;Enquiry_Type=New%20Car%20Enquiry")%>"
            >Email Enquiry</a>
        <% End If %>
    
        <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
          <a class="btn btn-outline-primary gtm-track--btn_testdrive" href="<%= dynamicPath(Session("brand"), "/contact-us/?Make=" + CAPManufacturer.Text.Replace(" ","%20") + "&amp;Model=" + CAPModel.Text.Replace(" ","%20") + "%20" + CAPVersion.Text.Replace(" ","%20") + "%20" + CAPBodyType.Text.Replace(" ","%20") + "&amp;Reg=New%20Car&amp;Enquiry_Type=Test%20Drive%20Request")%>"
          >Book a test drive</a>
        <% Else %>
          <a class="btn btn-outline-primary gtm-track--btn_testdrive" href="<%= dynamicPath(Session("brand"), "/contact-us/?Make=" + _cogCmsNewCarModel.DataManufacturer.Replace(" ","%20") + "&amp;Model=" + _cogCmsNewCarModel.DataModel.Replace(" ","%20") + "&amp;Reg=New%20Car&amp;Enquiry_Type=Test%20Drive%20Request")%>"
            >Book a test drive</a>
        <% End If %>
    
        <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
          <a class="btn btn-outline-primary" href="<%= dynamicPath(Session("brand"), "/valuation/?Interest=" + CAPManufacturer.Text.Replace(" ","%20") + "%20" + CAPModel.Text.Replace(" ","%20") + "%20" + CAPVersion.Text.Replace(" ","%20") + "%20" + CAPBodyType.Text.Replace(" ","%20"))%>"
            >Value my car</a>
        <% Else %>
          <a class="btn btn-outline-primary" href="<%= dynamicPath(Session("brand"), "/valuation/?Interest=" + _cogCmsNewCarModel.DataManufacturer.Replace(" ","%20") + "%20" + _cogCmsNewCarModel.DataModel.Replace(" ","%20"))%>"
            >Value my car</a>
        <% End If %>
    
        <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
          <a class="btn btn-outline-primary" >Finance Enquiry</a>
        <% Else %>
          <a class="btn btn-outline-primary" href="<%= dynamicPath(Session("brand"), "/contact-us/?Make=" + CAPManufacturer.Text.Replace(" ","%20") + "&amp;Model=" + CAPModel.Text.Replace(" ","%20") + "%20" + CAPVersion.Text.Replace(" ","%20") + "%20" + CAPBodyType.Text.Replace(" ","%20") + "&amp;Reg=New%20Car&amp;Enquiry_Type=Finance%20Enquiry")%>"
            >Finance Enquiry</a>
        <% End If %>
    
        <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.BrochureUrl) %>
          <a class="btn btn-outline-primary" href="<%=_cogCmsNewCarModel.BrochureUrl %>" target="_blank" title="<%=_cogCmsNewCarModel.Title%> brochure"><i class="fa-solid fa-download"></i>Download brochure</a>
        <% End If %>
      </div>
  </div>
</section>