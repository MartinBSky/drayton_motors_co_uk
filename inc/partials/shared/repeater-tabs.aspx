<section class="bg-light section-py-1 border-bottom">
    <div class="container">
        <h2 class="h1 text-center mb-4">Tabbed Vehicle Repeater</h2>
        <div class="row justify-content-center gap-3 mb-5">
            <bsk-repeater-tab-button hardcodedquery="COGFranchiseApproved=True"
                btn-text="Approved Used"
                btn-active="true"
                view-all-url="/approved-used/"
                view-all-text="View All Approved Used Vehicles">
            </bsk-repeater-tab-button>
            <bsk-repeater-tab-button hardcodedquery="COGMileageTo=2000"
                btn-text="Nearly New">
            </bsk-repeater-tab-button>
            <bsk-repeater-tab-button hardcodedquery="COGIsVan=true"
                btn-text="Commercial Vehicles"
                view-all-url="/used-cars/?COGIsVan=true"
                view-all-text="View All Used Commercial Vehicles">
            </bsk-repeater-tab-button>
        </div>
        <asp:UpdatePanel ID="CarouselUpdate"
            runat="server">
            <ContentTemplate>
                <!-- Carousel to display the selected data -->
                <bsk-standard-carousel unique-target="one-slider"
                    xxl-items="4"
                    arrows="true"
                    dots="true"
                    rm-repeater="true">
                    <span slot="cards">
                        <cog:cogdynamicrepeater_v1 id="Repeater1_Carousel"
                            runat="server"
                            datatype="UsedCarData"
                            carsperpage="8"
                            template="/COGTemplates/Vehicles/CarRepeat.ascx"
                            emptyTemplate="/COGTemplates/Vehicles/CarRepeatEmpty.ascx" />
                    </span>
                </bsk-standard-carousel>
                <!-- Hidden button for postback (used to trigger the postback event) -->
                <asp:Button ID="btnHidden"
                    runat="server"
                    Style="display: none;" />
            </ContentTemplate>
        </asp:UpdatePanel>
        <bsk-repeater-view-all></bsk-repeater-view-all>
    </div>
</section>
<!--#include file="/inc/modules/template-logic/dynamic-repeater-tabs.aspx" -->