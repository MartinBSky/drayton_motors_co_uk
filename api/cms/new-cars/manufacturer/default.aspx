<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Car Manufacturer</title>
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
    <% Dim _cogCmsNewCarManufacturer As CogCmsNewCarManufacturer = CmsNewCarService.GetNewCarManufacturer( qString, ,True ,True ) %>
    <script bsk-data-response="details"
        type="application/json">
      {
        "manufacturerBody" : <%= safeJSON(  HttpUtility.HtmlEncode( _cogCmsNewCarManufacturer.ManufacturerBody ) ) %>,
        "manufacturerLogo" : <%= safeJSON( _cogCmsNewCarManufacturer.ManufacturerLogo ) %>,
        "manufacturerTitle" : <%= safeJSON( _cogCmsNewCarManufacturer.ManufacturerTitle ) %>,
        "models" : [
          <% For Each model In _cogCmsNewCarManufacturer.Models %>
          {
            "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
            "listImage" : <%= safeJSON( model.ListImage ) %>,
            "listPrice" : <%= safeJSON( model.ListPrice ) %>,
            "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
            "listTitle" : <%= safeJSON( model.ListTitle ) %>,
            "menuImage" : <%= safeJSON( model.MenuImage ) %>,
            "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
            "url" : <%= safeJSON( model.Url ) %>
          }<% If Not model.Equals(_cogCmsNewCarManufacturer.Models.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "seoInformation" : {
            "canonicalLink" : <%= safeJSON(  _cogCmsNewCarManufacturer.SeoInformation.CanonicalLink) %>,
            "metaDescription" : <%= safeJSON(  _cogCmsNewCarManufacturer.SeoInformation.MetaDescription) %>,
            "metaTitle" : <%= safeJSON(  _cogCmsNewCarManufacturer.SeoInformation.MetaTitle) %>
          }
      }
    </script>
    <% End If %>
</form>