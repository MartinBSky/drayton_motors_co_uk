<section class="section">
    <div class="container">
        <% If _cogCmsNewCarModel.IsComingSoon Then %>
        <div class="alert alert-primary">
          This vehicle is coming soon.
        </div>
      <% End If %>
    
      <div class="card text-white ts-dark mb-2">
        <% If _cogCmsNewCarModel.MainImage <> "" Then %>
          <picture>
            <source srcset="<%=_cogCmsNewCarModel.MainImage%>?width=1180" media="(min-width: 1200px)" width="1180">
            <source srcset="<%=_cogCmsNewCarModel.MainImage%>?width=940" media="(min-width: 992px)" width="940">
            <source srcset="<%=_cogCmsNewCarModel.MainImage%>?width=696" media="(min-width: 768px)" width="696">
            <img src="<%=_cogCmsNewCarModel.MainImage%>?width=540" alt="<%=_cogCmsNewCarModel.Title%>" />
          </picture>
        <% End If %>
    
        <div class="card-img-overlay d-none d-md-flex flex-column justify-content-end">
          <h1 class="card-title"><%=_cogCmsNewCarModel.Title%></h1>
          <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.SubTitle) %>
            <h2 class="card-text"><%=_cogCmsNewCarModel.SubTitle%></h2>
          <% End If %>
          <p class="fw-bold">From £<%=_cogCmsNewCarModel.Price%></p>
          <% If _cogCmsNewCarModel.IsComingSoon Then %>
          <% End If %>
        </div>
      </div>
    
      <div class="d-md-none">
        <h1><%=_cogCmsNewCarModel.Title%></h1>
        <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.SubTitle) %>
          <h2><%=_cogCmsNewCarModel.SubTitle%></h2=>
        <% End If %>
      </div>
    
      <% If _cogCmsNewCarModel.Banners.Any() Then %>
        <div class="slider mb-3">
          <% For Each banner In _cogCmsNewCarModel.Banners %>
            <div class="slider-item slider__slider-item">
              <!--#include file="/COGTemplates/COGCMS/Banner.aspx" -->
            </div>
          <% Next %>
        </div>
      <% End If %>
    </div>
</section>