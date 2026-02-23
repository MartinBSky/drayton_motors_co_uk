<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Bikes Summary</title>
</head>
<form id="form1"
    runat="server">
    <asp:scriptmanager id="ScriptManager1"
        runat="server"></asp:scriptmanager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <% Dim _cogCmsNewBikeSection As CogCmsNewBikesSection = CmsNewBikeService.GetNewBikesSection() %>
    <script bsk-data-response="details"
        type="application/json">
        {
          "body" : <%= safeJSON(  prepareGrid(_cogCmsNewBikeSection.Body ) ) %>,
          "title" : <%= safeJSON(  _cogCmsNewBikeSection.Title )  %>,
          "manufacturers" : [<% For Each manufacturer In _cogCmsNewBikeSection.Manufacturers %>
          {

            "manufacturerImage" : <%= safeJSON(  manufacturer.ManufacturerImage ) %>,
            "manufacturerLogo" : <%= safeJSON(  manufacturer.ManufacturerLogo ) %>,
            "manufacturerSynopsis" : <%= safeJSON(  manufacturer.ManufacturerSynopsis ) %>,
            "manufacturerTitle" : <%= safeJSON(  manufacturer.ManufacturerTitle ) %>,
            "manufacturerUrl" : <%= safeJSON(  manufacturer.ManufacturerUrl ) %>

          }<% If Not manufacturer.Equals(_cogCmsNewBikeSection.Manufacturers.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "seoInformation" : {
            "canonicalLink" : <%= safeJSON( _cogCmsNewBikeSection.SeoInformation.CanonicalLink) %>,
            "metaDescription" : <%= safeJSON( _cogCmsNewBikeSection.SeoInformation.MetaDescription) %>,
            "metaTitle" : <%= safeJSON( _cogCmsNewBikeSection.SeoInformation.MetaTitle) %>
          }
        }
    </script>
</form>