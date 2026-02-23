<% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
<section class="container-fluid">
    <h2 class="h1 py-4">CAP Version</h2>
    <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPStandardEquipment.Text) Then %>
    <bsk-version is="modal"
        animate="true"
        manufacturer="<%=CAPManufacturer.Text%>"
        model="<%=CAPModel.Text%>"
        version="<%=CAPVersion.Text%>"
        capid="<%=CAPCarID.Text%>"
        price="<%=CAPTotalPrice.Text%>"
        spec-items="<%=CAPStandardEquipment.Text.replace("""", "'") %>">
        <span slot="image">
        </span>
        <span slot="modal-image">
        </span>
        <span slot="data-cards">
            <div class="d-flex justify-content-center gap-5 flex-wrap">
                <bsk-cap-data-card fa-icon="fa-regular fa-smoke"
                    data-title="C02 emissions"
                    data-value="<%= If (Not String.IsNullOrEmpty(CAPCO2.Text) And CAPCO2.Text <> "~", CAPCO2.Text, _cogCmsNewCarModel.DataCarbonEmissions) %>"
                    data-unit="g/km"
                    animate="true">
                </bsk-cap-data-card>
                <bsk-cap-data-card fa-icon="fa-regular fa-engine"
                    data-title="Efficiency"
                    data-value="<%= If (Not String.IsNullOrEmpty(CAPMPGCombined.Text) And CAPMPGCombined.Text <> "~", CAPMPGCombined.Text, _cogCmsNewCarModel.DataMpg) %>"
                    data-unit="MPG"
                    animate="true">
                </bsk-cap-data-card>
                <bsk-cap-data-card fa-icon="fa-regular fa-gauge"
                    data-title="Brake Horse Power"
                    data-value="<%= If (Not String.IsNullOrEmpty(CAPEngineBHP.Text) And CAPEngineBHP.Text <> "~", CAPEngineBHP.Text, _cogCmsNewCarModel.DataBhp) %>"
                    data-unit="BHP"
                    animate="true">
                </bsk-cap-data-card>
                <bsk-cap-data-card fa-icon="fa-regular fa-gauge-high"
                    data-title="Top Speed"
                    data-value="<%= If (Not String.IsNullOrEmpty(CAPTopSpeed.Text) And CAPTopSpeed.Text <> "~", CAPTopSpeed.Text, _cogCmsNewCarModel.DataTopSpeed) %>"
                    data-unit="mph"
                    animate="true">
                </bsk-cap-data-card>
            </div>
        </span>
    </bsk-version>
    <% Else %>
    <div class="section enhanced-data">
        <div class="row">
            <div class="col-md-6 col-lg-3">
                <bsk-cap-data-point is="card"
                    data-title="MPG"
                    fa-icon="fa-solid fa-road"
                    data-value="<%= If( Not String.IsNullOrEmpty(CAPMPGCombined.Text) And _cogCmsNewCarModel.HasCapData , CAPMPGCombined.Text, _cogCmsNewCarModel.DataMpg )%>"
                    data-unit="mpg"
                    animate="false">
                </bsk-cap-data-point>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <bsk-cap-data-point is="card"
                    data-title="Performance (BHP)"
                    fa-icon="fa-solid fa-road"
                    data-value="<%= If( Not String.IsNullOrEmpty(CAPEngineBHP.Text) And _cogCmsNewCarModel.HasCapData, CAPEngineBHP.Text, _cogCmsNewCarModel.DataBhp ) %>"
                    data-unit="BHP"
                    animate="false">
                </bsk-cap-data-point>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <bsk-cap-data-point is="card"
                    data-title="Number of seats"
                    fa-icon="fa-solid fa-road"
                    data-value='<%= If( Not String.IsNullOrEmpty(CAPSeats.Text) And _cogCmsNewCarModel.HasCapData, CAPSeats.Text, "-" ) %>'
                    data-unit="seats"
                    animate="false">
                </bsk-cap-data-point>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <bsk-cap-data-point is="card"
                    data-title="CO2 (g/km)"
                    fa-icon="fa-solid fa-leaf"
                    data-value='<%= If( Not String.IsNullOrEmpty(CAPCO2.Text) And _cogCmsNewCarModel.HasCapData, CAPCO2.Text, _cogCmsNewCarModel.DataCarbonEmissions ) %>'
                    data-unit="g/km"
                    animate="false">
                </bsk-cap-data-point>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <bsk-cap-data-point is="card"
                    data-title="Insurance Group"
                    fa-icon="fa-solid fa-shield-check"
                    data-value='<%= If( Not String.IsNullOrEmpty(CAPInsurance1to20.Text) And _cogCmsNewCarModel.HasCapData, CAPInsurance1to20.Text, "-" ) %>'
                    data-unit="g/km"
                    animate="false">
                </bsk-cap-data-point>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <%
                Dim Unit As String = ""
                Dim Value As String = ""
                If Not String.IsNullOrEmpty(CAPCO2.Text) And _cogCmsNewCarModel.HasCapData Then
                    Unit = "cc"
                    Value = CAPCC.Text
                Else If Not String.IsNullOrEmpty(_cogCmsNewCarModel.DataEngineSizeInLitres) Then
                    Unit = "Litres"
                    Value = _cogCmsNewCarModel.DataEngineSizeInLitres
                else
                    Unit = "-"
                    Value = "-"
                End If
                %>
                <bsk-cap-data-point is="card"
                    data-title="Engine"
                    fa-icon="fa-solid fa-engine"
                    data-value='<%= Value %>'
                    data-unit="<%= Unit %>"
                    animate="false">
                </bsk-cap-data-point>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <bsk-cap-data-point is="card"
                    data-title="Transmission"
                    fa-icon="fa-solid fa-gears"
                    data-value='<%= If( Not String.IsNullOrEmpty(CAPTransmission.Text) And _cogCmsNewCarModel.HasCapData, CAPTransmission.Text, "-" ) %>'
                    data-unit="g/km"
                    animate="false">
                </bsk-cap-data-point>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <bsk-cap-data-point is="card"
                    data-title="Road Tax"
                    fa-icon="fa-solid fa-gears"
                    data-value='<%= If( Not String.IsNullOrEmpty(CAPGeneralTax.Text) And _cogCmsNewCarModel.HasCapData, CAPGeneralTax.Text, _cogCmsNewCarModel.DataRoadTax ) %>'
                    data-unit="g/km"
                    animate="false">
                </bsk-cap-data-point>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <bsk-cap-data-point is="card"
                    data-title="Top Speed"
                    fa-icon="fa-solid fa-gauge-simple-max"
                    data-value='<%= If( Not String.IsNullOrEmpty(CAPTopSpeed.Text) And _cogCmsNewCarModel.HasCapData, CAPTopSpeed.Text, _cogCmsNewCarModel.DataTopSpeed ) %>'
                    data-unit="mph"
                    animate="false">
                </bsk-cap-data-point>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <bsk-cap-data-point is="card"
                    data-title="Acceleration 0-60"
                    fa-icon="fa-solid fa-gauge-circle-bolt"
                    data-value='<%= If( Not String.IsNullOrEmpty(CAP0to62.Text) And _cogCmsNewCarModel.HasCapData, CAP0to62.Text, _cogCmsNewCarModel.DataAcceleration0to60 ) %>'
                    data-unit="seconds"
                    animate="false">
                </bsk-cap-data-point>
            </div>
            <div class="col-6 col-md-6 col-lg-3">
                <bsk-cap-data-point is="card"
                    data-title="Doors"
                    fa-icon="fa-solid fa-door-open"
                    data-value='<%= If( Not String.IsNullOrEmpty(CAPDoors.Text) And _cogCmsNewCarModel.HasCapData, CAPDoors.Text, _cogCmsNewCarModel.DataDoors ) %>'
                    data-unit="doors"
                    animate="false">
                </bsk-cap-data-point>
            </div>
        </div>
    </div>
    <% End If %>
</section>
<% End If %>