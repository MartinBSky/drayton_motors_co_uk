<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Motorhomes Summary</title>
</head>
<form id="form1"
    runat="server">
    <asp:scriptmanager id="ScriptManager1"
        runat="server"></asp:scriptmanager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <% Dim _cogCmsNewMotorhomeSection As CogCmsNewMotorhomesSection = CmsNewMotorhomeService.GetNewMotorhomesSection() %>
    <script bsk-data-response="details"
        type="application/json">
        {
          "body" : <%= safeJSON(  prepareGrid(_cogCmsNewMotorhomeSection.Body ) ) %>,
          "title" : <%= safeJSON(  _cogCmsNewMotorhomeSection.Title )  %>,
          "manufacturers" : [<% For Each manufacturer In _cogCmsNewMotorhomeSection.Manufacturers %>
          {

            "manufacturerImage" : <%= safeJSON(  manufacturer.ManufacturerImage ) %>,
            "manufacturerLogo" : <%= safeJSON(  manufacturer.ManufacturerLogo ) %>,
            "manufacturerSynopsis" : <%= safeJSON(  manufacturer.ManufacturerSynopsis ) %>,
            "manufacturerTitle" : <%= safeJSON(  manufacturer.ManufacturerTitle ) %>,
            "manufacturerUrl" : <%= safeJSON(  manufacturer.ManufacturerUrl ) %>

          }<% If Not manufacturer.Equals(_cogCmsNewMotorhomeSection.Manufacturers.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "seoInformation" : {
            "canonicalLink" : <%= safeJSON( _cogCmsNewMotorhomeSection.SeoInformation.CanonicalLink) %>,
            "metaDescription" : <%= safeJSON( _cogCmsNewMotorhomeSection.SeoInformation.MetaDescription) %>,
            "metaTitle" : <%= safeJSON( _cogCmsNewMotorhomeSection.SeoInformation.MetaTitle) %>
          }
        }
    </script>
</form>