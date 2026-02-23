<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.NewTrucks.CogCmsNewTruckModel.html '
  ' Example usage: '
%>

<!-- start: new truck model -->
<div class="col-12 col-md-6 col-lg-4">

  <!-- start: list item -->
  <article class="card model">

    <% If not string.IsNullOrEmpty(truck.ListImage) Then %>
    <!-- start: list image -->
    <a href="<%=truck.Url %>" title="View this <%=truck.ListTitle%>" class="gtm-track--repeater_image">
      <figure class="card-img-top lazyload_fade">
        <img src="<%=truck.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop&amp;quality=1" data-src="<%=truck.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=truck.ListImage %>" width="400" height="300" class="lazyload model__img" loading="lazy">
        <noscript>
          <img src="<%=truck.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=truck.ListImage %>" width="400" height="300">
        </noscript>
      </figure>
    </a>
    <!-- end: list image -->
    <% End If %>

    <% If not string.IsNullOrEmpty(truck.MenuImage) Then %>
    <!-- start: menu image -->
    <a href="<%=truck.Url %>" title="View this <%=truck.ListTitle%>" class="gtm-track--repeater_image">
      <figure class="lazyload_fade">
        <img src="<%=truck.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop&amp;quality=1" data-src="<%=truck.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=truck.MenuImage %>" width="400" height="300" class="lazyload model__img" loading="lazy">
        <noscript>
          <img src="<%=truck.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=truck.MenuImage %>" width="400" height="300">
        </noscript>
      </figure>
    </a>
    <!-- end: menu image -->
    <% End If %>

    <!-- start: list content -->
    <div class="card-body model__content">

      <!-- start: list title -->
      <h2 class="card-title model__title"><a href="<%=truck.Url %>" title="View <%=truck.ListTitle%>" class="gtm-track--repeater_heading"><%=truck.ListTitle%></a></h2>
      <!-- end: list title -->

      <% If not string.IsNullOrEmpty(truck.ListPrice) Then %>
      <!-- start: list price -->
      <p class="model__label">£<%=truck.ListPrice%></p>
      <!-- end: list price -->
      <% End If %>

      <% If Not String.IsNullOrEmpty(truck.ListSynopsis) Then %>
      <!-- start: list synopsis -->
      <p class="card-text model__synopsis"><%=truck.ListSynopsis %></p>
      <!-- end: list synopsis -->
      <% End If %>

      <% If truck.IsComingSoon Then %>
        <!-- start: coming soon -->
        <p class="model__coming-soon">This vehicle is <strong>coming soon</strong>.</p>
        <!-- end: coming soon -->
      <% End If %>

      <a href="<%=truck.Url %>" class="btn btn--primary gtm-track--repeater_btn">View <%=truck.ListTitle%></a>

    </div>
    <!-- end: list content -->

  </article>
  <!-- end: list item -->

</div>
<!-- end: new truck model -->