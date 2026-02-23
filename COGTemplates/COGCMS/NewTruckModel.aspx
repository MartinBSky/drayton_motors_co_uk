<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.NewTrucks.CogCmsNewTruckModel.html '
  ' Example usage: '
%>
<div class="col-12 col-md-6 col-lg-4">
    <article class="card model">
        <% If not string.IsNullOrEmpty(truck.ListImage) Then %>
        <a href="<%=truck.Url %>"
            title="View this <%=truck.ListTitle%>"
            class="gtm-track--repeater_image">
            <picture>
                <source srcset="<%=truck.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 1200px)"
                    width="1110">
                <source srcset="<%=truck.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 992px)"
                    width="1110">
                <img src="<%=truck.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    alt="<%=truck.ListTitle %>"
                    alt="<%=truck.ListTitle%>"
                    class="lazyload model__img card-img-top"
                    loading="lazy" />
            </picture>
        </a>
        <% End If %>
        <% If not string.IsNullOrEmpty(truck.MenuImage) Then %>
        <a href="<%=truck.Url %>"
            title="View this <%=truck.ListTitle%>"
            class="gtm-track--repeater_image">
            <picture>
                <source srcset="<%=truck.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 1200px)"
                    width="1110">
                <source srcset="<%=truck.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 992px)"
                    width="1110">
                <img src="<%=truck.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    alt="<%=truck.ListTitle %>"
                    alt="<%=truck.ListTitle%>"
                    class="lazyload model__img card-img-top"
                    loading="lazy" />
            </picture>
        </a>
        <% End If %>
        <div class="card-body model__content">
            <h2 class="card-title model__title"><a href="<%=truck.Url %>"
                    title="View <%=truck.ListTitle%>"
                    class="gtm-track--repeater_heading"><%=truck.ListTitle%></a></h2>
            <% If not string.IsNullOrEmpty(truck.ListPrice) Then %>
            <p class="model__label">£<%=truck.ListPrice%></p>
            <% End If %>
            <% If Not String.IsNullOrEmpty(truck.ListSynopsis) Then %>
            <p class="card-text model__synopsis"><%=truck.ListSynopsis %></p>
            <% End If %>
            <% If truck.IsComingSoon Then %>
            <p class="model__coming-soon">This vehicle is <strong>coming soon</strong>.</p>
            <% End If %>
            <a href="<%=truck.Url %>"
                class="btn btn-primary gtm-track--repeater_btn">View <%=truck.ListTitle%></a>
        </div>
    </article>
</div>