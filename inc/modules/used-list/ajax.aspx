<%@ Page Language="VB" AutoEventWireup="false" Inherits="System.Web.UI.Page" %>
<form id="form1"
    runat="server">
    <asp:ScriptManager ID="ScriptManager1"
        runat="server"></asp:ScriptManager>
    <main class="main overflow-hidden bg-light"
        id="main">
        <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1"
            runat="server"
            DataType="UsedCarData"
            CarsPerPage="15"
            DynamicPagerID1="PagerBottom"
            DynamicPagerRangeID1="DynamicPagerRangeTop"
            Template="/COGTemplates/Vehicles/CarRepeat.ascx" />
    </main>
</form>