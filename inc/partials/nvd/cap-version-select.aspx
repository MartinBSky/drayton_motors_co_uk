<% If _cogCmsNewModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
<div class="container-fluid"
    id="version-select">
    <h2 class="h1 py-4">CAP Version Select</h2>
    <!-- start: version select -->
    <bsk-version-select manufacturer="<%=CAPManufacturer.Text%>"
        model="<%=CAPModel.Text%>"
        version="<%=CAPVersion.Text%>"
        price="<%=CAPTotalPrice.Text%>">
        <span slot="fuel">
            <cog:cogcapsearchfueldd_v1 id="Fuel"
                runat="server"
                topvalue="Fuel"
                CssClass="form-select"
                vans="true" />
        </span>
        <span slot="transmission">
            <cog:cogcapsearchtransmissiondd_v1 id="Transmission"
                runat="server"
                topvalue="Transmission"
                CssClass="form-select"
                vans="true" />
        </span>
        <span slot="trim">
            <cog:cogcapsearchversionshortdd_v1 id="Trim"
                runat="server"
                topvalue="Model Variant"
                CssClass="form-select"
                vans="true" />
        </span>
        <span slot="version">
            <cog:cogcapsearchversiondd_v1 id="Version"
                runat="server"
                topvalue="Version"
                CssClass="form-select"
                vans="true" />
        </span>
        <span slot="submit">
            <cog:cogcapsearchbutton_v1 id="COGCapSearchButton_V1"
                runat="server"
                targetpage="default.aspx"
                buttontext="View this model"
                CssClass="btn btn-primary"
                vans="true" />
        </span>
    </bsk-version-select>
    <!-- end: version select -->
</div>
<% End If %>