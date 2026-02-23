<% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPManufacturer.Text) Then %>

<hr />

<!-- start: CAP technical details -->
<section class="section">
  <div class="container">
    <h2 class="heading_subtitle">CAP Technical Details</h2>
    
    <table>
      <tr>
        <th>Engine Size</th>
        <td><%=CAPCC.Text %> cc</td>
      </tr>
      <tr>
        <th>Transmission</th>
        <td><%=CAPTransmission.Text %></td>
      </tr>
      <tr>
        <th>BHP</th>
        <td><%=CAPEngineBHP.Text %> bhp</td>
      </tr>
      <tr>
        <th>Torque</th>
        <td><%=CAPEngineTorqueLBS.Text %> lb/ft</td>
      </tr>
      <tr>
        <th>Max Speed</th>
        <td><%=CAPTopSpeed.Text %> mph</td>
      </tr>
      <tr>
        <th>0-60 time</th>
        <td><%=CAP0to62.Text %> seconds</td>
      </tr>
      <tr>
        <th>Drive</th>
        <td><%=CAPDriveTrain.Text %></td>
      </tr>
      <tr>
        <th>Number of Doors</th>
        <td><%=CAPDoors.Text %> doors</td>
      </tr>
      <tr>
        <th>Number of Seats</th>
        <td><%=CAPSeats.Text %> seats</td>
      </tr>
      <tr>
        <th>Length</th>
        <td><%=CAPLengthMM.Text %> mm</td>
      </tr>
      <tr>
        <th>Width</th>
        <td><%=CAPWidthMM.Text %> mm</td>
      </tr>
      <tr>
        <th>Height</th>
        <td><%=CAPHeightCMIncRoofRails.Text %> mm</td>
      </tr>
      <tr>
        <th>Weight</th>
        <td><%=CAPWeightKG.Text %> kg</td>
      </tr>
      <tr>
        <th>Fuel Tank</th>
        <td><%=CAPFuelTankCapacityLitres.Text %> litres</td>
      </tr>
    </table>
  </div>
</section>
<% Else If _cogCmsNewCarModel.TechnicalData.Any() %>

<hr />
<section class="section">
  <div class="container">
    <h2 class="heading_subtitle">CMS Technical Details</h2>
    <table>
      <% For Each technicalDataItem In _cogCmsNewCarModel.TechnicalData %>
      <tr>
        <th><%=technicalDataItem.Label%></th>
        <td><%=technicalDataItem.Value%></td>
      </tr>
      <% Next %>
    </table>
  </div>
</section>
<% End If %>