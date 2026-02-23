<article class="testimonial">
    <blockquote itemprop="review"
        itemscope=""
        itemtype="http://schema.org/Review">
        <p class="review"
            itemprop="description"><%# XPath("testimonial")%></p>
        <span itemprop="author"><%# XPath("author")%></span> |
        <span itemprop="datePublished"><%# XPath("date_human")%></span> |
        <span itemprop="reviewRating"
            itemscope=""
            itemtype="http://schema.org/Rating"
            class="rating<%# CInt(XPath("satisfaction_score_out_of_5"))%>">
            <meta itemprop="ratingValue"
                content="<%# CInt(XPath("satisfaction_score_out_of_5"))%>">
            <meta itemprop="bestRating"
                content="5">
            <meta itemprop="worstRating"
                content="0">
        </span>
        <meta itemprop="itemReviewed"
            content="#sitename#">
    </blockquote>
</article>