<section class="section enhanced-data">
    <div class="container">
        <div class="row">
            <div class="col-12 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-road"></i>
                    <h4>MPG</h4>
                    <% If Not String.IsNullOrEmpty(CAPMPGCombined.Text) Then %>
                    <p><%=CAPMPGCombined.Text%> mpg
                    <p>
                        <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataMpg) Then %>
                    <p><%=_cogCmsNewCarModel.DataMpg %> mpg</p>
                    <% else %>
                    <p>-</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-gauge-simple-max"></i>
                    <h4>Performance (BHP)</h4>
                    <% If Not String.IsNullOrEmpty(CAPEngineBHP.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPEngineBHP.Text%> bhp
                    <p>
                        <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataBhp) Then %>
                    <p><%=_cogCmsNewCarModel.DataBhp%> bhp</p>
                    <% else %>
                    <p>-</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-users"></i>
                    <h4>Number of seats</h4>
                    <% If Not String.IsNullOrEmpty(CAPSeats.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPSeats.Text%> seats
                    <p>
                        <% else %>
                    <p>-</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-leaf"></i>
                    <h4>CO2 (g/km)</h4>
                    <% If Not String.IsNullOrEmpty(CAPCO2.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPCO2.Text%> g/km
                    <p>
                        <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataCarbonEmissions) Then %>
                    <p><%=_cogCmsNewCarModel.DataCarbonEmissions %> g/km</p>
                    <% else %>
                    <p>-</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-shield-check"></i>
                    <h4>Insurance Group</h4>
                    <% If Not String.IsNullOrEmpty(CAPInsurance1to20.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPInsurance1to20.Text%>
                    <p>
                        <% else %>
                    <p>-</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-engine"></i>
                    <h4>Engine</h4>
                    <% If Not String.IsNullOrEmpty(CAPCO2.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPCC.Text %> cc
                    <p>
                        <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataEngineSizeInLitres) Then %>
                    <p><%=_cogCmsNewCarModel.DataEngineSizeInLitres %> Litres</p>
                    <% else %>
                    <p>-</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-gears"></i>
                    <h4>Transmission</h4>
                    <% If Not String.IsNullOrEmpty(CAPTransmission.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPTransmission.Text %>
                    <p>
                        <% else %>
                    <p>-</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-traffic-light"></i>
                    <h4>Road Tax</h4>
                    <% If Not String.IsNullOrEmpty(CAPGeneralTax.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPGeneralTax.Text %>
                    <p>
                        <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataRoadTax) Then %>
                    <p><%=_cogCmsNewCarModel.DataRoadTax %></p>
                    <% else %>
                    <p>-</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-gauge-simple-max"></i>
                    <h4>Top Speed</h4>
                    <% If Not String.IsNullOrEmpty(CAPTopSpeed.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPTopSpeed.Text %> mph
                    <p>
                        <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataTopSpeed) Then %>
                    <p><%=_cogCmsNewCarModel.DataTopSpeed %> mph</p>
                    <% else %>
                    <p>-</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-gauge-circle-bolt"></i>
                    <h4>Acceleration 0-60</h4>
                    <% If Not String.IsNullOrEmpty(CAP0to62.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAP0to62.Text %> seconds
                    <p>
                        <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataAcceleration0to60) Then %>
                    <p><%=_cogCmsNewCarModel.DataAcceleration0to60 %> seconds</p>
                    <% else %>
                    <p>-</p>
                    <% End If %>
                </div>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <div class="enhanced-data__item">
                    <i class="fa-solid fa-door-open"></i>
                    <h4>Doors</h4>
                    <% If Not String.IsNullOrEmpty(CAP0to62.Text) And _cogCmsNewCarModel.HasCapData Then %>
                    <p><%=CAPDoors.Text %> doors
                    <p>
                        <% Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataDoors) Then %>
                    <p><%=_cogCmsNewCarModel.DataDoors %> doors</p>
                    <% else %>
                    <p>-</p>
                    <% End If %>
                </div>
            </div>
        </div>
    </div>
</section>
<% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPStandardEquipment.Text) Then %>
<hr />
<section class="section">
    <div class="container">
        <h2>CAP Specification</h2>
        <% If not String.IsNullOrEmpty(CAPStandardEquipment.Text) Then %>
        <% Dim BreakDownList As String() = CAPStandardEquipment.Text.Split(",")	%>
        <ul class="vehicle-spec-list vehicle-spec-list_cap">
            <% For x As Integer = 0 To UBound(BreakDownList)%>
            <li class="vehicle-spec-list__item"><%=BreakDownList(x)%></li>
            <% Next %>
        </ul>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentDriverConvenience.Text) AndAlso CAPStandardEquipmentDriverConvenience.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="driverConvenience-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#driverConvenience-collapse"
                    aria-expanded="true"
                    aria-controls="driverConvenience-collapse">
                    Driver Convenience
                </button>
            </h2>
            <div id="driverConvenience-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="driverConvenience-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListConvenience As String() = CAPStandardEquipmentDriverConvenience.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListConvenience)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListConvenience(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentInteriorFeatures.Text) AndAlso CAPStandardEquipmentInteriorFeatures.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="interiorFeatures-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#interiorFeatures-collapse"
                    aria-expanded="true"
                    aria-controls="interiorFeatures-collapse">
                    Interior Features
                </button>
            </h2>
            <div id="interiorFeatures-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="interiorFeatures-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListInteriorFeatures As String() = CAPStandardEquipmentInteriorFeatures.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListInteriorFeatures)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListInteriorFeatures(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentExteriorFeatures.Text) AndAlso CAPStandardEquipmentExteriorFeatures.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="exteriorFeatures-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#exteriorFeatures-collapse"
                    aria-expanded="true"
                    aria-controls="exteriorFeatures-collapse">
                    Exterior Features
                </button>
            </h2>
            <div id="exteriorFeatures-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="exteriorFeatures-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListExteriorFeatures As String() = CAPStandardEquipmentExteriorFeatures.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListExteriorFeatures)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListExteriorFeatures(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentWheels.Text) AndAlso CAPStandardEquipmentWheels.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="wheels-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#wheels-collapse"
                    aria-expanded="true"
                    aria-controls="wheels-collapse">
                    Wheels
                </button>
            </h2>
            <div id="wheels-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="wheels-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListWheels As String() = CAPStandardEquipmentWheels.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListWheels)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListWheels(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentPacks.Text) AndAlso CAPStandardEquipmentPacks.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="packs-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#packs-collapse"
                    aria-expanded="true"
                    aria-controls="packs-collapse">
                    Packs
                </button>
            </h2>
            <div id="packs-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="packs-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListPacks As String() = CAPStandardEquipmentPacks.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListPacks)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListPacks(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentTrim.Text) AndAlso CAPStandardEquipmentTrim.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="trim-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#trim-collapse"
                    aria-expanded="true"
                    aria-controls="trim-collapse">
                    Trim
                </button>
            </h2>
            <div id="trim-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="trim-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListTrim As String() = CAPStandardEquipmentTrim.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListTrim)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListTrim(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentOnTheRoad.Text) AndAlso CAPStandardEquipmentOnTheRoad.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="onTheRoad-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#onTheRoad-collapse"
                    aria-expanded="true"
                    aria-controls="onTheRoad-collapse">
                    On The Road
                </button>
            </h2>
            <div id="onTheRoad-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="onTheRoad-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListOnTheRoad As String() = CAPStandardEquipmentOnTheRoad.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListOnTheRoad)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListOnTheRoad(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentService.Text) AndAlso CAPStandardEquipmentService.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="service-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#service-collapse"
                    aria-expanded="true"
                    aria-controls="service-collapse">
                    Service
                </button>
            </h2>
            <div id="service-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="service-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListService As String() = CAPStandardEquipmentService.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListService)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListService(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentServiceWarranty.Text) AndAlso CAPStandardEquipmentServiceWarranty.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="serviceWarranty-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#serviceWarranty-collapse"
                    aria-expanded="true"
                    aria-controls="serviceWarranty-collapse">
                    Service Warranty
                </button>
            </h2>
            <div id="serviceWarranty-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="serviceWarranty-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListServiceWarranty As String() = CAPStandardEquipmentServiceWarranty.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListServiceWarranty)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListServiceWarranty(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentSecurity.Text) AndAlso CAPStandardEquipmentSecurity.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="security-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#security-collapse"
                    aria-expanded="true"
                    aria-controls="security-collapse">
                    Security
                </button>
            </h2>
            <div id="security-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="security-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListSecurity As String() = CAPStandardEquipmentSecurity.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListSecurity)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListSecurity(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentSafety.Text) AndAlso CAPStandardEquipmentSafety.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="safety-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#safety-collapse"
                    aria-expanded="true"
                    aria-controls="safety-collapse">
                    Safety
                </button>
            </h2>
            <div id="safety-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="safety-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListSafety As String() = CAPStandardEquipmentSafety.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListSafety)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListSafety(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
        <% If not String.IsNullOrEmpty(CAPStandardEquipmentTechnical.Text) AndAlso CAPStandardEquipmentTechnical.Text <> "~" Then %>
        <div class="accordion-item">
            <h2 class="accordion-header"
                id="technical-heading">
                <button class="accordion-button"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#technical-collapse"
                    aria-expanded="true"
                    aria-controls="technical-collapse">
                    Technical
                </button>
            </h2>
            <div id="technical-collapse"
                class="accordion-collapse collapse"
                aria-labelledby="technical-heading"
                data-bs-parent="#capSpecAccordion">
                <div class="accordion-body">
                    <% Dim BreakDownListTechnical As String() = CAPStandardEquipmentTechnical.Text.Split(",") %>
                    <ul class="vehicle-spec-list vehicle-spec-list_cap">
                        <% For x As Integer = 0 To UBound(BreakDownListTechnical)%>
                        <li class="vehicle-spec-list__item"><%=BreakDownListTechnical(x)%></li>
                        <% Next %>
                    </ul>
                </div>
            </div>
        </div>
        <% End If %>
    </div>
</section>
<% Else If _cogCmsNewCarModel.Specification.Any() %>
<hr />
<section class="section">
    <div class="container">
        <h2>CMS Specification</h2>
        <ul class="vehicle-spec-list">
            <% For Each specItem In _cogCmsNewCarModel.Specification %>
            <li class="vehicle-spec-list__item">
                <%=specItem%>
            </li>
            <% Next %>
        </ul>
    </div>
</section>
<!-- end: specification -->
<% End If %>