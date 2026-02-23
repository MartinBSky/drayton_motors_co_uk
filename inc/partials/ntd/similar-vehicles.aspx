<div class="container-fluid">
    <h2 class="h1 mb-4">Similar Vehicles</h2>
</div>
<%--
COGDynamicNumberOfResults.hardcodedquery = "COGMODEL=" + _cogCmsNewModel.DataModel
COGDynamicNumberOfResults.LoadData()
--%>
<COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResults"
    runat="server"
    visible="False" />
<!-- Featured Cars : START -->
<% If COGDynamicNumberOfResults.NumberOfResults <> 0 Then%>
<section class="py-2 py-md-6">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="text-center mb-4">View Stock</h2>
            <p>We can deliver your vehicle straight to your door.</p>
            <p><a href="/search/"
                    class="btn btn-secondary">View all stock</a></p>
        </div>
        <%--
      Repeater_Carousel.hardcodedquery = "COGModel=" + _cogCmsNewModel.DataModel
      Repeater_Carousel.LoadUsedCarData()
      --%>
        <bsk-standard-carousel unique-target="one-slider"
            xxl-items="4"
            arrows="true"
            dots="true"
            rm-repeater="true">
            <span slot="cards">
                <cog:cogdynamicrepeater_v1 id="Repeater_Carousel"
                    runat="server"
                    datatype="UsedCarData"
                    carsperpage="8"
                    template="/COGTemplates/Vehicles/FeaturedCars.ascx"
                    ShowOnlyCarsWithImages="True" />
            </span>
        </bsk-standard-carousel>
    </div>
</section>
<% End If %>
<!-- Featured Cars : END -->