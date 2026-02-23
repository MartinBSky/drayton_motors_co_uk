<div class="spotlight mb-4 mb-sm-0">
    <% If Not String.IsNullOrEmpty(spotlight.Url) Then %>
    <a href="<%=spotlight.Url %>"
        class="spotlight__link"
        <% If spotlight.OpenLinkInANewTab = True Then %>target="_blank"
        <% End If %>>
        <% End If %>
        <div class="spotlight__image">
            <picture>
                <% If Not String.IsNullOrEmpty(spotlight.SmallImage) Then %>
                <source srcset="<%=spotlight.SmallImage %>"
                    media="(max-width: 768px)">
                <% End If %>
                <% If Not String.IsNullOrEmpty(spotlight.LargeImage) Then %>
                <source srcset="<%=spotlight.LargeImage %>"
                    media="(min-width: 1200px)">
                <% End If %>
                <img src="<%=spotlight.Image %>"
                    alt="<%=spotlight.ImageAltText %>" />
            </picture>
        </div>
        <% If Not String.IsNullOrEmpty(spotlight.bannerHeadline) Then %>
        <p class="spotlight__headline"><%=spotlight.bannerHeadline %></p>
        <% End If %>
        <% If Not String.IsNullOrEmpty(spotlight.Url) Then %>
    </a>
    <% End If %>
</div>