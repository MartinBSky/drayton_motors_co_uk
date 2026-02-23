<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Banners.CogCmsBanner.html '
  ' Example usage: '
%>

<!-- start: banner (lightbox) -->
<% If Not String.IsNullOrEmpty(banner.Url) Then %>
  <!-- start: url -->
  <a href="<%=banner.Url %>" class="lightbox" <% If banner.OpenLinkInANewTab = True Then %>target="_blank"<% End If %>>
  <!-- end: url -->
<% End If %>

  <% If Not String.IsNullOrEmpty(banner.Video) Then %>

    <!-- start: video -->
    <div class="lightbox__video-wrapper">
      <div class="embed-responsive embed-responsive-16by9">
        <iframe class="embed-responsive-item" src="<%=banner.Video%>" frameborder="0" allow="accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
      </div>
    </div>
    <!-- end: video -->

  <% Else %>

    <picture>
      <source srcset="<%=banner.SmallImage %>?width=680" media="(max-width: 768px)" width="680">
      <source srcset="<%=banner.LargeImage %>?width=1110" media="(min-width: 1200px)" width="1110">
      <img src="<%=banner.Image %>?width=1024" alt="<%=banner.ImageAltText %>" class="lightbox__image" />
    </picture>

  <% End If %>

  <% If Not String.IsNullOrEmpty(banner.BannerHeadline) Or Not String.IsNullOrEmpty(banner.BannerText) Or Not String.IsNullOrEmpty(banner.ButtonValue) Then %>

    <!-- start: content -->
    <div class="lightbox__content">

      <!-- start: headline -->
      <% If Not String.IsNullOrEmpty(banner.BannerHeadline) Then %>
        <p class="lightbox__headline"><%=banner.BannerHeadline %></p>
      <% End If %>
      <!-- end: headline -->

      <!-- start: text -->
      <% If Not String.IsNullOrEmpty(banner.BannerText) Then %>
        <p class="lightbox__synopsis"><%=banner.BannerText %></p>
      <% End If %>
      <!-- end: text -->

      <% If Not String.IsNullOrEmpty(banner.ButtonValue) Then %>
        <span class="btn btn-primary lightbox__btn"><%=banner.ButtonValue %></span>
      <% End If %>

    </div>
    <!-- end: content -->

  <% End If %>

<% If Not String.IsNullOrEmpty(banner.Url) Then %>
  <!-- start: url -->
  </a>
  <!-- end: url -->
<% End If %>
<!-- end: banner (lightbox) -->
