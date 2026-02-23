<div class="container-fluid">
    <h2 class="h1 mb-4">Gallery</h2>
</div>
<% If _cogCmsNewCarModel.Gallery.Any() %>
<section class="gallery"
    id="gallery">
    <div class="container-xxl">
        <!-- <h2 class="heading_subtitle">Gallery</h2> -->
        <bsk-standard-carousel unique-target="one-slider"
            xxl-items="4"
            arrows="true"
            dots="true">
            <span slot="cards">
                <% For Each galleryImage In _cogCmsNewCarModel.Gallery %>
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
                                alt="<%=_cogCmsNewCarModel.Title%>" />
                        </picture>
                    </a>
                </div>
                <% Next %>
            </span>
        </bsk-standard-carousel>
    </div>
</section>
<% End If %>