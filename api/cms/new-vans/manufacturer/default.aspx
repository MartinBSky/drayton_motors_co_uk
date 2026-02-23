<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Van Manufacturer</title>
</head>
<form id="form1"
    runat="server">
    <asp:scriptmanager id="ScriptManager1"
        runat="server"></asp:scriptmanager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <% Dim qString As String = Request.QueryString("manufacturer") %>
    <%  If String.IsNullOrEmpty(qString) Then %>
    <script bsk-data-response="details"
        type="application/json">
      {}
    </script>
    <% Else %>
    <% Dim _cogCmsNewVanManufacturer As CogCmsNewVanManufacturer = CmsNewVanService.GetNewVanManufacturer(qString, , True, True) %>
    <script bsk-data-response="details"
        type="application/json">
      {
        "manufacturerBody" : <%= safeJSON(  prepareGrid( _cogCmsNewVanManufacturer.ManufacturerBody ) ) %>,
        "manufacturerLogo" : <%= safeJSON( _cogCmsNewVanManufacturer.ManufacturerLogo ) %>,
        "manufacturerTitle" : <%= safeJSON( _cogCmsNewVanManufacturer.ManufacturerTitle ) %>,
        "models" : [
          <% For Each model In _cogCmsNewVanManufacturer.Models %>
          {
            "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
            "listImage" : <%= safeJSON( model.ListImage ) %>,
            "listPrice" : <%= safeJSON( model.ListPrice ) %>,
            "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
            "listTitle" : <%= safeJSON( model.ListTitle ) %>,
            "menuImage" : <%= safeJSON( model.MenuImage ) %>,
            "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
            "url" : <%= safeJSON( model.Url ) %>
          }<% If Not model.Equals(_cogCmsNewVanManufacturer.Models.Last) Then %>,<% End If %>
          <% Next %>
          ]
      }
    </script>
    <% End If %>
</form>