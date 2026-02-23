<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Testimonials.CogCmsTestimonial.html '
  ' Example usage: '
%>
<bsk-review img-src="<%= ifNotNull(testimonial.Image) %>"
    source-name="<%= ifNotNull(testimonial.SourceName) %>"
    location="<%= ifNotNull(testimonial.Location) %>"
    rating="<%= ifNotNull(testimonial.Rating) %>"
    review-date="<%= ifNotNull(testimonial.Date) %>">
    <span slot="body">
        <%=testimonial.Body %>
    </span>
</bsk-review>