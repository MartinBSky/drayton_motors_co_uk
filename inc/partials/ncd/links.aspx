<div class="container">
    <div class="btn-group btn-group-lg d-flex flex-wrap gap-1 mb-4">
        <% If _cogCmsNewModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
        <a class="btn btn-outline-primary gtm-track--btn_email"
            href="/contact-us/?Make=<%=CAPManufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>&amp;Reg=New%20Car&amp;Enquiry_Type=<%=vehicleTypeRequest%>">Email
            Enquiry</a>
        <% Else %>
        <a class="btn btn-outline-primary gtm-track--btn_email"
            href="/contact-us/?Make=<%=_cogCmsNewModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Vehicle&amp;Enquiry_Type=<%=vehicleTypeRequest%>">Email
            Enquiry</a>
        <% End If %>
        <% If _cogCmsNewModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
        <a class="btn btn-outline-primary gtm-track--btn_testdrive"
            href="/contact-us/?Make=<%=CAPManufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>&amp;Reg=New%20Vehicle&amp;Enquiry_Type=Test%20Drive%20Request">Book
            a test drive</a>
        <% Else %>
        <a class="btn btn-outline-primary gtm-track--btn_testdrive"
            href="/contact-us/?Make=<%=_cogCmsNewModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Vehicle&amp;Enquiry_Type=Test%20Drive%20Request">Book
            a test drive</a>
        <% End If %>
        <% If _cogCmsNewModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
        <a class="btn btn-outline-primary"
            href="/valuation/?Interest=<%=CAPManufacturer.Text.Replace(" ","%20")%>%20<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>">Value
            my car</a>
        <% Else %>
        <a class="btn btn-outline-primary"
            href="/valuation/?Interest=<%=_cogCmsNewModel.DataManufacturer.Replace(" ","%20")%>%20<%=_cogCmsNewModel.DataModel.Replace(" ","%20")%>">Value
            my car</a>
        <% End If %>
        <% If _cogCmsNewModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
        <a class="btn btn-outline-primary"
            href="/contact-us/?Make=<%=CAPManufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=CAPModel.Text.Replace(" ","%20")%>%20<%=CAPVersion.Text.Replace(" ","%20")%>%20<%=CAPBodyType.Text.Replace(" ","%20")%>&amp;Reg=New%20Vehicle&amp;Enquiry_Type=Finance%20Enquiry">Finance
            Enquiry</a>
        <% Else %>
        <a class="btn btn-outline-primary"
            href="/contact-us/?Make=<%=_cogCmsNewModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Vehicle&amp;Enquiry_Type=Finance%20Enquiry">Finance
            Enquiry</a>
        <% End If %>
        <% If not String.IsNullOrEmpty(_cogCmsNewModel.BrochureUrl) %>
        <a class="btn btn-outline-primary"
            href="<%=_cogCmsNewModel.BrochureUrl %>"
            target="_blank"
            title="<%=_cogCmsNewModel.Title%> brochure"><i class="fa-solid fa-download"></i>Download brochure</a>
        <% End If %>
        <% If not String.IsNullOrEmpty(configuratorUrl) %>
        <a class="btn btn-outline-primary"
            href="<%= configuratorUrl %>"
            target="_blank"
            title="<%=_cogCmsNewModel.Title%> brochure">Configure</a>
        <% End If %>
    </div>
</div>