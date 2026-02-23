<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Banners.CogCmsBanner.html '
  ' Example usage: '
%>

<%
  Dim gtmHeadline As String = Regex.Replace(banner.BannerHeadline.ToLower(), "[^a-z]", "")
%>

<!-- start: banner -->
<% If Not String.IsNullOrEmpty(banner.BannerHeadline) Or Not String.IsNullOrEmpty(banner.BannerText) Or Not String.IsNullOrEmpty(banner.ButtonValue) Then %>
  <div class="banner banner_has_content">
<% Else %>
  <div class="banner">
<% End If %>

  <% If Not String.IsNullOrEmpty(banner.Url) Then %>
    <!-- start: url -->
    <a href="<%=banner.Url %>" class="banner__link gtm-track--banner_<%=gtmHeadline%>">
    <!-- end: url -->
  <% End If %>

    <% If Not String.IsNullOrEmpty(banner.Video) Then %>

      <!-- start: video -->
      <%
        Dim videoId = ""
        If Not String.IsNullOrEmpty(banner.Video) Then

          Dim heroVideoAsUri = new Uri(banner.Video)
          Dim queryString = heroVideoAsUri.Query
          Dim queryDictionary = HttpUtility.ParseQueryString(queryString)
          videoId = queryDictionary.Item("v")

        End If
      %>
      <div class="banner__video-wrapper">
        <div class="banner__video yplayer" id="<%=videoId %>" data-youtube-id="<%=videoId %>" data-youtube-autoplay="0" data-is-hero="true"></div>
      </div>
      <!-- end: video -->

    <% Else %>

      <!-- start: image -->
      <figure class="lazyload_fade">
        <img srcset="<% If Not String.IsNullOrEmpty(banner.SmallImage) Then %><%=banner.SmallImage %>?width=420 420w,<% End If %>
                    <%=banner.Image %>?width=1024 1024w<% If Not String.IsNullOrEmpty(banner.LargeImage) Then %>,
                    <%=banner.LargeImage %>?width=2000 2000w<% End If %>"
        sizes="<% If Not String.IsNullOrEmpty(banner.SmallImage) Then %>(max-width: 420px) 380px,<% End If %>
                (max-width: 1024px) 984px<% If Not String.IsNullOrEmpty(banner.LargeImage) Then %>,
                2000px<% End If %>"
        src="<%=banner.Image %>?width=1024" alt="<%=banner.ImageAltText %>" class="banner__image">
      </figure>
      <!-- end: image -->

    <% End If %>

    <% If Not String.IsNullOrEmpty(banner.BannerHeadline) Or Not String.IsNullOrEmpty(banner.BannerText) Or Not String.IsNullOrEmpty(banner.ButtonValue) Then %>

      <!-- start: content -->
      <div class="banner__content">

        <!-- start: headline -->
        <% If Not String.IsNullOrEmpty(banner.BannerHeadline) Then %>
          <p class="banner__headline"><%=banner.BannerHeadline %></p>
        <% End If %>
        <!-- end: headline -->

        <!-- start: text -->
        <% If Not String.IsNullOrEmpty(banner.BannerText) Then %>
          <p class="banner__synopsis"><%=banner.BannerText %></p>
        <% End If %>
        <!-- end: text -->

        <% If Not String.IsNullOrEmpty(banner.ButtonValue) Then %>
          <span class="btn banner__btn"><%=banner.ButtonValue %></span>
        <% End If %>

      </div>
      <!-- end: content -->

    <% End If %>

  <% If Not String.IsNullOrEmpty(banner.Url) Then %>
    <!-- start: url -->
    </a>
    <!-- end: url -->
  <% End If %>

</div>
<!-- end: banner -->