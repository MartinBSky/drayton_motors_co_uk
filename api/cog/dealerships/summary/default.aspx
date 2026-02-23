<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<form id="form1"
    runat="server">
    <COG:COGDealerRepeater_V2 ID="FindUsRepeater"
        runat="server"
        Template="/COGTemplates/Dealer/FindUsRepeater_JSON.ascx"
        DealerIDFromQueryString="True" />
</form>