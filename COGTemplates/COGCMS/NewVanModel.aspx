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
        <a href="<%=van.Url %>"
            title="View this <%=van.ListTitle%>"
            class="gtm-track--repeater_image">
            <picture>
                <source srcset="<%=van.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 1200px)"
                    width="1110">
                <source srcset="<%=van.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 992px)"
                    width="1110">
                <img src="<%=van.ListImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    alt="<%=van.ListTitle %>"
                    alt="<%=van.ListTitle%>"
                    class="lazyload model__img card-img-top"
                    loading="lazy" />
            </picture>
        </a>
        <!-- end: list image -->
        <% ElseIf not string.IsNullOrEmpty(van.MenuImage) Then %>
        <!-- start: menu image -->
        <a href="<%=van.Url %>"
            title="View this <%=van.ListTitle%>"
            class="gtm-track--repeater_image">
            <picture>
                <source srcset="<%=van.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 1200px)"
                    width="1110">
                <source srcset="<%=van.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    media="(min-width: 992px)"
                    width="1110">
                <img src="<%=van.MenuImage %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop"
                    alt="<%=van.ListTitle %>"
                    alt="<%=van.ListTitle%>"
                    class="lazyload model__img card-img-top"
                    loading="lazy" />
            </picture>
        </a>
        <!-- end: menu image -->
        <% End If %>
        <!-- start: list content -->
        <div class="card-body model__content">
            <!-- start: list title -->
            <h2 class="card-title model__title"><a href="<%=van.Url %>"
                    title="View <%=van.ListTitle%>"
                    class="gtm-track--repeater_heading"><%=van.ListTitle%></a></h2>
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
            <a href="<%=van.Url %>"
                class="btn btn-primary gtm-track--repeater_btn">View <%=van.ListTitle%></a>
        </div>
        <!-- end: list content -->
    </article>
    <!-- end: list item -->
</div>
<!-- end: new van model -->