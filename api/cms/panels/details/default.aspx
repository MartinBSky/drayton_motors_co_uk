<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<form id="form1"
    runat="server">
    <asp:ScriptManager ID="ScriptManager1"
        runat="server"></asp:ScriptManager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <%
    Dim qString As String = Request.QueryString("panel_reference")
    Dim _cogCmsPanel As CogCmsPanelItem = CmsPanelService.GetPanel(qString)
    %>
    <%  If String.IsNullOrEmpty(qString) Then %>
    <script bsk-data-response="details"
        type="application/json">
      {}
    </script>
    <% Else %>
    <script bsk-data-response="details"
        type="application/json">
        {
            "panelReference": <%= safeJSON( qString ) %>,
            "grid": <%= safeJSON( prepareGrid( _cogCmsPanel.Grid ) ) %>
        }
     </script>
    <% End If %>
</form>