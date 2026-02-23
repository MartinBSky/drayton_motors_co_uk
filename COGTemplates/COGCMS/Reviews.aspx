<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Testimonials.CogCmsTestimonial.html '
  ' Example usage: '
%>

<blockquote class="card testimonial">
  <div class="row">
    <div class="col-12 col-md-4 p-5">
    <% If Not String.IsNullOrEmpty(testimonial.Image) Then %>
      <picture>
        <source srcset="<%=testimonial.Image %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" media="(min-width: 1200px)" width="400">
        <source srcset="<%=testimonial.Image %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" media="(min-width: 992px)" width="400">
        <img src="<%=testimonial.Image %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=testimonial.SourceName %>" alt="<%=testimonial.SourceName%>" class="card-img-start bg-cover lazyload" loading="lazy" />
      </picture>
    <% End If %>
  </div>

    <div class="card-body col-12 col-md-8">
      <div class="d-flex justify-content-between">       
        
        <% If Not String.IsNullOrEmpty(testimonial.Date) Then %>
        <time class="ms-auto"><%=testimonial.Date%></time>
        <% End If %>
      </div>
      
      <p class="card-text p-5">"<%=testimonial.Body %>"</p>
    </div>
  </div>

  <div class="card-meta">
    <hr class="card-meta-divider" />
    <div class="ms-auto">
      — 
      <% If Not String.IsNullOrEmpty(testimonial.SourceName) Then %>
      <cite><%=testimonial.SourceName%></cite>
      <% End If %> 
      <% If testimonial.Rating > 0 Then %>
      <p class="testimonial__rating">
        <% For j As Integer = 1 To testimonial.Rating %>
        <i class="fa-solid fa-star"></i>
        <% Next %>
        <% For j As Integer = testimonial.Rating To 4 %>
        <i class="fa-regular fa-star"></i>
        <% Next %>
        <span class="visually-hidden">Rating: <%= testimonial.Rating %> / 5 </span>
      </p>
      <% End If %>
      <% If Not String.IsNullOrEmpty(testimonial.Location) Then %>
      <cite>, <%=testimonial.Location%></cite>
      <% End If %>
    </div>
  </div>
</blockquote>
