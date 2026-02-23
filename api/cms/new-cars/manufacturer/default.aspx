<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<%
  ' Template file used to display sub pages from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Pages.CogCmsPageModel.html '
  ' Example usage: '
%>

<head runat="server">
  <title>New Car Section</title>
</head>

  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <%
    Dim hf As New CogHelperFunctions
    Dim qString As String = Request.QueryString("manufacturer")
    %>

    <%  If String.IsNullOrEmpty(qString) Then %>

    <script bsk-data-response="details" type="application/json">
      {}
    </script>

    <% Else %>

    <% Dim _cogCmsNewCarManufacturer As CogCmsNewCarManufacturer = CmsNewCarService.GetNewCarManufacturer(qString, , True, True,) %>

    <script bsk-data-response="details" type="application/json">
      {
        "manufacturerBody" : <%= hf.ToJson ( HttpUtility.HtmlEncode( _cogCmsNewCarManufacturer.ManufacturerBody ) ) %>,
        "manufacturerLogo" : <%= hf.ToJson (_cogCmsNewCarManufacturer.ManufacturerLogo ) %>,
        "manufacturerTitle" : <%= hf.ToJson (_cogCmsNewCarManufacturer.ManufacturerTitle ) %>,
        "models" : [
          <% For Each model In _cogCmsNewCarManufacturer.Models %>
          {
            "isComingSoon" : <%= hf.ToJson (model.IsComingSoon ) %>,
            "listImage" : <%= hf.ToJson (model.ListImage ) %>,
            "listPrice" : <%= hf.ToJson (model.ListPrice ) %>,
            "listSynopsis" : <%= hf.ToJson (model.ListSynopsis ) %>,
            "listTitle" : <%= hf.ToJson (model.ListTitle ) %>,
            "menuImage" : <%= hf.ToJson (model.MenuImage ) %>,
            "tagsAsString" : <%= hf.ToJson (model.TagsAsString ) %>,
            "url" : <%= hf.ToJson (model.Url ) %>
          }<% If Not model.Equals(_cogCmsNewCarManufacturer.Models.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "seoInformation" : {
            "canonicalLink" : <%= hf.ToJson ( _cogCmsNewCarManufacturer.SeoInformation.CanonicalLink) %>,
            "metaDescription" : <%= hf.ToJson ( _cogCmsNewCarManufacturer.SeoInformation.MetaDescription) %>,
            "metaTitle" : <%= hf.ToJson ( _cogCmsNewCarManufacturer.SeoInformation.MetaTitle) %>
          }
      }
    </script>

    <% End If %>

  </form>
