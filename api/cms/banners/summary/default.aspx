<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<form id="form1"
    runat="server">
    <asp:ScriptManager ID="ScriptManager1"
        runat="server"></asp:ScriptManager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script bsk-data-response="details"
        type="application/json">
        {
            "bannerFolderNames": [
                "Page load pop-up alert",
                "Home",
                "Mercedes-Benz",
                "Spotlights",
                "Demo Home"
            ],
            "allBannerTags": []
        }
    </script>
</form>