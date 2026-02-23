<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>Careers Details</title>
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
    Dim qString As String = Request.QueryString("page_url")
    Dim _cogCmsCareersItem As CogCmsCareersItem = CmsCareersService.GetCareersItem(qString)
    %>
    <%  If String.IsNullOrEmpty(qString) Then %>
    <script bsk-data-response="details"
        type="application/json">
        {}
    </script>
    <% Else %>
    <script bsk-data-response="details"
        type="application/json">
        {
            "title": <%= safeJSON( _cogCmsCareersItem.Title ) %> ,
            "listTitle": <%= safeJSON( _cogCmsCareersItem.ListTitle ) %> ,
            "synopsis": <%= safeJSON( _cogCmsCareersItem.Synopsis ) %> ,
            "url": <%= safeJSON( _cogCmsCareersItem.Url ) %> ,
            "listImage": <%= safeJSON( _cogCmsCareersItem.ListImage ) %> ,
            "benefits": <%= safeJSON( _cogCmsCareersItem.Benefits ) %> ,
            "department": <%= safeJSON( _cogCmsCareersItem.Department ) %> ,
            "drivingLicenseRequired": <%= safeJSON( _cogCmsCareersItem.DrivingLicenseRequired ) %> ,
            "fromDate": <%= safeJSON( _cogCmsCareersItem.FromDate ) %> ,
            "toDate": <%= safeJSON( _cogCmsCareersItem.ToDate ) %> ,
            "grid": <%= safeJSON( prepareGrid(_cogCmsCareersItem.Grid) ) %> ,
            "location": <%= safeJSON( _cogCmsCareersItem.Location ) %> ,
            "pdf": <%= safeJSON( _cogCmsCareersItem.Pdf ) %> ,
            "referenceNumber": <%= safeJSON( _cogCmsCareersItem.ReferenceNumber ) %> ,
            "salary": <%= safeJSON( _cogCmsCareersItem.Salary ) %> ,
            "workingHours": <%= safeJSON( _cogCmsCareersItem.WorkingHours ) %> ,
            "workType": <%= safeJSON( _cogCmsCareersItem.WorkType ) %> ,
            "tagsAsString": <%= safeJSON( _cogCmsCareersItem.TagsAsString ) %> ,
            "seoInformation": {
                "canonicalLink": <%= safeJSON( _cogCmsCareersItem.SeoInformation.CanonicalLink ) %> ,
                "metaDescription": <%= safeJSON( _cogCmsCareersItem.SeoInformation.MetaDescription ) %> ,
                "metaTitle": <%= safeJSON( _cogCmsCareersItem.SeoInformation.MetaTitle ) %>
            }
        }
    </script>
    <% End If %>
</form>