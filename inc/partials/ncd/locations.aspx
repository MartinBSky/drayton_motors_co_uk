<div class="container-fluid pt-4">
    <h2 class="h1">Locations Repeater</h2>
</div>
<section class="bg-white text-dark py-5">
    <div class="container">
        <h2 class="fw-bold mb-4 w-100 text-center">Our locations</h2>
        <bsk-dealership-card-group>
            <span slot="cards">
                <COG:COGDealerRepeater_V2 ID="FindUsRepeater"
                    runat="server"
                    Template="/COGTemplates/Dealer/FindUsRepeater.ascx" />
            </span>
        </bsk-dealership-card-group>
    </div>
</section>