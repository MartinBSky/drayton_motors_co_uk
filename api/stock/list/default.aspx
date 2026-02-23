<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<form id="form1" runat="server">
    <COG:COGDynamicRepeater_V1
    ID="COGDynamicRepeater_V1"
    runat="server"
    DataType="UsedCarData"
    CarsPerPage="60"
    DynamicPagerID1="PagerBottom"
    DynamicPagerRangeID1="DynamicPagerRangeTop"
    Template="/COGTemplates/Vehicles/CarRepeat_JSON.ascx"
     />
</form>