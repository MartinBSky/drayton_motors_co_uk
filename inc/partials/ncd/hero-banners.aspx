<div class="container-fluid">
    <!-- Banner Slider : START -->
    <% If _cogCmsNewCarModel.Banners.Any() Then %>
    <bsk-carousel-banner dots="true"
        v-cloak>
        <span slot="slides">
            <% For Each banner In _cogCmsNewCarModel.Banners %>
            <bsk-carousel-banner-slide v-cloak
                headline="<%= banner.BannerHeadline %>"
                synopsis="<%= banner.BannerText %>"
                button-text="<%= banner.ButtonValue %>"
                link-url="<%=banner.Url %>"
                img-src="<%=banner.Image %>"
                img-src-small="<%= banner.SmallImage %>"
                img-src-large="<%=banner.LargeImage %>"
                youtube-id="<%= If(Not String.IsNullOrEmpty(banner.Video), extractVideoId(banner.Video), "false")  %>">
            </bsk-carousel-banner-slide>
            <% Next %>
        </span>
    </bsk-carousel-banner>
    <% End If %>
    <!-- Banner Slider : END -->
</div>
<div class="container-xxl"
    id="summary">
    <div class="row justify-content-center align-items-center">
        <div class="col-12 my-1 my-lg-5">
            <div class="text-center">
                <h1 class="card-title"><%=_cogCmsNewCarModel.Title%></h1>
                <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.SubTitle) %>
                <h2 class="card-text"><%=_cogCmsNewCarModel.SubTitle%></h2>
                <% End If %>
                <p class="fw-bold h2">From £<%=_cogCmsNewCarModel.Price%></p>
                <div class="my-1 m-md-2 d-flex flex-wrap justify-content-center">
                    <div class="col-12 col-xl-6">
                        <%=_cogCmsNewCarModel.Body%>
                    </div>
                </div>
                <!--#include file="/inc/partials/ncd/links.aspx" -->
            </div>
        </div>
    </div>
</div>
<% If _cogCmsNewCarModel.IsComingSoon Then %>
<div class="container-xxl">
    <div class="alert alert-primary">
        This vehicle is coming soon.
    </div>
</div>
<% End If %>