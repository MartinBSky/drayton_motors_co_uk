<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.NewVans.CogCmsNewVanManufacturerForList.html '
  ' Example usage: '
%>

<!-- start: manufacturer franchise -->
<div class="col-12 col-md-6 col-lg-4">

  <!-- start: franchise article -->
  <article class="card franchise">

    <% If Not String.IsNullOrEmpty(manufacturer.ManufacturerImage) Then %>
    <!-- start: manufacturer image -->
    <a href="<%=manufacturer.ManufacturerUrl %>" class="gtm-track--repeater_image">
      <img src="<%=manufacturer.ManufacturerImage %>?width=600&amp;height=400&amp;scale=both&amp;mode=crop&amp;quality=1" data-src="<%=manufacturer.ManufacturerImage %>?width=600&amp;height=400&amp;scale=both&amp;mode=crop" alt="<%=manufacturer.ManufacturerTitle %>" width="600" height="400" class="lazyload franchise__image" />
    </a>
    <!-- end: manufacturer image -->
    <% End If %>

    <% If Not String.IsNullOrEmpty(manufacturer.ManufacturerLogo) Then %>
    <!-- start: manufacturer logo -->
    <a href="<%=manufacturer.ManufacturerUrl %>" class="gtm-track--repeater_image">
      <img src="<%=manufacturer.ManufacturerLogo %>?width=100&amp;height=66&amp;scale=both&amp;quality=1" data-src="<%=manufacturer.ManufacturerLogo %>?width=100&amp;height=66&amp;scale=both" alt="<%=manufacturer.ManufacturerTitle %>" width="100" height="66" class="lazyload franchise__logo" />
    </a>
    <!-- end: manufacturer logo -->
    <% End If %>

    <!-- start: franchise content -->
    <div class="card-body franchise__content">

      <!-- start: manufacturer title -->
      <h2 class="card-title franchise__title">
        <a href="<%=manufacturer.ManufacturerUrl %>" class="gtm-track--repeater_heading">
          <%=manufacturer.ManufacturerTitle %>
        </a>
      </h2>
      <!-- end: manufacturer title -->

      <% If Not String.IsNullOrEmpty(manufacturer.ManufacturerSynopsis) Then %>
      <!-- start: manufacturer synopsis -->
      <p class="card-text franchise__synopsis"><%=manufacturer.ManufacturerSynopsis %></p>
      <!-- end: manufacturer synopsis -->
      <% End If %>

      <!-- start: button -->
      <a href="<%=manufacturer.ManufacturerUrl %>" class="btn btn--primary gtm-track--repeater_btn">
        View <%=manufacturer.ManufacturerTitle %> Range
      </a>
      <!-- end: button -->

    </div>
    <!-- end: franchise content -->

  </article>
  <!-- end: franchise article -->

</div>
<!-- end: manufacturer franchise -->