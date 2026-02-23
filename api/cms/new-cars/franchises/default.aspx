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

    <% For Each manufacturer In CmsNewCarService.GetNewCarFranchises() %>
    <script bsk-data-response="list" type="application/json">
      {
        "manufacturerImage" : <%= hf.ToJson ( manufacturer.ManufacturerImage ) %>,
        "manufacturerLogo" : <%= hf.ToJson ( manufacturer.ManufacturerLogo ) %>,
        "manufacturerSynopsis" : <%= hf.ToJson ( manufacturer.ManufacturerSynopsis ) %>,
        "manufacturerTitle" : <%= hf.ToJson ( manufacturer.ManufacturerTitle ) %>,
        "manufacturerUrl" : <%= hf.ToJson ( manufacturer.ManufacturerUrl ) %>
      }
    </script>
    <% Next %>

  </form>
