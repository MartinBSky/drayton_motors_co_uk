<div class="container-fluid">
    <h2 class="h1 my-4">Technical Details</h2>
</div>
<div class="container-xxl">
    <% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
    <!-- start: CAP technical details -->
    <h2 class="heading_subtitle">CAP Technical Details</h2>
    <bsk-specs-table row-cols="row-cols-lg-2"
        table-class="table-hover"
        specs='{
  "Engine Size" : "<%=CAPCC.Text %> cc",
  "Transmission" : "<%=CAPTransmission.Text %>",
  "BHP" : "<%=CAPEngineBHP.Text %> bhp",
  "Torque" : "<%=CAPEngineTorqueLBS.Text %> lb/ft",
  "Max Speed" : "<%=CAPTopSpeed.Text %> mph",
  "0-60 time" : "<%=CAP0to62.Text %> seconds",
  "Drive" : "<%=CAPDriveTrain.Text %>",
  "Number of Doors" : "<%=CAPDoors.Text %> doors",
  "Number of Seats" : "<%=CAPSeats.Text %> seats",
  "Length" : "<%=CAPLengthMM.Text %> mm",
  "Width" : "<%=CAPWidthMM.Text %> mm",
  "Height" : "<%=CAPHeightCMIncRoofRails.Text %> mm",
  "Weight" : "<%=CAPWeightKG.Text %> kg",
  "Fuel Tank" : "<%=CAPFuelTankCapacityLitres.Text %> litres"
}'>
    </bsk-specs-table>
    <%-- Else If _cogCmsNewCarModel.TechnicalData.Any() --%>
    <!-- start: CMS technical details -->
    <%
  Dim techDetails As New System.Text.StringBuilder("{")
  For i As Integer = 0 To _cogCmsNewCarModel.TechnicalData.Count - 1
      Dim technicalDataItem = _cogCmsNewCarModel.TechnicalData(i)
      techDetails.AppendFormat("""{0}"": ""{1}""", technicalDataItem.Label, technicalDataItem.Value.Replace("""", "'"))
      If i < _cogCmsNewCarModel.TechnicalData.Count - 1 Then
          techDetails.Append(", ")
      End If
  Next
  techDetails.Append("}")
  %>
    <h2 class="heading_subtitle">CMS Technical Details</h2>
    <bsk-specs-table row-cols="row-cols-lg-2"
        table-class="table-hover"
        specs='<%=techDetails.ToString()%>'>
    </bsk-specs-table>
    <% End If %>
</div>