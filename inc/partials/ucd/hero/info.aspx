<h1 id="used-details-title" class="card-title h3"><%=RegYear.Text%> <%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%> (<%=Mileage.Text%> miles)</h1>
<div class="price">
  <% If DiscountPrice.Text = "~" Then %>
    <span class="ml-1 h5 font-weight-bolder text-primary">
      <strong>
        &pound;<%=Price.Text %>
      </strong>
      <% If Vat.Text <> "~" Then %>
        <small><%=Vat.Text %></small>
      <% End If %>
    </span>
  <% Else %>
    <% If CInt(DiscountPrice.Text) <= CInt(Price.Text) Then %>
      <span>
        &pound;<%=Price.Text %>
        <% If Vat.Text <> "~" Then %>
          <small>
            <%=Vat.Text %>
          </small>
        <% End If %>
      </span>
    <% Else %>
      <del class="lg font-weight-bold text-grey-350">&pound;<%=DiscountPrice.Text%></del>
      <span class="ml-1 h5 text-primary">
        <strong>
          &pound;<%=Price.Text%><% If Vat.Text <> "~" Then %><small><%=Vat.Text %></small><% End If %></span>
        </strong>
      <span class="sm ml-1">Save &pound;<%=(Format(DiscountPrice.Text - Price.Text, "###,##"))%></span>
    <% End If %>
  <% End If %>
</div>
<h2 class="h4">Key vehicle features</h2>
<table>
  <tbody class="row">
    <tr class="col-12 col-sm-6 col-md-12 col-xl-6">
      <th scope="row">Mileage</th>
      <td><%=Mileage.Text%> miles</td>
    </tr>
    <tr class="col-12 col-sm-6 col-md-12 col-xl-6">
      <th scope="row">Reg Year</th>
      <td><%=RegYear.Text %> (<%=RegPlate.Text %>)</td>
    </tr>
    <tr class="col-12 col-sm-6 col-md-12 col-xl-6">
      <th scope="row">Fuel Type</th>
      <td><%=FuelType.Text%></td>
    </tr>
    <tr class="col-12 col-sm-6 col-md-12 col-xl-6">
      <th scope="row">Transmission</th>
      <td><%=Transmission.Text%></td>
    </tr>
    <tr class="col-12 col-sm-6 col-md-12 col-xl-6">
      <th scope="row">Colour</th>
      <td><%=Colour.Text%></td>
    </tr>
    <tr class="col-12 col-sm-6 col-md-12 col-xl-6">
      <th scope="row">Body type</th>
      <td><%=BodyType.Text%></td>
    </tr>
    <tr class="col-12 col-sm-6 col-md-12 col-xl-6">
      <th scope="row">Registration</th>
      <td><%=RegNumber.Text%></td>
    </tr>
    <tr class="col-12 col-sm-6 col-md-12 col-xl-6">
      <th scope="row">CO2 Emissions</th>
      <td><%=CO2.Text%> g/km</td>
    </tr>
    <tr class="col-12 col-sm-6 col-md-12 col-xl-6">
      <th scope="row">MPG (Combined)</th>
      <td><%=MPG.Text%> mpg</td>
    </tr>
    <tr class="col-12 col-sm-6 col-md-12 col-xl-6">
      <th scope="row">Tax Costs / VED</th>
      <td>&pound;<%=TaxCost.Text%><span class="visually-hidden">Pounds</span> per year</td>
    </tr>
  </tbody>
</table>



<div class="widget" id="paypal-reserve">
  <h3>Reserve Vehicle</h3>
  <p>Click to reserve this vehicle online for just £???</p>
  <p><a href="/reserve/?Stock_ID=<%=Stock_ID.Text%>" class="btn btn-primary gtm-track--btn_reserve">Reserve This Car</a></p>
</div>

<%
  DealerPhone.DealerID = DealerID.Text
  DealerPhone.LoadData()
%>

<p class="tel">Call Us: <strong><COG:COGDealerRepeater_V1 ID="DealerPhone" runat="server" Template="/COGTemplates/Dealer/DealerTelephone.ascx" /></strong></p>
<COG:COGVehicleViewCount
  ID="VehicleViewCount"
  runat="server"
  EndingStringSingular=" person viewing this vehicle"
  EndingStringPlural=" people viewing this vehicle"
  GetVehicleCount="True"
  RefreshResults="true"
  IncrementVehicleCount="True"
/>