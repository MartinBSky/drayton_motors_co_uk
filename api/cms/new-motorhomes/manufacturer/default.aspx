<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Motorhome Manufacturer</title>
</head>
<form id="form1"
    runat="server">
    <asp:scriptmanager id="ScriptManager1"
        runat="server"></asp:scriptmanager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <% Dim qString As String = Request.QueryString("manufacturer") %>
    <%  If String.IsNullOrEmpty(qString) Then %>
    <script bsk-data-response="details"
        type="application/json">
      {}
    </script>
    <% Else %>
    <% Dim _cogCmsNewMotorhomeManufacturer As CogCmsNewMotorhomeManufacturer = CmsNewMotorhomeService.GetNewMotorhomeManufacturer(qString, , True, True) %>
    <script bsk-data-response="details"
        type="application/json">
      {
        "manufacturerBody" : <%= safeJSON(  HttpUtility.HtmlEncode( _cogCmsNewMotorhomeManufacturer.ManufacturerBody ) ) %>,
        "manufacturerLogo" : <%= safeJSON( _cogCmsNewMotorhomeManufacturer.ManufacturerLogo ) %>,
        "manufacturerTitle" : <%= safeJSON( _cogCmsNewMotorhomeManufacturer.ManufacturerTitle ) %>,
        "models" : [
          <% For Each model In _cogCmsNewMotorhomeManufacturer.Models %>
          {
            "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
            "listImage" : <%= safeJSON( model.ListImage ) %>,
            "listPrice" : <%= safeJSON( model.ListPrice ) %>,
            "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
            "listTitle" : <%= safeJSON( model.ListTitle ) %>,
            "menuImage" : <%= safeJSON( model.MenuImage ) %>,
            "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
            "url" : <%= safeJSON( model.Url ) %>
          }<% If Not model.Equals(_cogCmsNewMotorhomeManufacturer.Models.Last) Then %>,<% End If %>
          <% Next %>
          ]
      }
    </script>
    <% End If %>
</form>