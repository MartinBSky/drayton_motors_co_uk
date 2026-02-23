<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.News.CogCmsNewsItemForList.html '
  ' Example usage: '
%>
<!-- start: news item -->
<article class="mb-3 col-12 col-md-6 col-lg-4 mb-4 mb-lg-0 news-article v1">
    <div class="card">
        <a href="<%=newsArticle.Url %>"
            title="<%=newsArticle.Title %>"
            class="gtm-track--repeater_image image">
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
        <div class="d-flex flex-column justify-content-between card-content">
            <div class="card-body flex-grow-1">
                <h2 class="card-title fs-4"><%=newsArticle.Title%></h2>
                <p class="text-muted fs-6"><time><%=newsArticle.PublishedDate%></time></p>
                <% If Not String.IsNullOrEmpty(newsArticle.Synopsis) Then %>
                <p class="card-text"><%=newsArticle.Synopsis %></p>
                <% End If %>
                <a href="<%=newsArticle.Url %>"
                    class="btn btn-primary gtm-track--repeater_btn"
                    title="<%=newsArticle.Title %>">
                    View article
                </a>
            </div>
        </div>
    </div>
</article>