<div class="container-fluid px-0">
    <!-- start: image -->
    <% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.MainImage) Then %>
    <picture class="">
        <% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.MainImageSmall) Then %>
        <source srcset="<%=_cogCmsNewCarModel.MainImageSmall %>"
            media="(max-width: 768px)">
        <%Else%>
        <source srcset="<%=_cogCmsNewCarModel.MainImage %>?width=768"
            media="(max-width: 768px)">
        <% End If %>
        <% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.MainImageLarge) Then %>
        <source srcset="<%=_cogCmsNewCarModel.MainImageLarge %>"
            media="(min-width: 1200px)">
        <%Else%>
        <source srcset="<%=_cogCmsNewCarModel.MainImage %>?width=1920"
            media="(min-width: 1200px)">
        <% End If %>
        <img src="<%=_cogCmsNewCarModel.MainImage %>"
            alt="_cogCmsNewCarModel.Title"
            class="w-100 img-fluid lazyload w-100" />
    </picture>
    <% End If %>
    <!-- end: image -->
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