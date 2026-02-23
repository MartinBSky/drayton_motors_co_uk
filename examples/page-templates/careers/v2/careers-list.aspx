<script runat="server">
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
<section class="section">
    <div class="container-xxl mb-5">
        <div class="row">
            <div class="col-12">
                <bsk-list-page-filters filters="<%= allTagsAsAStringCombined %>">
                </bsk-list-page-filters>
            </div>
        </div>
    </div>
</section>
<section class="section">
    <div class="container-xxl mb-5">
        <div class="row">
            <div class="col-12"
                id="repeater-col">
                <div class="row row-cols-1 row-cols-sm-2 row-cols-md-1 row-cols-lg-2 row-cols-xl-3">
                    <% If filteredCareers.Any() Then %>
                    <% For Each vacancy In filteredCareers %>
                    <!--#include file="/COGTemplates/COGCMS/Careers/CareersItemForListAlt.aspx" -->
                    <% Next %>
                    <% If Not String.IsNullOrEmpty(_cogCmsCareersSection.PagerHtml) Then %>
                    <div class="CogCmsPagination mt-4 w-100 flex-c">
                        <%=_cogCmsCareersSection.PagerHtml.Replace("«","First").Replace("‹","Prev").Replace("›","Next").Replace("»", "Last") %>
                    </div>
                    <% End If %>
                    <% Else %>
                    <p>Sorry, we do not have any vacancies available<% If Request.QueryString("filter") <> "" Then %> that match your search
                        category<% End If %>.
                    </p>
                    <% End If %>
                </div>
            </div>
        </div>
    </div>
</section>