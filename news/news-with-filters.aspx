<script runat="server">
  ReadOnly _cogCmsNewsSectionTags As List(Of CogCmsNewsItemForList) = CmsNewsService.GetNewsItemsByTag("")
</script>
<%

Dim tagsArray As IEnumerable(Of String) = _cogCmsNewsSectionTags.Select(Function(article) article.TagsAsString)
Dim allTagsAsAStringCombined As String = String.Join(",", tagsArray)
Dim brandToFilterBy As String = Request.QueryString("brand")
Dim filteredNews As IEnumerable(Of CogCmsNewsItemForList)

If String.IsNullOrEmpty(brandToFilterBy) Then
  filteredNews = _cogCmsNewsSection.NewsItems
Else
  filteredNews = _cogCmsNewsSection.NewsItems.Where(Function(article) LCase(article.TagsAsString).Contains(LCase(brandToFilterBy)))
End If

%>
<section class="section">
    <div class="container-xxl mb-5">
        <div class="row">
            <div class="col-12 col-md-4 col-lg-3 mb-3">
                <div class="card">
                    <div class="card-header">
                        <h2 class="card-title h5">Filter News</h2>
                    </div>
                    <div class="card-body">
                        <bsk-list-page-filters is="aside"
                            filters="<%= allTagsAsAStringCombined %>"
                            franchise-filters="Audi,BMW,Mercedes-Benz">
                        </bsk-list-page-filters>
                    </div>
                </div>
                <div class="my-5">
                    <bsk-text-search-filter label="Search news"
                        target-selector=".news-article"
                        match-target=".card-title"></bsk-text-search-filter>
                </div>
            </div>
            <div class="col-12 col-md-8 col-lg-9">
                <div class="row row-cols-1 row-cols-lg-3">
                    <% If filteredNews.Any() Then %>
                    <% For Each newsArticle In filteredNews %>
                    <!--#include file="/COGTemplates/COGCMS/News/NewsItemForList.aspx" -->
                    <% Next %>
                    <% If Not String.IsNullOrEmpty(_cogCmsNewsSection.PagerHtml) Then %>
                    <div class="CogCmsPagination mt-4 w-100 flex-c">
                        <%=_cogCmsNewsSection.PagerHtml.Replace("«","First").Replace("‹","Prev").Replace("›","Next").Replace("»", "Last") %>
                    </div>
                    <% End If %>
                    <% Else %>
                    <p>Sorry, we do not have any news available<% If Request.QueryString("filter") <> "" Then %> that match your search
                        category<% End If %>.
                    </p>
                    <% End If %>
                </div>
            </div>
        </div>
    </div>
</section>