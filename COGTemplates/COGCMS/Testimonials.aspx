<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Testimonials.CogCmsTestimonial.html '
  ' Example usage: '
%>

<blockquote class="card testimonial">
  <div class="d-flex justify-content-start">
    <% If Not String.IsNullOrEmpty(testimonial.Image) Then %>
      <figure class="me-3 mb-0">
        <img
        src="<%=testimonial.Image %>?width=200&amp;quality=1"
        data-src="<%=testimonial.Image %>?width=200"
        alt=""
        class="card-img-start bg-cover lazyload"
        />
      </figure>
    <% End If %>

    <div class="card-body flex-grow-1">
      <div class="d-flex justify-content-between">
        <% If testimonial.Rating > 0 Then %>
        <p class="testimonial__rating">
          <% For j As Integer = 1 To testimonial.Rating %>
          <i class="icon icon-star"></i>
          <% Next %>
          <% For j As Integer = testimonial.Rating To 4 %>
          <i class="icon icon-star-empty"></i>
          <% Next %>
          <span class="visually-hidden">Rating: <%= testimonial.Rating %> / 5 </span>
        </p>
        <% End If %>
        
        <% If Not String.IsNullOrEmpty(testimonial.Date) Then %>
        <time class="ms-auto"><%=testimonial.Date%></time>
        <% End If %>
      </div>
      
      <p class="card-text">"<%=testimonial.Body %>"</p>
    </div>
  </div>

  <div class="card-meta">
    <hr class="card-meta-divider" />
    <div class="ms-auto">
      — 
      <% If Not String.IsNullOrEmpty(testimonial.SourceName) Then %>
      <cite><%=testimonial.SourceName%></cite>
      <% End If %> 
      <% If Not String.IsNullOrEmpty(testimonial.Location) Then %>
      <cite>, <%=testimonial.Location%></cite>
      <% End If %>
    </div>
  </div>
</blockquote>
