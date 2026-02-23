<section class="py-5">
  <div class="container">       
    <bsk-article-full-width title="Summary">
      <span slot="article-icons" class="flex-c flex-wrap gap-3">
          <bsk-article-icon title="Last MOT" img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/tools.png" card-text="~"></bsk-article-icon>
          <bsk-article-icon title="Last Service" img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/oil-can.png" card-text="~"></bsk-article-icon>
          <bsk-article-icon title="Registration date" img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/shield-check.png" card-text="~"></bsk-article-icon>
          <bsk-article-icon title="Previous owners" img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/key.png" card-text="~"></bsk-article-icon>
      </span>
  </bsk-article-full-width> 
      <div class="row">
      <div class="col-md-6 p-0 p-lg-5">
        <table class="table w-100">
          <tr>
            <th scope="row">Reg date</th>
            <td>
              <%=RegYear.Text%>
            </td>
          </tr>
          <tr>
            <th scope="row">Transmission</th>
            <td>
              <%=Transmission.Text%>
            </td>
          </tr>
          <tr>
            <th scope="row">Mileage</th>
            <td>
              <%=Mileage.Text%>
            </td>
          </tr>
          <tr>
            <th scope="row">Seats</th>
            <td>
              <%=Seats.Text%>
            </td>
          </tr>
          <tr>
            <th scope="row">Emissions</th>
            <td>
              Band <%=TaxBand.Text%>
            </td>
          </tr>
          <tr>
            <th scope="row">Body style</th>
            <td>
              <%=BodyType.Text%>
            </td>
          </tr>
        </table>
      </div>


      <div class="col-md-6 p-0 p-lg-5">
        <table class="table w-100">
          <tr>
            <th scope="row">Fuel type</th>
            <td>
              <%=FuelType.Text%>
            </td>
          </tr>
          <tr>
            <th scope="row">Doors</th>
            <td>
              <%=Doors.Text%>
            </td>
          </tr>
          <tr>
            <th scope="row">Colour</th>
            <td>
              <%=ColourGroup.Text%>
            </td>
          </tr>
          <tr>
            <th scope="row">Tax</th>
            <td>
              <%=TaxCost.Text%>
            </td>
          </tr>
          <tr>
            <th scope="row">CO2</th>
            <td>
              <%=CO2.Text%>
            </td>
          </tr>
          <tr>
            <th scope="row">Fuel economy</th>
            <td>
              <%=UrbanMPG.Text%>mpg
            </td>
          </tr>
         
        </table>
      </div>
    </div>
  </div>
</section>
