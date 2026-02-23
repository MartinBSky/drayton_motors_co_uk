<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Cars Summary</title>
</head>
<form id="form1"
    runat="server">
    <asp:scriptmanager id="ScriptManager1"
        runat="server"></asp:scriptmanager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <%
    Dim qString As String = Request.QueryString("manufacturers")
    If String.IsNullOrEmpty(qString) Then qString = ""
    Dim _cogCmsNewCarSection As CogCmsNewCarsSection = CmsNewCarService.GetNewCarsSection(qString)
    %>
    <script bsk-data-response="details"
        type="application/json">
        {
          "body" : <%= safeJSON( prepareGrid(_cogCmsNewCarSection.Body ) ) %>,
          "title" : <%= safeJSON( _cogCmsNewCarSection.Title )  %>,
          "manufacturers" : [<% For Each manufacturer In _cogCmsNewCarSection.Manufacturers %>
          {

            "manufacturerImage" : <%= safeJSON( manufacturer.ManufacturerImage ) %>,
            "manufacturerLogo" : <%= safeJSON( manufacturer.ManufacturerLogo ) %>,
            "manufacturerSynopsis" : <%= safeJSON( manufacturer.ManufacturerSynopsis ) %>,
            "manufacturerTitle" : <%= safeJSON( manufacturer.ManufacturerTitle ) %>,
            "manufacturerUrl" : <%= safeJSON( manufacturer.ManufacturerUrl ) %>

          }<% If Not manufacturer.Equals( _cogCmsNewCarSection.Manufacturers.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "seoInformation" : {
            "canonicalLink" : <%= safeJSON( _cogCmsNewCarSection.SeoInformation.CanonicalLink) %>,
            "metaDescription" : <%= safeJSON( _cogCmsNewCarSection.SeoInformation.MetaDescription) %>,
            "metaTitle" : <%= safeJSON( _cogCmsNewCarSection.SeoInformation.MetaTitle) %>
          }
        }
    </script>
</form>