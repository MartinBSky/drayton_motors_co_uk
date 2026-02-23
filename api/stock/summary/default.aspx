<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<% Dim hf As New CogHelperFunctions %>

<form id="form1" runat="server">

     <script bsk-data-response="details" type="application/json">
        {

            "stockTotal": <COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResults_V1" runat="server"/>

        }
    </script>


</form>