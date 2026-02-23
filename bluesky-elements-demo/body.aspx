<div class="container-fluid px-0">
    <div class="px-4 py-4 mb-2 mb-md-5 text-center bg-dark text-white">
        <h1 class="display-5 fw-bold mb-3">Vehicle Card Components</h1>
        <div class="col-lg-6 mx-auto">
            <p class="lead mb-4">Bluesky Elements demo page with vehicle repeater components. Grid and list styles for
                each sub-component.</p>
            <div class="d-grid gap-2 d-sm-flex justify-content-sm-center">
                <button class="btn text-capitalize"
                    :class="store.ucr.gridType == 'grid' ? 'btn-outline-primary' : 'btn-outline-success'"
                    @click.prevent="store.ucr.toggleGridType">Toggle {{store.ucr.gridType == 'grid' ? 'list' : 'grid'}}
                    View</button>
            </div>
        </div>
    </div>
</div>

<bsk-ucr-grid>
    <bsk-vehicle-card theme="bp">

        <bsk-vehicle-card-img
            img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
            url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
            version="Sport" price="6500" monthly="250" stockid="7262" index="1">
        </bsk-vehicle-card-img>


        <bsk-vehicle-card-body>
            <bsk-vehicle-card-titles manufacturer="fiat" model="500" version="SE L S/S 5-Dr Estate">
            </bsk-vehicle-card-titles>
            <bsk-vehicle-card-pricing price="6500" monthly="250"></bsk-vehicle-card-pricing>


            <bsk-vehicle-card-specs specs="34230 miles, Petrol, Automatic, Automatic"
                icons="fas fa-tachometer-alt, fas fa-gas-pump, fas fa-cogs, fas fa-cogs, fas fa-cogs, fas fa-cogs">
            </bsk-vehicle-card-specs>

            <bsk-vehicle-card-actions url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat"
                model="500" version="Sport" price="6500" monthly="250" stockid="7262" index="1">
            </bsk-vehicle-card-actions>

        </bsk-vehicle-card-body>
    </bsk-vehicle-card>
    <bsk-vehicle-card theme="bp">

        <bsk-vehicle-card-img
            img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
            url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
            version="Sport" price="6500" monthly="250" stockid="7262" index="1">



            <bsk-vehicle-card-img-count img-count="32" has-video="true"></bsk-vehicle-card-img-count>

            <bsk-vehicle-card-sash text="reserved"></bsk-vehicle-card-sash>

        </bsk-vehicle-card-img>


        <bsk-vehicle-card-body>
            <bsk-vehicle-card-titles manufacturer="fiat" model="500" version="SE L S/S 5-Dr Estate">
            </bsk-vehicle-card-titles>
            <bsk-vehicle-card-pricing is="was-now-save" price="6500" monthly="250" was="10000" save="2000">
            </bsk-vehicle-card-pricing>

            <bsk-vehicle-card-specs specs="34230 miles, Petrol, Automatic"></bsk-vehicle-card-specs>

            <div class="d-grid align-items-center" style="grid-template-columns: 1fr auto;">
                <bsk-vehicle-card-location location-url="www.google.com" location="Bluesky, Coventry">
                </bsk-vehicle-card-location>
                <bsk-vehicle-card-icon icon="fa-regular fa-angle-right" url="test" circle="40px"
                    class="d-flex justify-content-end py-2 px-3 fs-4"></bsk-vehicle-card-icon>
            </div>


        </bsk-vehicle-card-body>
    </bsk-vehicle-card>
    <bsk-vehicle-card theme="bp">

        <bsk-vehicle-card-img
            img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
            url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
            version="Sport" price="6500" monthly="250" stockid="7262" index="1">
        </bsk-vehicle-card-img>


        <bsk-vehicle-card-body>
            <bsk-vehicle-card-titles manufacturer="fiat" model="500" version="SE L S/S 5-Dr Estate">
            </bsk-vehicle-card-titles>
            <bsk-vehicle-card-pricing price="6500" monthly="250"></bsk-vehicle-card-pricing>


            <bsk-vehicle-card-specs specs="34230 miles, Petrol, Automatic, Automatic"
                icons="fas fa-tachometer-alt, fas fa-gas-pump, fas fa-cogs, fas fa-cogs, fas fa-cogs, fas fa-cogs">
            </bsk-vehicle-card-specs>

            <bsk-vehicle-card-actions
                img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
                url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
                version="Sport" price="6500" monthly="250" stockid="7262" index="1"></bsk-vehicle-card-actions>

        </bsk-vehicle-card-body>
    </bsk-vehicle-card>
    <bsk-vehicle-card theme="bp">

        <bsk-vehicle-card-img
            img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
            url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
            version="Sport" price="6500" monthly="250" stockid="7262" index="1">
        </bsk-vehicle-card-img>


        <bsk-vehicle-card-body>
            <bsk-vehicle-card-titles manufacturer="fiat" model="500" version="SE L S/S 5-Dr Estate">
            </bsk-vehicle-card-titles>
            <bsk-vehicle-card-pricing price="6500" monthly="250"></bsk-vehicle-card-pricing>


            <bsk-vehicle-card-specs specs="34230 miles, Petrol, Automatic, Automatic"
                icons="fas fa-tachometer-alt, fas fa-gas-pump, fas fa-cogs, fas fa-cogs, fas fa-cogs, fas fa-cogs">
            </bsk-vehicle-card-specs>

            <bsk-vehicle-card-actions
                img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
                url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
                version="Sport" price="6500" monthly="250" stockid="7262" index="1"></bsk-vehicle-card-actions>

        </bsk-vehicle-card-body>
    </bsk-vehicle-card>
    <bsk-vehicle-card theme="bp">

        <bsk-vehicle-card-img
            img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
            url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
            version="Sport" price="6500" monthly="250" stockid="7262" index="1">
        </bsk-vehicle-card-img>


        <bsk-vehicle-card-body>
            <bsk-vehicle-card-titles manufacturer="fiat" model="500" version="SE L S/S 5-Dr Estate">
            </bsk-vehicle-card-titles>
            <bsk-vehicle-card-pricing price="6500" monthly="250"></bsk-vehicle-card-pricing>


            <bsk-vehicle-card-specs specs="34230 miles, Petrol, Automatic, Automatic"
                icons="fas fa-tachometer-alt, fas fa-gas-pump, fas fa-cogs, fas fa-cogs, fas fa-cogs, fas fa-cogs">
            </bsk-vehicle-card-specs>

            <bsk-vehicle-card-actions
                img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
                url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
                version="Sport" price="6500" monthly="250" stockid="7262" index="1"></bsk-vehicle-card-actions>

        </bsk-vehicle-card-body>
    </bsk-vehicle-card>
    <bsk-vehicle-card theme="bp">

        <bsk-vehicle-card-img
            img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
            url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
            version="Sport" price="6500" monthly="250" stockid="7262" index="1">
        </bsk-vehicle-card-img>


        <bsk-vehicle-card-body>
            <bsk-vehicle-card-titles manufacturer="fiat" model="500" version="SE L S/S 5-Dr Estate">
            </bsk-vehicle-card-titles>
            <bsk-vehicle-card-pricing price="6500" monthly="250"></bsk-vehicle-card-pricing>


            <bsk-vehicle-card-specs specs="34230 miles, Petrol, Automatic, Automatic"
                icons="fas fa-tachometer-alt, fas fa-gas-pump, fas fa-cogs, fas fa-cogs, fas fa-cogs, fas fa-cogs">
            </bsk-vehicle-card-specs>

            <bsk-vehicle-card-actions
                img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
                url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
                version="Sport" price="6500" monthly="250" stockid="7262" index="1"></bsk-vehicle-card-actions>

        </bsk-vehicle-card-body>
    </bsk-vehicle-card>
    <bsk-vehicle-card theme="bp">

        <bsk-vehicle-card-img
            img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
            url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
            version="Sport" price="6500" monthly="250" stockid="7262" index="1">
        </bsk-vehicle-card-img>


        <bsk-vehicle-card-body>
            <bsk-vehicle-card-titles manufacturer="fiat" model="500" version="SE L S/S 5-Dr Estate">
            </bsk-vehicle-card-titles>
            <bsk-vehicle-card-pricing price="6500" monthly="250"></bsk-vehicle-card-pricing>


            <bsk-vehicle-card-specs specs="34230 miles, Petrol, Automatic, Automatic"
                icons="fas fa-tachometer-alt, fas fa-gas-pump, fas fa-cogs, fas fa-cogs, fas fa-cogs, fas fa-cogs">
            </bsk-vehicle-card-specs>

            <bsk-vehicle-card-actions
                img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
                url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
                version="Sport" price="6500" monthly="250" stockid="7262" index="1"></bsk-vehicle-card-actions>

        </bsk-vehicle-card-body>
    </bsk-vehicle-card>
    <bsk-vehicle-card theme="bp">

        <bsk-vehicle-card-img
            img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
            url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
            version="Sport" price="6500" monthly="250" stockid="7262" index="1">
        </bsk-vehicle-card-img>


        <bsk-vehicle-card-body>
            <bsk-vehicle-card-titles manufacturer="fiat" model="500" version="SE L S/S 5-Dr Estate">
            </bsk-vehicle-card-titles>
            <bsk-vehicle-card-pricing price="6500" monthly="250"></bsk-vehicle-card-pricing>


            <bsk-vehicle-card-specs specs="34230 miles, Petrol, Automatic, Automatic"
                icons="fas fa-tachometer-alt, fas fa-gas-pump, fas fa-cogs, fas fa-cogs, fas fa-cogs, fas fa-cogs">
            </bsk-vehicle-card-specs>

            <bsk-vehicle-card-actions
                img-src="https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/"
                url="http://boilerplate.dev.cogplatform.co.uk/" regyear="2015" manufacturer="fiat" model="500"
                version="Sport" price="6500" monthly="250" stockid="7262" index="1"></bsk-vehicle-card-actions>

        </bsk-vehicle-card-body>
    </bsk-vehicle-card>
</bsk-ucr-grid>