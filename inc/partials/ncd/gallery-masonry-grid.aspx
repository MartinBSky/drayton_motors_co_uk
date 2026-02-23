<div class="container-fluid">
    <h2 class="h1 my-4">Gallery with Masonry Grid</h2>
</div>
<% If _cogCmsNewCarModel.Gallery.Any() %>
<!-- Slick and Masonry Grid : START -->
<section class="container-fluid"
    id="masonry-gallery">
    <bsk-grid-masonry slick-mob="true">
        <span slot="grid">
            <% For Each galleryImage In _cogCmsNewCarModel.Gallery.take(5) %>
            <div class="gallery__item">
                <a data-fancybox="images"
                    href="<%=galleryImage%>?width=1200&amp;scale=both"
                    title="<%=_cogCmsNewCarModel.Title%>">
                    <picture>
                        <source srcset="<%=galleryImage%>?width=600&amp;height=400&amp;scale=both&amp;mode=crop"
                            media="(min-width: 1200px)"
                            width="600"
                            height="400">
                        <source srcset="<%=galleryImage%>?width=480&amp;height=320&amp;scale=both&amp;mode=crop"
                            media="(min-width: 992px)"
                            width="480"
                            height="320">
                        <source srcset="<%=galleryImage%>?width=696&amp;height=464&amp;scale=both&amp;mode=crop"
                            media="(min-width: 768px)"
                            width="696"
                            height="464">
                        <img src="<%=galleryImage%>?width=540&amp;height=360&amp;scale=both&amp;mode=crop"
                            alt="<%=_cogCmsNewCarModel.Title%>"
                            class="w-100 img-fluid"
                            style="object-fit: cover;" />
                    </picture>
                </a>
            </div>
            <% Next %>
        </span>
    </bsk-grid-masonry>
</section>
<!-- Slick and Masonry Grid : END -->
<% End If %>