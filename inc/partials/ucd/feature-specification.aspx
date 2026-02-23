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
              </ul><ul class="full-spec end"><li><%=BreakDownList(x)%></li>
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


  <div class="container">
    <article class="ucd-features w-100 p-lg-5 py-2 d-flex flex-column align-items-center">
      <div class="ucd-features__accordion w-100 accordion accordion-flush" id="accordionFlushUCD">
    
        <div class="accordion-item">
          <h2 class="accordion-header " id="Interior-heading">
            <button class="accordion-button py-4 fw-bold text-uppercase" type="button"
              data-bs-toggle="collapse" data-bs-target="#collapseInterior" aria-expanded="false"
              aria-controls="collapseInterior">
              Interior
            </button>
          </h2>
          <div id="collapseInterior" class="accordion-collapse collapse show"
            aria-labelledby="Interior-heading" data-bs-parent="#accordionFlushUCD">
            <div class="InteriorOptionsTab accordion-body  text-white border-0 py-5">
    
            </div>
          </div>
        </div>
    
        <div class="accordion-item">
          <h2 class="accordion-header" id="Exterior-heading">
            <button class="accordion-button collapsed py-4 fw-bold text-uppercase" type="button"
              data-bs-toggle="collapse" data-bs-target="#collapseExterior" aria-expanded="false"
              aria-controls="collapseExterior">
              Exterior
            </button>
          </h2>
          <div id="collapseExterior" class="accordion-collapse collapse" aria-labelledby="Exterior-heading"
            data-bs-parent="#accordionFlushUCD">
            <div class="ExteriorOptionsTab accordion-body  text-white border-0 py-5">
            </div>
          </div>
        </div>
    
        <div class="accordion-item">
          <h2 class="accordion-header" id="DriverConvenience-Heading">
            <button class="accordion-button collapsed py-4 fw-bold text-uppercase" type="button"
              data-bs-toggle="collapse" data-bs-target="#collapseDriverConvenience" aria-expanded="false"
              aria-controls="collapseDriverConvenience">
              Driver Convenience
            </button>
          </h2>
          <div id="collapseDriverConvenience" class="accordion-collapse collapse"
            aria-labelledby="DriverConvenience-Heading" data-bs-parent="#accordionFlushUCD">
            <div class="DriverConvenienceOptionsTab accordion-body  text-white border-0 py-5">
    
            </div>
          </div>
        </div>
        <div class="accordion-item">
          <h2 class="accordion-header" id="Safety-Heading">
            <button class="accordion-button collapsed py-4 fw-bold text-uppercase" type="button"
              data-bs-toggle="collapse" data-bs-target="#collapseSafety" aria-expanded="false"
              aria-controls="collapseSafety">
              Safety
            </button>
          </h2>
          <div id="collapseSafety" class="accordion-collapse collapse"
            aria-labelledby="Safety-Heading" data-bs-parent="#accordionFlushUCD">
            <div class="SafetyOptionsTab accordion-body  text-white border-0 py-5">
    
            </div>
          </div>
        </div>
        <div class="accordion-item">
          <h2 class="accordion-header" id="Security-Heading">
            <button class="accordion-button collapsed py-4 fw-bold text-uppercase" type="button"
              data-bs-toggle="collapse" data-bs-target="#collapseSecurity" aria-expanded="false"
              aria-controls="collapseSecurity">
              Security
            </button>
          </h2>
          <div id="collapseSecurity" class="accordion-collapse collapse"
            aria-labelledby="Security-Heading" data-bs-parent="#accordionFlushUCD">
            <div class="SecurityOptionsTab accordion-body  text-white border-0 py-5">
              <i></i>
            </div>
          </div>
        </div>
      </div>
    
    </article>
    
    
    <% Dim strOptions As String = Options.Text
    strOptions = Replace(strOptions, "[Interior]", "</span></li></ul><span class='strOptionsTitle'>Interior</span><ul class='strOptionsUL'><li><span><i class='fa-light fa-check me-2'></i>")
      strOptions = Replace(strOptions, "[Exterior]", "</span></li></ul><span class='strOptionsTitle'>Exterior</span><ul class='strOptionsUL'><li><span><i class='fa-light fa-check me-2'></i>")
    strOptions = Replace(strOptions, "[DriverConvenience]", "</span></li></ul><span class='strOptionsTitle'>Driver Convenience</span><ul class='strOptionsUL'><li><span><i class='fa-light fa-check me-2'></i>")
    strOptions = Replace(strOptions, "[Safety]", "</span></li></ul><span class='strOptionsTitle'>Safety</span><ul class='strOptionsUL'><li><span><i class='fa-light fa-check me-2'></i>")
    strOptions = Replace(strOptions, "[Security]", "</span></li></ul><span class='strOptionsTitle'>Security</span><ul class='strOptionsUL'><li><span><i class='fa-light fa-check me-2'></i>")
    strOptions = Replace(strOptions, ",", "<li><span><i class='fa-light fa-check me-2'></i>")%>
    <div class="strOptionsHold" style="display: none"> <%=strOptions%> </div>
    <script>
      $(".strOptionsHold .strOptionsTitle").each(function (i) {
      var strOptionsTitle = $(this).text();
      var strOptionsTitleClass = $(this).text().replace(/ /g, '');
      var strOptionsUL = $(this).nextAll(".strOptionsUL:eq(0)").html();
      $("." + strOptionsTitleClass + "OptionsTab").append("<ul class='full-spec'>" + strOptionsUL + "</ul>");
    });
    </script>
  </div>