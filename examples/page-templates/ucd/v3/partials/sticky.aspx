<bsk-sticky-summary price="<%=Price.Text %>"
    monthly-price="300"
    spec-one="<%=Transmission.Text%>"
    spec-two="<%=Mileage.Text%> Miles"
    spec-three="<%=RegYear.Text%> Reg"
    cta-url="/contact-us/">
    <span slot="image">
        <asp:Image ID="Images1"
            runat="server"
            Width="100"
            visible="true"
            cssclass="align-content-center" />
    </span>
    <span slot="titles">
        <p class="mb-0">
            <span class="d-block w-100"><strong><%=Manufacturer.Text%></strong> <%=Model.Text%></span>
            <span class="d-block w-100">
                <%=Version.Text%>
            </span>
        </p>
    </span>
    <span slot="shortlist">
        <bsk-shortlist-local-heart data="<%= PropObj %>"
            child-class="text-dark"></bsk-shortlist-local-heart>
    </span>
</bsk-sticky-summary>