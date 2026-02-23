<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Banners.CogCmsBanner.html '
  ' Example usage: '
%>
<!-- start: banner (lightbox) -->
<% If Not String.IsNullOrEmpty(banner.Url) Then %>
<!-- start: url -->
<a href="<%=banner.Url %>"
    class="lightbox"
    <% If banner.OpenLinkInANewTab = True Then %>target="_blank"
    <% End If %>>
    <!-- end: url -->
    <% Else %>
    <div class="lightbox">
        <% End If %>
        <% If Not String.IsNullOrEmpty(banner.Video) Then %>
        <div class="lightbox__video-wrapper">
            <div class="embed-responsive embed-responsive-16by9">
                <iframe class="embed-responsive-item"
                    src="<%=banner.Video%>?rel=0&amp;autoplay=1&mute=1"
                    frameborder="0"
                    allow="accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture"
                    autoplay
                    muted
                    allowfullscreen></iframe>
            </div>
        </div>
        <% Else %>
        <picture>
            <% If Not String.IsNullOrEmpty(banner.SmallImage) Then %>
            <source srcset="<%=banner.SmallImage %>?width=680"
                media="(max-width: 768px)"
                width="680">
            <% End If %>
            <% If Not String.IsNullOrEmpty(banner.LargeImage) Then %>
            <source srcset="<%=banner.LargeImage %>?width=1110"
                media="(min-width: 1200px)"
                width="1110">
            <% End If %>
            <img src="<%=banner.Image %>"
                alt="<%=banner.ImageAltText %>"
                class="lightbox__image blurred"
                width="273px"
                height="140px" />
            <img src="<%=banner.Image %>"
                alt="<%=banner.ImageAltText %>"
                class="lightbox__image"
                width="273px"
                height="140px" />
        </picture>
        <% End If %>
        <% If Not String.IsNullOrEmpty(banner.BannerHeadline) Or Not String.IsNullOrEmpty(banner.BannerText) Or Not String.IsNullOrEmpty(banner.ButtonValue) Then %>
        <div class="lightbox__content text-center p-2 position-relative"
            style="z-index: 2;">
            <% If Not String.IsNullOrEmpty(banner.BannerHeadline) Then %>
            <h3 class="lightbox__headline text-uppercase"><%=banner.BannerHeadline %></h3>
            <% End If %>
            <% If Not String.IsNullOrEmpty(banner.BannerSubheading) Then %>
            <p class="lightbox__synopsis fw-bold mt-1 mb-2"><%=banner.BannerSubheading %></p>
            <% End If %>
            <% If Not String.IsNullOrEmpty(banner.BannerText) Then %>
            <p class="lightbox__synopsis mt-3 mb-4"><%=banner.BannerText %></p>
            <% End If %>
            <% If Not String.IsNullOrEmpty(banner.ButtonValue) Then %>
            <span class="btn btn-primary lightbox__btn"><%=banner.ButtonValue %></span>
            <% End If %>
        </div>
        <% End If %>
        <% If Not String.IsNullOrEmpty(banner.Url) Then %>
</a>
<% Else %>
</div>
<% End If %>