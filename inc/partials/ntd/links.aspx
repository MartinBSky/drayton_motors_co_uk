<div class="container">
    <div class="btn-group btn-group-lg d-flex flex-wrap gap-1 mb-4">
        <a class="btn btn-outline-primary gtm-track--btn_email"
            href="/contact-us/?Make=<%=_cogCmsNewModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Vehicle&amp;Enquiry_Type=<%=vehicleTypeRequest%>">Email
            Enquiry</a>
        <a class="btn btn-outline-primary gtm-track--btn_testdrive"
            href="/contact-us/?Make=<%=_cogCmsNewModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Vehicle&amp;Enquiry_Type=Test%20Drive%20Request">Book
            a test drive</a>
        <a class="btn btn-outline-primary"
            href="/valuation/?Interest=<%=_cogCmsNewModel.DataManufacturer.Replace(" ","%20")%>%20<%=_cogCmsNewModel.DataModel.Replace(" ","%20")%>">Value
            my car</a>
        <a class="btn btn-outline-primary"
            href="/contact-us/?Make=<%=_cogCmsNewModel.DataManufacturer.Replace(" ","%20")%>&amp;Model=<%=_cogCmsNewModel.DataModel.Replace(" ","%20")%>&amp;Reg=New%20Vehicle&amp;Enquiry_Type=Finance%20Enquiry">Finance
            Enquiry</a>
        <% If not String.IsNullOrEmpty(_cogCmsNewModel.BrochureUrl) %>
        <a class="btn btn-outline-primary"
            href="<%=_cogCmsNewModel.BrochureUrl %>"
            target="_blank"
            title="<%=_cogCmsNewModel.Title%> brochure"><i class="fa-solid fa-download"></i>Download brochure</a>
        <% End If %>
    </div>
</div>