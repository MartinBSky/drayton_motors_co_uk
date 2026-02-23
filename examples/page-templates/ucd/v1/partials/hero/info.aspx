<article class="flex-c-col gap-3 text-center h-100 justify-content-around position-relative">
    <div class="flex-c-col gap-3 text-center w-100">
        <!-- Vehicle Titles and Price : START -->
        <h1 class="card-title lg-sm mb-0 position-relative">
            <span class="position-relative"><%=RegYear.Text%> <%=Manufacturer.Text%> <%=Model.Text%>
                <span class="position-absolute"
                    style="top: -0.5rem;right: -3rem;">
                    <bsk-shortlist-local-heart class="position-relative"
                        data="<%= PropObj %>"
                        child-class="text-dark"></bsk-shortlist-local-heart>
                </span>
            </span>
            <br>
            <span class="h4 mb-0">(<%=Mileage.Text%> miles)</span>
        </h1>
        <h3 class="h2 mb-0 fw-bold">£20,000</h3>
        <!-- Vehicle Titles and Price : END -->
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
    <!-- CTAS : START -->
    <div class="ucd-ctas-group d-grid col-12 col-sm-9 col-md-7 col-lg-10 col-xxl-8 mx-auto">
        <a href="#finance"
            class="btn btn-dark mb-2">View Finance Options</a>
        <a href="#"
            class="btn btn-primary gtm-track--btn_reserve mb-2">
            Reserve for £99
        </a>
        <a href="#"
            class="btn btn-primary gtm-track--btn_finance mb-2">
            Buy Online
        </a>
        <a href="/contact-us/?Enquiry_type=Book an Appointment"
            class="btn btn-primary mb-2">Book Appointment</a>
        <div class="w-100 pt-2 pt-lg-0 mb-2">
            <%
      DealerPhone.DealerID = "8685"
      DealerPhone.LoadData()
      %>
            <i class="fa-regular fa-phone me-1"></i>
            Call us on
            <!-- <a href="tel:01522508650" class="fw-bold">01522 508 650</a> -->
            <COG:COGDealerRepeater_V1 ID="DealerPhone"
                runat="server"
                Template="/COGTemplates/Dealer/DealerTelephone.ascx" />
        </div>
    </div>
    <!-- CTAS : END -->
</article>