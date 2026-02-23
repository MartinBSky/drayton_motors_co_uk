<div class="container">
    <div class="row">
        <div class="col">
            <h2>Technical information</h2>
            <table>
                <tr>
                    <th scope="row">0-60 time</th>
                    <td><%=Acceleration0To60.Text%></td>
                </tr>
                <tr>
                    <th scope="row">BHP</th>
                    <td><%=BHP.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Torque</th>
                    <td><%=Torque.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Max Speed (mph)</th>
                    <td><%=MaxSpeedMPH.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Aspiration</th>
                    <td><%=Aspiration.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Drive Axle</th>
                    <td><%=DriveAxle.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Engine Size</th>
                    <td><%=EngineSize.Text%></td>
                </tr>
                <tr>
                    <th scope="row">MPG (urban)</th>
                    <td><%=UrbanMPG.Text%></td>
                </tr>
                <tr>
                    <th scope="row">MPG (extra urban)</th>
                    <td><%=ExtraUrbanMPG.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Height (mm)</th>
                    <td><%=HeightMM.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Length (mm)</th>
                    <td><%=LengthMM.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Width (mm)</th>
                    <td><%=WidthMM.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Kerb Weight</th>
                    <td><%=KerbWeight.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Gross Weight</th>
                    <td><%=GrossWeight.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Market Segment</th>
                    <td><%=MarketSegment.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Bore</th>
                    <td><%=Bore.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Stroke</th>
                    <td><%=Stroke.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Cylinders</th>
                    <td><%=Cylinders.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Fuel Delivery</th>
                    <td><%=FuelDelivery.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Drive Type</th>
                    <td><%=DriveType.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Engine Location</th>
                    <td><%=EngineLocation.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Forward Gears</th>
                    <td><%=ForwardGears.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Seats</th>
                    <td><%=Seats.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Valves Per Cylinder</th>
                    <td><%=ValvesPerCylinder.Text%></td>
                </tr>
                <tr>
                    <th scope="row">Tax Band</th>
                    <td><%=TaxBand.Text%></td>
                </tr>
            </table>
            <h2>Full vehicle specification</h2>
            <%
        'Splits options list into two (for columns)'
        Dim BreakDownList As String() = Options.Text.Split({", "}, StringSplitOptions.RemoveEmptyEntries)
        %>
            <ul class="full-spec">
                <% For x As Integer = 0 To UBound(BreakDownList)%>
                <% If x = ( Math.Round( (UBound(BreakDownList) / 2)+1 ) ) %>
            </ul>
            <ul class="full-spec end">
                <li><%=BreakDownList(x)%></li>
                <% Else %>
                <li><%=BreakDownList(x)%></li>
                <% End If %>
                <% Next %>
            </ul>
            <% If Notes.Text <> "~" Then%>
            <p><%=Notes.Text%></p>
            <% End If%>
        </div>
    </div>
</div>