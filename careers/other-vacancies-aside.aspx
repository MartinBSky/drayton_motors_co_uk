    <script runat="server">
        ReadOnly _cogCmsCareersSection As CogCmsCareersSection = CmsCareersService.GetCareersSection(3)
        ReadOnly _cogCmsCareersSectionTags As List(Of CogCmsCareerForList) = _cogCmsCareersSection.CareerItems
      </script>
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

    <hr class="my-0 my-lg-5 aside-hr">

    <aside class="career-other-vancies">
        <h3 class="h5 mb-3">Other Roles You Might Like</h3>
        <% If filteredCareers.Any() Then %>
        <% For Each vacancy In filteredCareers %>
          <!--#include file="/COGTemplates/COGCMS/Careers/CareersItemForListAlt.aspx" -->
        <% Next %>
      <% End If %>
    </aside>
