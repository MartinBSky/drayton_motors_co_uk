<article class="mb-3 col-12 col-md-6 col-lg-4 mb-4 mb-lg-0 news-article">
    <a href="<%=newsArticle.Url %>"
        class="card card-bg">
        <picture>
            <% If not string.IsNullOrEmpty(newsArticle.ListImage) Then %>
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
            <% Else %>
            <img src="/assets/img/news/placeholder.jpg"
                alt="<%=newsArticle.Title %>"
                alt="<%=newsArticle.Title%>"
                class="lazyload w-100 card-img"
                loading="lazy" />
            <% End If %>
        </picture>
        <div class="d-flex flex-column justify-content-between">
            <div class="card-body flex-grow-1">
                <h2 class="card-title fs-4 mb-3"><%=newsArticle.Title%></h2>
                <p class="fs-6 mb-0 fw-light">Posted: <time><%=newsArticle.PublishedDate%></time></p>
            </div>
        </div>
    </a>
</article>