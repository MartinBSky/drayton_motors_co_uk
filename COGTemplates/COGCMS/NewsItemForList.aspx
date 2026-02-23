<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.News.CogCmsNewsItemForList.html '
  ' Example usage: '
%>

<!-- start: news item -->
<article class="card mb-3 p-0">
  <div class="row g-0 ">
    <div class="col-12 col-lg-5 order-lg-2">
      <% If not string.IsNullOrEmpty(newsArticle.ListImage) Then %>
        <a href="<%=newsArticle.Url %>" title="<%=newsArticle.Title %>" class="gtm-track--repeater_image">
          <picture>
            <source srcset="<%=newsArticle.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" media="(min-width: 1200px)" width="1110">
            <source srcset="<%=newsArticle.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" media="(min-width: 992px)" width="1110">
            <img src="<%=newsArticle.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=newsArticle.Title %>" alt="<%=newsArticle.Title%>" class="lazyload mw-100 card-img-end" loading="lazy" />
          </picture>
        </a>
      <% End If %>
    </div>

    <div class="col-12 col-lg-7 order-lg-1">
      <div class="d-flex flex-column justify-content-between">
        <div class="card-body flex-grow-1">
          <h2 class="card-title">
            <a href="<%=newsArticle.Url %>" class="gtm-track--repeater_heading">
              <%=newsArticle.Title%>
            </a>
          </h2>
          
          <% If Not String.IsNullOrEmpty(newsArticle.Synopsis) Then %>
          <p class="card-text"><%=newsArticle.Synopsis %></p>
          <% End If %>
          
          <a href="<%=newsArticle.Url %>" class="btn btn-primary gtm-track--repeater_btn" title="<%=newsArticle.Title %>">
            View article
          </a>
        </div>
        
      </div>
    </div>

    <div class="col-12 order-3">
      <div class="card-meta">
        <hr class="card-meta-divider">
        <time><%=newsArticle.PublishedDate%></time>
      </div>
    </div>
  </div>


</article>