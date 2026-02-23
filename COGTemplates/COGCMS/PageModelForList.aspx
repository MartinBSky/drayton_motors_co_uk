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
        <a href="<%=pageModel.Url %>"
            class="gtm-track--repeater_image">
            <picture>
                <source srcset="<%=pageModel.Image %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 1200px)"
                    width="1110">
                <source srcset="<%=pageModel.Image %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 992px)"
                    width="1110">
                <img src="<%=pageModel.Image %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    alt="<%=pageModel.Title %>"
                    alt="<%=pageModel.Title %>"
                    class="lazyload"
                    loading="lazy" />
            </picture>
        </a>
        <% End If %>
        <!-- start: content -->
        <div class="card-body thumbnail__content">
            <!-- start: title -->
            <h2 class="card-title thumbnail__title"><a href="<%=pageModel.Url %>"
                    class="gtm-track--repeater_heading"><%=pageModel.Title%></a></h2>
            <!-- end: title -->
            <% If Not String.IsNullOrEmpty(pageModel.Synopsis) Then %>
            <!-- start: synopsis -->
            <p class="card-text thumbnail__synopsis"><%=pageModel.Synopsis %></p>
            <!-- end: synopsis -->
            <% End If %>
            <!-- start: link -->
            <a href="<%=pageModel.Url %>"
                class="btn btn-primary gtm-track--repeater_btn">
                Find out more
            </a>
            <!-- end: link -->
        </div>
        <!-- end: content -->
    </article>
    <!-- end: list item -->
</div>
<!-- end: page model for list -->