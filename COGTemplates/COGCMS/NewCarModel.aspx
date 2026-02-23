<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.NewCars.CogCmsNewCarModel.html '
  ' Example usage: '
%>
<!-- start: new car model -->
<div class="col-12 col-md-6 col-lg-4">
    <!-- start: model item -->
    <article class="card model">
        <% If not string.IsNullOrEmpty(car.ListImage) Then %>
        <!-- start: model image -->
        <a href="<%=car.Url %>"
            title="View <%=car.ListTitle%>"
            class="gtm-track--repeater_image">
            <picture>
                <source srcset="<%=car.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 1200px)"
                    width="1110">
                <source srcset="<%=car.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 992px)"
                    width="1110">
                <img src="<%=car.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    alt="<%=car.ListTitle %>"
                    alt="<%=car.ListTitle%>"
                    class="lazyload model__img card-img-top"
                    loading="lazy" />
            </picture>
        </a>
        <!-- end: model image -->
        <% ElseIf not string.IsNullOrEmpty(car.MenuImage) Then %>
        <!-- start: menu image -->
        <a href="<%=car.Url %>"
            title="View <%=car.ListTitle%>"
            class="gtm-track--repeater_image">
            <picture>
                <source srcset="<%=car.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 1200px)"
                    width="1110">
                <source srcset="<%=car.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 992px)"
                    width="1110">
                <img src="<%=car.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    alt="<%=car.ListTitle %>"
                    alt="<%=car.ListTitle%>"
                    class="lazyload model__img card-img-top"
                    loading="lazy" />
            </picture>
        </a>
        <!-- end: menu image -->
        <% End If %>
        <!-- start: model content -->
        <div class="card-body model__content">
            <!-- start: model title -->
            <h2 class="card-title model__title"><a href="<%=car.Url %>"
                    title="View <%=car.ListTitle%>"
                    class="gtm-track--repeater_heading"><%=car.ListTitle%></a></h2>
            <!-- end: model title -->
            <% If not string.IsNullOrEmpty(car.ListPrice) Then %>
            <!-- start: model price -->
            <p class="model__label text-muted">From £<%=car.ListPrice%></p>
            <!-- end: model price -->
            <% End If %>
            <% If car.IsComingSoon Then %>
            <!-- start: coming soon -->
            <p class="model__coming-soon">This vehicle is <strong>coming soon</strong>.</p>
            <!-- end: coming soon -->
            <% End If %>
            <% If Not String.IsNullOrEmpty(car.ListSynopsis) Then %>
            <!-- start: model synopsis -->
            <p class="card-text model__synopsis"><%=car.ListSynopsis %></p>
            <!-- end: model synopsis -->
            <% End If %>
            <a href="<%=car.Url %>"
                class="btn btn-primary gtm-track--repeater_btn">View <%=car.ListTitle%></a>
        </div>
        <!-- end: model content -->
        </a>
    </article>
    <!-- end: model item -->
</div>
<!-- end: new car model -->