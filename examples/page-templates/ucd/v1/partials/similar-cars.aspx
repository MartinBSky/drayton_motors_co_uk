<%
    If Repeater_Carousel.GetCount = 0 Then
      YouMightLike.Visible = False
    End If
%>
<asp:Panel runat="server"
    ID="YouMightLike">
    <section class="py-5 bg-light">
        <div class="container">
            <h2 class="text-center mb-5">Similar To This</h2>
            <div class="row">
                <div class="col">
                    <div class="carousel carousel_vehicles">
                        <COG:COGDynamicRepeater_V1 id="Repeater_Carousel"
                            ShowSimilar="True"
                            runat="server"
                            RandomizeResults="true"
                            carsperpage="12"
                            template="/COGTemplates/Vehicles/FeaturedCars.ascx"
                            DealersToInclude="764"
                            ShowCodeWeaverAPI="True" />
                    </div>
                </div>
            </div>
            <div class="justify-content-center d-flex mt-4">
                <a href="/search/"
                    class="btn btn-primary col-auto">View All stock</a>
            </div>
        </div>
    </section>
</asp:Panel>