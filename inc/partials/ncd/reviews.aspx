<% If not String.IsNullOrEmpty(_cogCmsNewCarModel.Reviews) %>

<hr />

<!-- start: reviews -->
<section class="section">
  <div class="container">
    <h2 class="heading_subtitle">Reviews</h2>
    <%=_cogCmsNewCarModel.Reviews %>
  </div>
</section>
<!-- end: reviews -->

<hr />

<% end if %>