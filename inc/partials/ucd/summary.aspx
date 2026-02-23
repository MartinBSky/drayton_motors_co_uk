<section class="py-5">
    <div class="container">
        <bsk-article-full-width title="Vehicle Summary">
            <span slot="article-icons"
                class="flex-c flex-wrap gap-3">
                <bsk-article-icon title="Last MOT"
                    img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/tools.png"
                    card-text="~"></bsk-article-icon>
                <bsk-article-icon title="Last Service"
                    img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/oil-can.png"
                    card-text="~"></bsk-article-icon>
                <bsk-article-icon title="Registration date"
                    img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/shield-check.png"
                    card-text="~">
                </bsk-article-icon>
                <bsk-article-icon title="Previous owners"
                    img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/key.png"
                    card-text="~">
                </bsk-article-icon>
            </span>
            <span slot="article-bottom">
                <bsk-specs-table row-cols="row-cols-sm-2 row-cols-lg-3"
                    specs='{
    "Reg date": "<%=RegYear.Text%>",
    "Transmission": "<%=Transmission.Text%>",
    "Mileage": "<%=Mileage.Text%>",
    "Seats": "<%=Seats.Text%>",
    "Emissions": "Band <%=TaxBand.Text%>",
    "Body style": "<%=BodyType.Text%>",
    "fuelType": "<%=FuelType.Text%>",
    "doors": "<%=Doors.Text%>",
    "colour": "<%=ColourGroup.Text%>",
    "tax": "<%=TaxCost.Text%>",
    "co2": "<%=CO2.Text%>",
    "fuelEconomy": "<%=UrbanMPG.Text%>mp"
  }'>
                </bsk-specs-table>
            </span>
        </bsk-article-full-width>
    </div>
</section>