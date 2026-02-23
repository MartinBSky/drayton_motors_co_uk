<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Pages.CogCmsPageModelForList.html '
  ' Example usage: '
%>

<!-- start: page model for list -->
<div class="col-12 col-md-6 col-lg-4">

  <!-- start: list item -->
  <article class="card thumbnail thumbnail_subpage">

    <% If Not string.IsNullOrEmpty(pageModel.Image) Then %>
      <!-- start: image -->
      <figure class="thumbnail__img lazyload_fade">
        <a href="<%=pageModel.Url %>" class="gtm-track--repeater_image">
          <img src="<%=pageModel.Image %>?width=450&amp;height=200&amp;mode=crop&amp;scale=both&amp;quality=1" data-src="<%=pageModel.Image %>?width=450&amp;height=200&amp;mode=crop&amp;scale=both" alt="<%=pageModel.Title %>" width="450" height="200" class="lazyload" />
          <noscript>
            <img src="<%=pageModel.Image %>?width=450&amp;height=200&amp;mode=crop&amp;scale=both" alt="<%=pageModel.Title %>" width="450" height="200" />
          </noscript>
        </a>
      </figure>
      <!-- end: image -->
    <% End If %>

    <!-- start: content -->
    <div class="card-body thumbnail__content">

      <!-- start: title -->
      <h2 class="card-title thumbnail__title"><a href="<%=pageModel.Url %>" class="gtm-track--repeater_heading"><%=pageModel.Title%></a></h2>
      <!-- end: title -->

      <% If Not String.IsNullOrEmpty(pageModel.Synopsis) Then %>
        <!-- start: synopsis -->
        <p class="card-text thumbnail__synopsis"><%=pageModel.Synopsis %></p>
        <!-- end: synopsis -->
      <% End If %>

      <!-- start: link -->
      <a href="<%=pageModel.Url %>" class="btn btn--primary gtm-track--repeater_btn">
        Find out more
      </a>
      <!-- end: link -->

    </div>
    <!-- end: content -->

  </article>
  <!-- end: list item -->

</div>
<!-- end: page model for list -->