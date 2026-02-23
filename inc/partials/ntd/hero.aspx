<div class="container-fluid px-0">
    <!-- start: image -->
    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.MainImage) Then %>
    <picture class="">
        <% If Not String.IsNullOrEmpty(_cogCmsNewModel.MainImageSmall) Then %>
        <source srcset="<%=_cogCmsNewModel.MainImageSmall %>"
            media="(max-width: 768px)">
        <%Else%>
        <source srcset="<%=_cogCmsNewModel.MainImage %>?width=768"
            media="(max-width: 768px)">
        <% End If %>
        <% If Not String.IsNullOrEmpty(_cogCmsNewModel.MainImageLarge) Then %>
        <source srcset="<%=_cogCmsNewModel.MainImageLarge %>"
            media="(min-width: 1200px)">
        <%Else%>
        <source srcset="<%=_cogCmsNewModel.MainImage %>?width=1920"
            media="(min-width: 1200px)">
        <% End If %>
        <img src="<%=_cogCmsNewModel.MainImage %>"
            alt="_cogCmsNewModel.Title"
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
                <h1 class="card-title"><%=_cogCmsNewModel.Title%></h1>
                <% If not String.IsNullOrEmpty(_cogCmsNewModel.SubTitle) %>
                <h2 class="card-text"><%=_cogCmsNewModel.SubTitle%></h2>
                <% End If %>
                <p class="fw-bold h2">From £<%=_cogCmsNewModel.Price%></p>
                <div class="my-1 m-md-2 d-flex flex-wrap justify-content-center">
                    <div class="col-12 col-xl-6">
                        <%=_cogCmsNewModel.Body%>
                    </div>
                </div>
                <!--#include file="/inc/partials/ntd/links.aspx" -->
            </div>
        </div>
    </div>
</div>
<% If _cogCmsNewModel.IsComingSoon Then %>
<div class="container-xxl">
    <div class="alert alert-primary">
        This vehicle is coming soon.
    </div>
</div>
<% End If %>