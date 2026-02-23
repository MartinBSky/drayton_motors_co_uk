<bsk-dealer-finder offset-top="15vh"
    offset-top-mob="7vh"
    row-cols="row-cols-3 row-cols-xl-auto">
    <div slot="dealerships">
        <bsk-remove-repeater-div class="row">
            <COG:COGDealerRepeater_V2 ID="FindUsRepeater2"
                runat="server"
                Template="/COGTemplates/Dealer/DealerFinder.ascx"
                OrderByField="GenericHTML14"
                DealersToInclude="8685,8719,8720,8761" />
        </bsk-remove-repeater-div>
    </div>
</bsk-dealer-finder>