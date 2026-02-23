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
    <% Dim hf As New CogHelperFunctions %>
    <%
    Dim qString As String = Request.QueryString("manufacturers")
    If String.IsNullOrEmpty(qString) Then qString = ""
    Dim _cogCmsNewCarSection As CogCmsNewCarsSection = CmsNewCarService.GetNewCarsSection(qString)
    %>

    <script bsk-data-response="details" type="application/json">
        {
          "body" : <%= hf.ToJson ( HttpUtility.HtmlEncode(_cogCmsNewCarSection.Body ) ) %>,
          "title" : <%= hf.ToJson ( _cogCmsNewCarSection.Title )  %>,
          "manufacturers" : [<% For Each manufacturer In _cogCmsNewCarSection.Manufacturers %>
          {

            "manufacturerImage" : <%= hf.ToJson ( manufacturer.ManufacturerImage ) %>,
            "manufacturerLogo" : <%= hf.ToJson ( manufacturer.ManufacturerLogo ) %>,
            "manufacturerSynopsis" : <%= hf.ToJson ( manufacturer.ManufacturerSynopsis ) %>,
            "manufacturerTitle" : <%= hf.ToJson ( manufacturer.ManufacturerTitle ) %>,
            "manufacturerUrl" : <%= hf.ToJson ( manufacturer.ManufacturerUrl ) %>

          }<% If Not manufacturer.Equals(_cogCmsNewCarSection.Manufacturers.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "seoInformation" : {
            "canonicalLink" : <%= hf.ToJson (_cogCmsNewCarSection.SeoInformation.CanonicalLink) %>,
            "metaDescription" : <%= hf.ToJson (_cogCmsNewCarSection.SeoInformation.MetaDescription) %>,
            "metaTitle" : <%= hf.ToJson (_cogCmsNewCarSection.SeoInformation.MetaTitle) %>
          }
        }
    </script>

  </form>
