<% If not String.IsNullOrEmpty(_cogCmsNewCarModel.VideoUrl) %>

<hr />
<section class="section">
  <div class="container">
    <h2>Video</h2>
    
    <div class="embed-responsive embed-responsive-16by9">
      <iframe data-src="<%=_cogCmsNewCarModel.VideoUrl %>&amp;rel=0&amp;showinfo=0&amp;enablejsapi=1" class="embed-responsive-item lazyload" allow="autoplay; encrypted-media" allowfullscreen="" title="<%=_cogCmsNewCarModel.Title%> video" ></iframe>
    </div>
  </div>
</section>
<% End If %>