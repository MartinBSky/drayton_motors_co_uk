<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Testimonials.CogCmsTestimonial.html '
  ' Example usage: '
%>

<!-- start: testimonial -->
<blockquote class="card testimonial">

  <div class="card-body">

    <% If Not String.IsNullOrEmpty(testimonial.Image) Then %>
      <!-- start: testimonial image -->
      <figure class="testimonial__image">
        <img src="<%=testimonial.Image %>?width=200&amp;quality=1" data-src="<%=testimonial.Image %>?width=200" alt="" width="200" class="lazyload" />
      </figure>
      <!-- end: testimonial image -->
    <% End If %>

    <% If testimonial.Rating > 0 Then %>
      <!-- start: testimonial rating -->
      <p class="testimonial__rating"><strong><%=testimonial.Rating%></strong> / 5</p>
      <!-- end: testimonial rating -->
    <% End If %>

    <!-- start: testimonial body -->
    <p class="testimonial__body">"<%=testimonial.Body %>"</p>     
    <!-- end: testimonial body -->

    <!-- start: testimonial footer -->
    <footer>
        — 
        <% If Not String.IsNullOrEmpty(testimonial.SourceName) Then %>
          <!-- start: testimonial source name -->
          <cite class="testimonial__author"><%=testimonial.SourceName%></cite>
          <!-- end: testimonial source name -->
        <% End If %>

        <% If Not String.IsNullOrEmpty(testimonial.Location) Then %>
          <!-- start: testimonial location -->
          <cite class="testimonial__location">, <%=testimonial.Location%></cite>
          <!-- end: testimonial location -->
        <% End If %>

        <% If Not String.IsNullOrEmpty(testimonial.Date) Then %>
          <!-- start: testimonial date -->
          , <span class="testimonial__date"><%=testimonial.Date%></span>
          <!-- end: testimonial date -->
        <% End If %>
        
    </footer>
    <!-- end: testimonial footer -->

  </div>

</blockquote>
<!-- end: testimonial -->