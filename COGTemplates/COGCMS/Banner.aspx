<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Banners.CogCmsBanner.html '
  ' Example usage: '
%>
<%
Dim gtmHeadline As String
If Not String.IsNullOrEmpty(banner.BannerHeadline) Then
  gtmHeadline = Regex.Replace(banner.BannerHeadline.ToLower(), "[^a-z]", "")
End If
%>
<!-- start: banner -->
<% If Not String.IsNullOrEmpty(banner.BannerHeadline) Or Not String.IsNullOrEmpty(banner.BannerText) Or Not String.IsNullOrEmpty(banner.ButtonValue) Then %>
<div class="banner banner_has_content">
    <% Else %>
    <div class="banner">
        <% End If %>
        <% If Not String.IsNullOrEmpty(banner.Url) Then %>
        <!-- start: url -->
        <a href="<%=banner.Url %>"
            class="banner__link gtm-track--banner_<%=gtmHeadline%>"
            <% If banner.OpenLinkInANewTab = True Then %>target="_blank"
            <% End If %>>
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
                <div class="banner__video ytplayer w-100"
                    id="<%=videoId %>"
                    data-youtube-id="<%=videoId %>"
                    data-youtube-autoplay="true"
                    data-is-hero="true"></div>
                <div class="banner__video-mute-toggle"
                    data-ytplayer-mute-id="<%=videoId %>">Mute</div>
            </div>
            <!-- end: video -->
            <% Else %>
            <!-- start: image -->
            <div class="banner__image">
                <picture>
                    <% If Not String.IsNullOrEmpty(banner.SmallImage) Then %>
                    <source srcset="<%=banner.SmallImage %>"
                        media="(max-width: 768px)">
                    <% End If %>
                    <% If Not String.IsNullOrEmpty(banner.LargeImage) Then %>
                    <source srcset="<%=banner.LargeImage %>"
                        media="(min-width: 1200px)">
                    <% End If %>
                    <img src="<%=banner.Image %>"
                        alt="<%=banner.ImageAltText %>"
                        class="gtm-track--banner_image" />
                </picture>
            </div>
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
                <span class="btn banner__btn gtm-track--banner_btn"><%=banner.ButtonValue %></span>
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