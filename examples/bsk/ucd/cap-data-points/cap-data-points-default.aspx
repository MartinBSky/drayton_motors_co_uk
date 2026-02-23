<article class="flex-c-col gap-3 text-center h-100 justify-content-around position-relative">
    <div class="flex-c-col gap-3 text-center w-100">
        <!-- CAP Data Points : START -->
        <div class="py-4 my-3 border-top border-bottom row row-cols-2 row-cols-sm-4 row-cols-lg-2 row-cols-xxl-4 justify-content-between col-xxl-10">
            <bsk-cap-data-point class="flex-c mb-lg-3 mb-xxl-0 p-0"
                data-title="Mileage"
                fa-icon="fa-solid fa-clouds"
                data-value="<%=Mileage.Text%>"
                data-unit="miles">
            </bsk-cap-data-point>
            <bsk-cap-data-point class="flex-c mb-lg-3 mb-xxl-0 p-0"
                data-title="Reg Year"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/fuel.png"
                data-value="<%=RegYear.Text %> (<%=RegPlate.Text %>)">
            </bsk-cap-data-point>
            <bsk-cap-data-point class="flex-c mb-lg-3 mb-xxl-0 p-0"
                data-title="Transmission"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/fuel.png"
                data-value="<%=Transmission.Text%>"
                data-unit="miles">
            </bsk-cap-data-point>
            <bsk-cap-data-point class="flex-c mb-lg-3 mb-xxl-0 p-0"
                data-title="Transmission"
                img-src="https://bluesky.sirv.com/Websites/cog_boilerplate/Icons/fuel.png"
                data-value="<%=Transmission.Text%>"
                data-unit="miles">
            </bsk-cap-data-point>
        </div>
        <!-- CAP Data Points : END -->
    </div>
</article>