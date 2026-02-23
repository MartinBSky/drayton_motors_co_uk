<% If not String.IsNullOrEmpty(_cogCmsNewCarModel.Reviews) %>
<div class="bg-light w-100 py-5">
    <div class="container-xxl">
        <!-- start: reviews -->
        <section>
            <h2 class="heading_subtitle">Reviews</h2>
            <%=_cogCmsNewCarModel.Reviews %>
        </section>
        <!-- end: reviews -->
    </div>
</div>
<% end if %>