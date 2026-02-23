<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.News.CogCmsNewsItemForList.html '
  ' Example usage: '
%>
<!-- start: news item -->
<article class="mb-3 col-12 mb-4 news-article featured v1">
    <div class="card">
        <div class="row mx-0">
            <a href="<%=newsArticle.Url %>"
                title="<%=newsArticle.Title %>"
                class="gtm-track--repeater_image col-12 col-md-6 px-0">
                <% If not string.IsNullOrEmpty(newsArticle.ListImage) Then %>
                <picture>
                    <source srcset="<%=newsArticle.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                        media="(min-width: 1200px)"
                        width="1110">
                    <source srcset="<%=newsArticle.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                        media="(min-width: 992px)"
                        width="1110">
                    <img src="<%=newsArticle.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                        alt="<%=newsArticle.Title %>"
                        alt="<%=newsArticle.Title%>"
                        class="lazyload w-100 card-img"
                        loading="lazy" />
                </picture>
                <% Else %>
                <img src="/assets/img/news/placeholder.jpg"
                    alt="<%=newsArticle.Title %>"
                    alt="<%=newsArticle.Title%>"
                    class="lazyload w-100 card-img"
                    loading="lazy" />
                <% End If %>
            </a>
            <div class="card-body d-flex flex-column justify-content-center col-12 col-md-6 ps-md-3 ps-xl-5">
                <h2 class="card-title fs-4"><%=newsArticle.Title%></h2>
                <p class="text-muted fs-6"><time><%=newsArticle.PublishedDate%></time></p>
                <% If Not String.IsNullOrEmpty(newsArticle.Synopsis) Then %>
                <p class="card-text"><%=newsArticle.Synopsis %></p>
                <% End If %>
                <a href="<%=newsArticle.Url %>"
                    class="btn btn-primary gtm-track--repeater_btn w-fit-content"
                    title="<%=newsArticle.Title %>">
                    View article
                </a>
            </div>
        </div>
    </div>
</article>