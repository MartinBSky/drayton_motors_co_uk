<% If _cogCmsNewModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
<div class="container-fluid"
    id="version-select">
    <h2 class="h1 py-4">CAP Version Select</h2>
    <!-- start: version select -->
    <div class="row">
        <div class="col-12">
            <p>Selected model: <strong><%=CAPManufacturer.Text%> <%=CAPLongVersion.Text%> - &pound<%=CAPTotalPrice.Text%></strong></p>
        </div>
        <div class="col-8 col-lg-4">
            <cog:cogcapsearchversiondd_v1 id="Version"
                runat="server"
                topvalue="Version"
                CssClass="form-select"
                bikes="true" />
        </div>
        <div class="col-auto">
            <cog:cogcapsearchbutton_v1 id="COGCapSearchButton_V1"
                runat="server"
                targetpage="default.aspx"
                buttontext="View this model"
                CssClass="btn btn-primary"
                bikes="true" />
        </div>
    </div>
    <!-- end: version select -->
</div>
<% End If %>