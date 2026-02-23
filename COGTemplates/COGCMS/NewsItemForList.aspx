<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.News.CogCmsNewsItemForList.html '
  ' Example usage: '
%>

<!-- start: news item -->
<article class="card news-item">

  <% If not string.IsNullOrEmpty(newsArticle.ListImage) Then %>
  <!-- start: new item image -->
  <a href="<%=newsArticle.Url %>" title="<%=newsArticle.Title %>" class="gtm-track--repeater_image">
    <figure class="card-img-top news-item__image">
      <img data-src="<%=newsArticle.ListImage %>?width=525&amp;height=295&amp;mode=crop&amp;scale=both" src="<%=newsArticle.ListImage %>?width=525&amp;height=295&amp;mode=crop&amp;scale=both&amp;quality=1" alt="<%=newsArticle.Title %>" class="lazyload" />
    </figure>
  </a>
  <!-- end: new item image -->
  <% End If %>

  <!-- start: news item content -->
  <div class="card-body news-item__content">

    <!-- start: news item title -->
    <h2 class="card-title news-item__title">
      <a href="<%=newsArticle.Url %>" class="gtm-track--repeater_heading">
        <%=newsArticle.Title%>
      </a>
    </h2>
    <!-- end: news item title -->

    <!-- start: news item date -->
    <p class="news-item__label"><%=newsArticle.PublishedDate%></p>
    <!-- end: news item date -->

    <% If Not String.IsNullOrEmpty(newsArticle.Synopsis) Then %>
    <!-- start: news item synopsis -->
    <p class="card-text news-item__synopsis"><%=newsArticle.Synopsis %></p>
    <!-- end: news item synopsis -->
    <% End If %>

    <!-- start: news item button -->
    <a href="<%=newsArticle.Url %>" class="btn btn--primary gtm-track--repeater_btn" title="<%=newsArticle.Title %>">
      View article
    </a>
    <!-- end: news item button -->

  </div>
  <!-- end: news item content -->

</article>
<!-- end: news item -->