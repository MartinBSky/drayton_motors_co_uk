<section class="section enhanced-data">
    <div class="container">
        <div class="row">
            <div class="col-12 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-road"></i>
                    <h4>MPG</h4>
                    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.DataMpg) Then %>
                    <p><%=_cogCmsNewModel.DataMpg %> mpg</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-gauge-simple-max"></i>
                    <h4>Performance (BHP)</h4>
                    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.DataBhp) Then %>
                    <p><%=_cogCmsNewModel.DataBhp%> bhp</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-leaf"></i>
                    <h4>CO2 (g/km)</h4>
                    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.DataCarbonEmissions) Then %>
                    <p><%=_cogCmsNewModel.DataCarbonEmissions %> g/km</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-engine"></i>
                    <h4>Engine</h4>
                    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.DataEngineSizeInLitres) Then %>
                    <p><%=_cogCmsNewModel.DataEngineSizeInLitres %> Litres</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-traffic-light"></i>
                    <h4>Road Tax</h4>
                    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.DataRoadTax) Then %>
                    <p><%=_cogCmsNewModel.DataRoadTax %></p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-gauge-simple-max"></i>
                    <h4>Top Speed</h4>
                    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.DataTopSpeed) Then %>
                    <p><%=_cogCmsNewModel.DataTopSpeed %> mph</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-gauge-circle-bolt"></i>
                    <h4>Acceleration 0-60</h4>
                    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.DataAcceleration0to60) Then %>
                    <p><%=_cogCmsNewModel.DataAcceleration0to60 %> seconds</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-door-open"></i>
                    <h4>Doors</h4>
                    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.DataDoors) Then %>
                    <p><%=_cogCmsNewModel.DataDoors %> doors</p>
                    <% End If %>
                </div>
            </div>
        </div>
    </div>
</section>
<% If _cogCmsNewModel.Specification.Any() %>
<hr />
<section class="section">
    <div class="container">
        <h2>CMS Specification</h2>
        <ul class="vehicle-spec-list">
            <% For Each specItem In _cogCmsNewModel.Specification %>
            <li class="vehicle-spec-list__item">
                <%=specItem%>
            </li>
            <% Next %>
        </ul>
    </div>
</section>
<!-- end: specification -->
<% End If %>