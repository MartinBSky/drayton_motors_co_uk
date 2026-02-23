<% If not String.IsNullOrEmpty(_cogCmsNewCarModel.VideoUrl) %>
<section class="section py-5">
  <div class="container">
    <h2 class="mb-3">Video</h2>

    <div class="embed-responsive embed-responsive-16by9">
      <iframe data-src="<%=_cogCmsNewCarModel.VideoUrl %>&amp;rel=0&amp;showinfo=0&amp;enablejsapi=1" class="embed-responsive-item lazyload" allow="autoplay; encrypted-media" allowfullscreen="" title="<%=_cogCmsNewCarModel.Title%> video" style="width: 100%;aspect-ratio: 16/9;" ></iframe>
    </div>
  </div>
</section>
<% End If %>
