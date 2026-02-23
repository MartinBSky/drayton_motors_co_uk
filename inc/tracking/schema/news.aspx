<script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "BlogPosting",
    "headline": "<%=_cogCmsNewsItem.Title%>",
    "image": "<%=_cogCmsNewsItem.Image%>",
    "editor": {
      "@type": "Person",
      "name": "<%=_cogCmsNewsItem.Author%>"
    },
    "publisher": {
      "@type": "Organization",
      "name": "<%=Website_Name.Text%>",
      "logo": {
        "@type": "ImageObject",
        "url": "<% Response.Write(HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority) %>/img/header/logo.png"
      }
    },
    "datePublished": "<%=_cogCmsNewsItem.PublishedDate%>",
    "dateModified": "<%=_cogCmsNewsItem.LastUpdatedDate%>",
    "mainEntityOfPage": {
      "@type": "WebPage",
      "@id": "<% Response.Write(HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority) %>"
    }
  }
</script>