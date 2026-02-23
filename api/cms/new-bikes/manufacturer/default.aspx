<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Bike Manufacturer</title>
</head>
<form id="form1"
    runat="server">
    <asp:scriptmanager id="ScriptManager1"
        runat="server"></asp:scriptmanager>
    <% Dim qString As String = Request.QueryString("manufacturer") %>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <%  If String.IsNullOrEmpty(qString) Then %>
    <script bsk-data-response="details"
        type="application/json">
      {}
    </script>
    <% Else %>
    <% Dim _cogCmsNewBikeManufacturer As CogCmsNewBikeManufacturer = CmsNewBikeService.GetNewBikeManufacturer(qString, , True, True) %>
    <script bsk-data-response="details"
        type="application/json">
      {
        "manufacturerBody" : <%= safeJSON(  HttpUtility.HtmlEncode( _cogCmsNewBikeManufacturer.ManufacturerBody ) ) %>,
        "manufacturerLogo" : <%= safeJSON( _cogCmsNewBikeManufacturer.ManufacturerLogo ) %>,
        "manufacturerTitle" : <%= safeJSON( _cogCmsNewBikeManufacturer.ManufacturerTitle ) %>,
        "models" : [
          <% For Each model In _cogCmsNewBikeManufacturer.Models %>
          {
            "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
            "listImage" : <%= safeJSON( model.ListImage ) %>,
            "listPrice" : <%= safeJSON( model.ListPrice ) %>,
            "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
            "listTitle" : <%= safeJSON( model.ListTitle ) %>,
            "menuImage" : <%= safeJSON( model.MenuImage ) %>,
            "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
            "url" : <%= safeJSON( model.Url ) %>
          }<% If Not model.Equals(_cogCmsNewBikeManufacturer.Models.Last) Then %>,<% End If %>
          <% Next %>
          ]
      }
    </script>
    <% End If %>
</form>