<%
    If Repeater_Carousel.GetCount = 0 Then
      YouMightLike.Visible = False
    End If
%>
<asp:Panel runat="server"
    ID="YouMightLike">
    <div class="container">
        <div class="row">
            <div class="col">
                <div class="carousel carousel_vehicles">
                    <COG:COGDynamicRepeater_V1 id="Repeater_Carousel"
                        ShowSimilar="True"
                        runat="server"
                        RandomizeResults="true"
                        carsperpage="12"
                        template="/COGTemplates/Vehicles/FeaturedCars.ascx" />
                </div>
            </div>
        </div>
    </div>
</asp:Panel>