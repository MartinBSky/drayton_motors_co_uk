<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.NewVans.CogCmsNewVanModel.html '
  ' Example usage: '
%>

<!-- start: new van model -->
<div class="col-12 col-md-6 col-lg-4">

  <!-- start: list item -->
  <article class="card model">

    <% If not string.IsNullOrEmpty(van.ListImage) Then %>
    <!-- start: list image -->
    <a href="<%=van.Url %>" title="View this <%=van.ListTitle%>" class="gtm-track--repeater_image">
      <figure class="lazyload_fade">
        <img
          src="<%=van.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop&amp;quality=1"
          data-src="<%=van.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=van.ListImage %>"
          class="lazyload model__img card-img-top"
          loading="lazy"
        >
        <noscript>
          <img
            src="<%=van.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
            alt="<%=van.ListImage %>"
            class="card-img-top"
          >
        </noscript>
      </figure>
    </a>
    <!-- end: list image -->

    <% ElseIf not string.IsNullOrEmpty(van.MenuImage) Then %>
    <!-- start: menu image -->
    <a href="<%=van.Url %>" title="View this <%=van.ListTitle%>" class="gtm-track--repeater_image">
      <figure class="lazyload_fade">
        <img 
          src="<%=van.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop&amp;quality=1"
          data-src="<%=van.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=van.MenuImage %>"
          class="lazyload model__img card-img-top"
          loading="lazy"
        >
        <noscript>
          <img 
            src="<%=van.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
            alt="<%=van.MenuImage %>"
            class="card-img-top"
          >
        </noscript>
      </figure>
    </a>
    <!-- end: menu image -->
    <% End If %>

    <!-- start: list content -->
    <div class="card-body model__content">

      <!-- start: list title -->
      <h2 class="card-title model__title"><a href="<%=van.Url %>" title="View <%=van.ListTitle%>" class="gtm-track--repeater_heading"><%=van.ListTitle%></a></h2>
      <!-- end: list title -->

      <% If not string.IsNullOrEmpty(van.ListPrice) Then %>
      <!-- start: list price -->
      <p class="model__label text-muted">£<%=van.ListPrice%></p>
      <!-- end: list price -->
      <% End If %>

      <% If Not String.IsNullOrEmpty(van.ListSynopsis) Then %>
      <!-- start: list synopsis -->
      <p class="card-text model__synopsis"><%=van.ListSynopsis %></p>
      <!-- end: list synopsis -->
      <% End If %>

      <% If van.IsComingSoon Then %>
        <!-- start: coming soon -->
        <p class="model__coming-soon">This vehicle is <strong>coming soon</strong>.</p>
        <!-- end: coming soon -->
      <% End If %>

      <a href="<%=van.Url %>" class="btn btn-primary gtm-track--repeater_btn">View <%=van.ListTitle%></a>

    </div>
    <!-- end: list content -->

  </article>
  <!-- end: list item -->

</div>
<!-- end: new van model -->