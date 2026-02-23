<hr class="my-5">
<div class="container-xxl">
    <h2 class="h1">List Images for Reference</h2>
    <div class="row mb-3">
        <% If not string.IsNullOrEmpty(_cogCmsNewModel.ModelForList.MenuImage) Then %>
        <div class="col-12 col-md-6">
            <picture>
                <source srcset="<%=_cogCmsNewModel.ModelForList.MenuImage%>?width=600"
                    media="(min-width: 1200px)">
                <source srcset="<%=_cogCmsNewModel.ModelForList.MenuImage%>?width=480"
                    media="(min-width: 992px)">
                <source srcset="<%=_cogCmsNewModel.ModelForList.MenuImage%>?width=696"
                    media="(min-width: 768px)">
                <img src="<%=_cogCmsNewModel.ModelForList.MenuImage%>?width=540"
                    alt="<%=_cogCmsNewModel.Title%>" />
            </picture>
        </div>
        <% End If %>
        <% If not string.IsNullOrEmpty(_cogCmsNewModel.ModelForList.ListImage) Then %>
        <div class="col-12 col-md-6">
            <picture>
                <source srcset="<%=_cogCmsNewModel.ModelForList.ListImage%>?width=600"
                    media="(min-width: 1200px)">
                <source srcset="<%=_cogCmsNewModel.ModelForList.ListImage%>?width=480"
                    media="(min-width: 992px)">
                <source srcset="<%=_cogCmsNewModel.ModelForList.ListImage%>?width=696"
                    media="(min-width: 768px)">
                <img src="<%=_cogCmsNewModel.ModelForList.ListImage%>?width=540"
                    alt="<%=_cogCmsNewModel.Title%>" />
            </picture>
        </div>
        <% End If %>
    </div>
</div>