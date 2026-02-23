<div class="container-fluid">
    <h2 class="h1 my-4">Technical Details</h2>
</div>
<div class="container-xxl">
    <% If _cogCmsNewModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>
    <!-- start: CAP technical details -->
    <h2 class="heading_subtitle">CAP Technical Details</h2>
    <bsk-specs-table row-cols="row-cols-lg-2"
        table-class="table-hover"
        specs='{
  "Engine" : "<%=CAPCC.Text %> cc",
  "Gears" : "<%=CAPGears.Text %>",
  "BHP" : "<%=CAPBHP.Text %> bhp",
  "Cylinders" : "<%=CAPCylinders.Text %>",
  "Cylinder Layout" : "<%=CAPCylinderLayout.Text %>",
  "Bore" : "<%=CAPBore.Text %>",
  "CO2 (g/km)" : "<%=CAPCO2.Text%> g/km",
  "Cooling System" : "<%=CAPCoolingSystem.Text %>",
  "Fuel Capacity" : "<%=CAPFuelCapacityLtr.Text %> Ltrs",
  "Body Type" : "<%=CAPBodyType.Text %>"
}'>
    </bsk-specs-table>
    <% Else If _cogCmsNewModel.TechnicalData.Any() %>
    <!-- start: CMS technical details -->
    <%
  Dim techDetails As New System.Text.StringBuilder("{")
  For i As Integer = 0 To _cogCmsNewModel.TechnicalData.Count - 1
      Dim technicalDataItem = _cogCmsNewModel.TechnicalData(i)
      techDetails.AppendFormat("""{0}"": ""{1}""", technicalDataItem.Label, technicalDataItem.Value.Replace("""", "'"))
      If i < _cogCmsNewModel.TechnicalData.Count - 1 Then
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