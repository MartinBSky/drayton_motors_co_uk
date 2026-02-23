<section class="container-xxl py-5">
    <bsk-cap-data-point-group>
        <span slot="cards">
            <bsk-cap-data-point is="card"
                data-title="Fuel Type"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/fuel.png"
                data-value="<%=FuelType.Text%>"
                data-unit=""
                animate="false">
            </bsk-cap-data-point>
            <bsk-cap-data-point is="card"
                data-title="Transmission"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/gearstick.png"
                data-value="<%=Transmission.Text%>"
                data-unit=""
                animate="false">
            </bsk-cap-data-point>
            <bsk-cap-data-point is="card"
                data-title="Body style"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/bodytype.png"
                data-value="<%=BodyType.Text%>"
                data-unit=""
                animate="false">
            </bsk-cap-data-point>
            <bsk-cap-data-point is="card"
                data-title="Colour"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/colour.png"
                data-value="<%=ColourGroup.Text%>"
                data-unit=""
                animate="false">
            </bsk-cap-data-point>
            <bsk-cap-data-point is="card"
                data-title="Seats"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/seats.png"
                data-value="<%=Seats.Text%>"
                data-unit=""
                animate="false">
            </bsk-cap-data-point>
            <bsk-cap-data-point is="card"
                data-title="Insurance"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/small-shield.png"
                data-value="~"
                data-unit=""
                animate="false">
            </bsk-cap-data-point>
            <bsk-cap-data-point is="card"
                data-title="Tax"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/small-calender.png"
                data-value="<%=TaxBand.Text%>"
                data-unit=""
                animate="false">
            </bsk-cap-data-point>
            <bsk-cap-data-point is="card"
                data-title="C02"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/co2.png"
                data-value="<%=CO2.Text%>"
                data-unit="g/km"
                animate="false">
            </bsk-cap-data-point>
            <bsk-cap-data-point is="card"
                data-title="Fuel economy"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/fuel-gauge.png"
                data-value="<%=MPG.Text%>"
                data-unit="MPG"
                animate="false">
            </bsk-cap-data-point>
        </span>
    </bsk-cap-data-point-group>
</section>