<div class="container-fluid">
    <!-- Banner Slider : START -->
    <% If _cogCmsNewCarModel.Banners.Any() Then %>
    <bsk-carousel-banner dots="true" v-cloak>
        <% For Each banner In _cogCmsNewCarModel.Banners %>
        <bsk-carousel-banner-slide v-cloak headline="<%= banner.BannerHeadline %>" synopsis="<%= banner.BannerText %>"
            button-text="<%= banner.ButtonValue %>" link-url="/test" img-src="<%=banner.Image %>"
            img-src-small="<%= banner.SmallImage %>" img-src-large="<%=banner.LargeImage %>"
            youtube-id="<%= If(Not String.IsNullOrEmpty(banner.Video), extractVideoId(banner.Video), "false")  %>">
        </bsk-carousel-banner-slide>
        <% Next %>
    </bsk-carousel-banner>
    <% End If %>
    <!-- Banner Slider : END -->
</div>