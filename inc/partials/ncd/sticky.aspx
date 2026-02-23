<%
Dim linkUrl as String = ""
If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then
    linkUrl = String.Format("/contact-us/?Make={0}&amp;Model={1}%20{2}%20{3}&amp;Reg=New%20Car&amp;Enquiry_Type={4}", CAPManufacturer.Text.Replace(" ","%20"), CAPModel.Text.Replace(" ","%20"), CAPVersion.Text.Replace(" ","%20"), CAPBodyType.Text.Replace(" ","%20"), "New%20Car%20Enquiry")
Else
    linkUrl = String.Format("/contact-us/?Make={0}&amp;Model={1}&amp;Reg=New%20Car&amp;Enquiry_Type={2}", _cogCmsNewCarModel.DataManufacturer.Replace(" ","%20"), _cogCmsNewCarModel.DataModel.Replace(" ","%20"), "New%20Car%20Enquiry")
End If
%>
<bsk-sticky-summary from-price="true"
    price="<%=_cogCmsNewCarModel.Price%>"
    spec-one="0 G/KM"
    spec-two="54 MPG"
    spec-three="118 MPH"
    cta-url="<%= linkUrl %>"
    btn-text="Email Enquiry">
    <span slot="image">
        <% If not string.IsNullOrEmpty(_cogCmsNewCarModel.ModelForList.ListImage) Then %>
        <img src="<%=_cogCmsNewCarModel.ModelForList.ListImage%>?width=100"
            width="100px"
            height="67px"
            alt="<%=_cogCmsNewCarModel.Title%>"
            style="object-fit: contain;" />
        <% End If %>
    </span>
    <span slot="titles">
        <p class="mb-0">
            <span class="d-block w-100"><%=_cogCmsNewCarModel.Title%>
                <span class="d-block w-100">
                    <%= If( not String.IsNullOrEmpty(_cogCmsNewCarModel.SubTitle), _cogCmsNewCarModel.SubTitle, "") %>
                </span>
        </p>
    </span>
</bsk-sticky-summary>