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
        <a href="<%=manufacturer.ManufacturerUrl %>"
            class="gtm-track--repeater_image">
            <img src="<%=manufacturer.ManufacturerImage %>?width=600&amp;height=400&amp;scale=both&amp;mode=crop&amp;quality=1"
                data-src="<%=manufacturer.ManufacturerImage %>?width=600&amp;height=400&amp;scale=both&amp;mode=crop"
                alt="<%=manufacturer.ManufacturerTitle %>"
                class="lazyload card-img-top franchise__image" />
        </a>
        <% End If %>
        <div class="card-body franchise__content">
            <h2 class="card-title franchise__title">
                <a href="<%=manufacturer.ManufacturerUrl %>"
                    class="gtm-track--repeater_heading">
                    <% If Not String.IsNullOrEmpty(manufacturer.ManufacturerLogo) Then %>
                    <img src="<%=manufacturer.ManufacturerLogo %>?width=100&amp;height=66&amp;scale=both&amp;quality=1"
                        data-src="<%=manufacturer.ManufacturerLogo %>?width=100&amp;height=66&amp;scale=both"
                        alt="<%=manufacturer.ManufacturerTitle %>"
                        class="lazyload inline-icon-img franchise__logo" /><%
              End If
            %><%=manufacturer.ManufacturerTitle %>
                </a>
            </h2>
            <% If Not String.IsNullOrEmpty(manufacturer.ManufacturerSynopsis) Then %>
            <p class="card-text franchise__synopsis"><%=manufacturer.ManufacturerSynopsis %></p>
            <% End If %>
            <a href="<%=manufacturer.ManufacturerUrl %>"
                class="btn btn-primary gtm-track--repeater_btn">
                View <%=manufacturer.ManufacturerTitle %> Range
            </a>
        </div>
    </article>
</div>