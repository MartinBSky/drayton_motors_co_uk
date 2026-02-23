<section class="container-fluid px-0">
    <bsk-opening-hours is="tabs"
        tab-one="Sales"
        tab-two="Rental"
        tab-three="Service"
        class="d-block bg-light py-5">
        <!-- dealership location one : START -->
        <span slot="card-one">
            <bsk-opening-hours-card title="Sales"
                is="tabs">
                <span slot="address">
                    <bsk-location-address address="Boilerplate UI,123 Somewhere Street, Town,City,CH34 F45">
                    </bsk-location-address>
                </span>
                <span slot="contact">
                    <bsk-location-contact telephone="01284 623127"></bsk-location-contact>
                </span>
                <span slot="table">
                    <bsk-location-hours monday="09:30 - 20:00"
                        tuesday="09:30 - 20:00"
                        wednesday="09:30 - 20:00"
                        thursday="09:30 - 20:00"
                        friday="09:30 - 20:00"
                        saturday="09:30 - 20:00"
                        sunday="09:30 - 20:00">
                    </bsk-location-hours>
                </span>
            </bsk-opening-hours-card>
        </span>
        <!-- dealership location one : END -->
        <!-- dealership location two : START -->
        <span slot="card-two">
            <bsk-opening-hours-card title="Rental"
                is="tabs">
                <span slot="address">
                    <bsk-location-address address="Boilerplate UI,123 Somewhere Street, Town,City,CH34 F45">
                    </bsk-location-address>
                </span>
                <span slot="contact">
                    <bsk-location-contact telephone="01284 623127"></bsk-location-contact>
                </span>
                <span slot="table">
                    <bsk-location-hours monday="09:30 - 20:00"
                        tuesday="09:30 - 20:00"
                        wednesday="09:30 - 20:00"
                        thursday="09:30 - 20:00"
                        friday="09:30 - 20:00"
                        saturday="09:30 - 20:00"
                        sunday="09:30 - 20:00">
                    </bsk-location-hours>
                </span>
            </bsk-opening-hours-card>
        </span>
        <!-- dealership location two : END -->
        <!-- dealership location three : START -->
        <span slot="card-three">
            <bsk-opening-hours-card title="Service"
                is="tabs">
                <span slot="address">
                    <bsk-location-address address="Boilerplate UI,123 Somewhere Street, Town,City,CH34 F45">
                    </bsk-location-address>
                </span>
                <span slot="contact">
                    <bsk-location-contact telephone="01284 623127"></bsk-location-contact>
                </span>
                <span slot="table">
                    <bsk-location-hours monday="09:30 - 20:00"
                        tuesday="09:30 - 20:00"
                        wednesday="09:30 - 20:00"
                        thursday="09:30 - 20:00"
                        friday="09:30 - 20:00"
                        saturday="09:30 - 20:00"
                        sunday="09:30 - 20:00">
                    </bsk-location-hours>
                </span>
            </bsk-opening-hours-card>
        </span>
        <!-- dealership location three : END -->
        <span slot="iframe">
            <iframe class="w-100 mw-100"
                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2414.686867880462!2d-2.006985823016344!3d52.755884218738295!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x487a0b38e9898b17%3A0xa461df485a3af42b!2sCannock%20Chase%20AONB!5e0!3m2!1sen!2suk!4v1689176037347!5m2!1sen!2suk"
                width="600"
                height="450"
                style="border:0;"
                allowfullscreen=""
                loading="lazy"
                referrerpolicy="no-referrer-when-downgrade"></iframe>
        </span>
    </bsk-opening-hours>
</section>