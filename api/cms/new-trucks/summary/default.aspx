<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<%@ Import Namespace="CogCms.ClientModels.NewTrucks" %>

<head runat="server">
    <title>New Trucks Summary</title>
</head>
<form id="form1"
    runat="server">
    <asp:scriptmanager id="ScriptManager1"
        runat="server"></asp:scriptmanager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <% Dim _cogCmsNewTruckSection As CogCmsNewTrucksSection = CmsNewTruckService.GetNewTrucksSection() %>
    <script bsk-data-response="details"
        type="application/json">
        {
          "body" : <%= safeJSON(  prepareGrid(_cogCmsNewTruckSection.Body ) ) %>,
          "title" : <%= safeJSON(  _cogCmsNewTruckSection.Title )  %>,
          "manufacturers" : [<% For Each manufacturer In _cogCmsNewTruckSection.Manufacturers %>
          {

            "manufacturerImage" : <%= safeJSON(  manufacturer.ManufacturerImage ) %>,
            "manufacturerLogo" : <%= safeJSON(  manufacturer.ManufacturerLogo ) %>,
            "manufacturerSynopsis" : <%= safeJSON(  manufacturer.ManufacturerSynopsis ) %>,
            "manufacturerTitle" : <%= safeJSON(  manufacturer.ManufacturerTitle ) %>,
            "manufacturerUrl" : <%= safeJSON(  manufacturer.ManufacturerUrl ) %>

          }<% If Not manufacturer.Equals(_cogCmsNewTruckSection.Manufacturers.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "seoInformation" : {
            "canonicalLink" : <%= safeJSON( _cogCmsNewTruckSection.SeoInformation.CanonicalLink) %>,
            "metaDescription" : <%= safeJSON( _cogCmsNewTruckSection.SeoInformation.MetaDescription) %>,
            "metaTitle" : <%= safeJSON( _cogCmsNewTruckSection.SeoInformation.MetaTitle) %>
          }
        }
    </script>
</form>