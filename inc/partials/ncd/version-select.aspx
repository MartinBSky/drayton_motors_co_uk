<% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
<hr />
<!-- start: version select -->
<section class="section">
    <div class="container">
        <div class="version-select"
            id="version-select">
            <div class="container">
                <div class="row">
                    <div class="col-12">
                        <h3 class="new-vehicle-details__heading">Version</h3>
                        <p class="new-vehicle-details__selected-model">Selected model: <strong><%=CAPManufacturer.Text%> <%=CAPModel.Text%> <%=CAPVersion.Text%></strong> - <span class="price_selected-model">£<%=CAPTotalPrice.Text%></span></p>
                    </div>
                </div>
                <div class="row">
                    <div class="col-12 col-md-6 col-xl-5th">
                        <div class="mb-3">
                            <cog:cogcapsearchfueldd_v1 id="Fuel"
                                runat="server"
                                topvalue="Fuel"
                                CssClass="form-control" />
                        </div>
                    </div>
                    <div class="col-12 col-md-6 col-xl-5th">
                        <div class="mb-3">
                            <cog:cogcapsearchtransmissiondd_v1 id="Transmission"
                                runat="server"
                                topvalue="Transmission"
                                CssClass="form-control" />
                        </div>
                    </div>
                    <div class="col-12 col-md-6 col-xl-5th">
                        <div class="mb-3">
                            <cog:cogcapsearchversionshortdd_v1 id="Trim"
                                runat="server"
                                topvalue="Model Variant"
                                CssClass="form-control" />
                        </div>
                    </div>
                    <div class="col-12 col-md-6 col-xl-5th">
                        <div class="mb-3">
                            <cog:cogcapsearchversiondd_v1 id="Version"
                                runat="server"
                                topvalue="Version"
                                CssClass="form-control" />
                        </div>
                    </div>
                    <div class="col-12 col-xl-5th">
                        <div class="mb-3">
                            <cog:cogcapsearchbutton_v1 id="COGCapSearchButton_V1"
                                runat="server"
                                targetpage="default.aspx"
                                buttontext="Update"
                                CssClass="btn btn-primary full-width" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- end: version select -->
<% End If %>