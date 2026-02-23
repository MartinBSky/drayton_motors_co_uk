<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsCareersSection As CogCmsCareersSection = CmsCareersService.GetCareersSection(9)
  ReadOnly _cogCmsCareersSectionTags As List(Of CogCmsCareerForList) = _cogCmsCareersSection.CareerItems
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
    <title>Ajax Only</title>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <%

    Dim tagsArray As IEnumerable(Of String) = _cogCmsCareersSectionTags.Select(Function(vacancy) vacancy.TagsAsString)
    Dim allTagsAsAStringCombined As String = String.Join(",", tagsArray)
    Dim brandToFilterBy As String = Request.QueryString("brand")
    Dim filteredCareers As IEnumerable(Of CogCmsCareerForList)

    If String.IsNullOrEmpty(brandToFilterBy) Then
      filteredCareers = _cogCmsCareersSection.CareerItems
    Else
      filteredCareers = _cogCmsCareersSection.CareerItems.Where(Function(vacancy) LCase(vacancy.TagsAsString).Contains(LCase(brandToFilterBy)))
    End If

    %>
        <% If filteredCareers.Any() Then %>
        <% For Each vacancy In filteredCareers %>
        <!--#include file="/COGTemplates/COGCMS/Careers/CareersItemForListAlt.aspx" -->
        <% Next %>
        <% End If %>
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>