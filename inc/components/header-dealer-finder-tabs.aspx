<bsk-dealer-finder tabs="ford,peugeot,fiat,ineos,hiq,nissan"
    offset-top="15vh"
    offset-top-mob="7vh"
    row-cols="row-cols-3 row-cols-xl-auto">
    <div slot="ford">
        <bsk-remove-repeater-div class="row">
            <COG:COGDealerRepeater_V2 ID="FindUsRepeater2"
                runat="server"
                Template="/COGTemplates/Dealer/DealerFinder.ascx"
                OrderByField="GenericHTML14"
                DealersToInclude="8685,8719,8720,8761" />
        </bsk-remove-repeater-div>
    </div>
    <div slot="peugeot">
        <bsk-remove-repeater-div class="row">
            <COG:COGDealerRepeater_V2 ID="FindUsRepeater3"
                runat="server"
                Template="/COGTemplates/Dealer/DealerFinder.ascx"
                DealersToInclude="8685,8719,8720,8761" />
        </bsk-remove-repeater-div>
    </div>
    <div slot="fiat">
        <bsk-remove-repeater-div class="row">
            <COG:COGDealerRepeater_V2 ID="FindUsRepeater4"
                runat="server"
                Template="/COGTemplates/Dealer/DealerFinder.ascx"
                DealersToInclude="8685,8719,8720,8761" />
        </bsk-remove-repeater-div>
    </div>
    <div slot="ineos">
        <bsk-remove-repeater-div class="row">
            <COG:COGDealerRepeater_V2 ID="FindUsRepeater5"
                runat="server"
                Template="/COGTemplates/Dealer/DealerFinder.ascx"
                DealersToInclude="8685,8719,8720,8761" />
        </bsk-remove-repeater-div>
    </div>
    <div slot="hiq">
        <bsk-remove-repeater-div class="row">
            <COG:COGDealerRepeater_V2 ID="FindUsRepeater6"
                runat="server"
                Template="/COGTemplates/Dealer/DealerFinder.ascx"
                DealersToInclude="8685,8719,8720,8761" />
        </bsk-remove-repeater-div>
    </div>
    <div slot="nissan">
        <bsk-remove-repeater-div class="row">
            <COG:COGDealerRepeater_V2 ID="FindUsRepeater7"
                runat="server"
                Template="/COGTemplates/Dealer/DealerFinder.ascx"
                DealersToInclude="8685,8719,8720,8761" />
        </bsk-remove-repeater-div>
    </div>
</bsk-dealer-finder>