<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
    ReadOnly _cogCmsCareersSection As CogCmsCareersSection = CmsCareersService.GetCareersSection(999)
  </script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js"><!--<![endif]-->

<head runat="server">
    <title>Careers Summary</title>
</head>
<form id="form1"
    runat="server">
    <asp:ScriptManager ID="ScriptManager1"
        runat="server"></asp:ScriptManager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <script bsk-data-response="details"
        type="application/json">
        {
            "pagerHtml": <%= safeJSON( prepareGrid( _cogCmsCareersSection.PagerHtml, False ) )%>,
            "seoInformation": {
                "canonicalLink": <%= safeJSON( _cogCmsCareersSection.SeoInformation.CanonicalLink )%>,
                "metaDescription": <%= safeJSON( _cogCmsCareersSection.SeoInformation.MetaDescription )%>,
                "metaTitle": <%= safeJSON( _cogCmsCareersSection.SeoInformation.MetaTitle )%>
            },
            "careerItems": [
            <% For Each career As CogCmsCareerForList In _cogCmsCareersSection.CareerItems %>
                {
                    "title": <%= safeJSON( career.Title )%>,
                    "listTitle": <%= safeJSON( career.ListTitle )%>,
                    "url": <%= safeJSON( career.Url )%>,
                    "listImage": <%= safeJSON( career.ListImage )%>,
                    "synopsis": <%= safeJSON( career.Synopsis )%>,
                    "benefits": <%= safeJSON( career.Benefits )%>,
                    "department": <%= safeJSON( career.Department )%>,
                    "drivingLicenseRequired": <%= safeJSON( career.DrivingLicenseRequired )%>,
                    "fromDate": <%= safeJSON( career.FromDate )%>,
                    "location": <%= safeJSON( career.Location )%>,
                    "pdf": <%= safeJSON( career.Pdf )%>,
                    "referenceNumber": <%= safeJSON( career.ReferenceNumber )%>,
                    "salary": <%= safeJSON( career.Salary )%>,
                    "tagsAsString": <%= safeJSON( career.TagsAsString )%>,
                    "toDate": <%= safeJSON( career.ToDate )%>,
                    "workingHours": <%= safeJSON( career.WorkingHours )%>,
                    "workType": <%= safeJSON( career.WorkType )%>
                }<% If Not career.Equals(_cogCmsCareersSection.CareerItems.Last) Then %>,<% End If %>
            <% Next %>
            ]
        }
     </script>
</form>

</html>