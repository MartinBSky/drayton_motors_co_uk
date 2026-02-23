<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Vans Summary</title>
</head>
<form id="form1"
    runat="server">
    <asp:scriptmanager id="ScriptManager1"
        runat="server"></asp:scriptmanager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <% Dim _cogCmsNewVanSection As CogCmsNewVansSection = CmsNewVanService.GetNewVansSection() %>
    <script bsk-data-response="details"
        type="application/json">
        {
          "body" : <%= safeJSON(  prepareGrid( _cogCmsNewVanSection.Body ) ) %>,
          "title" : <%= safeJSON(  _cogCmsNewVanSection.Title )  %>,
          "manufacturers" : [<% For Each manufacturer In _cogCmsNewVanSection.Manufacturers %>
          {

            "manufacturerImage" : <%= safeJSON(  manufacturer.ManufacturerImage ) %>,
            "manufacturerLogo" : <%= safeJSON(  manufacturer.ManufacturerLogo ) %>,
            "manufacturerSynopsis" : <%= safeJSON(  manufacturer.ManufacturerSynopsis ) %>,
            "manufacturerTitle" : <%= safeJSON(  manufacturer.ManufacturerTitle ) %>,
            "manufacturerUrl" : <%= safeJSON(  manufacturer.ManufacturerUrl ) %>

          }<% If Not manufacturer.Equals(_cogCmsNewVanSection.Manufacturers.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "seoInformation" : {
            "canonicalLink" : <%= safeJSON( _cogCmsNewVanSection.SeoInformation.CanonicalLink) %>,
            "metaDescription" : <%= safeJSON( _cogCmsNewVanSection.SeoInformation.MetaDescription) %>,
            "metaTitle" : <%= safeJSON( _cogCmsNewVanSection.SeoInformation.MetaTitle) %>
          }
        }
    </script>
</form>