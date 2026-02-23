<!--#include file="/inc/modules/template-logic/not-null-or-empty-checker.aspx" -->
<section class="container">
    <% If _cogCmsTestimonials.Testimonials.Any() Then %>
    <div class="testimonial-listing">
        <div class="row">

            <%
                Dim Count As Integer = 1
                For each testimonial In _cogCmsTestimonials.Testimonials
            %>
            <div class="col-12 <%= If(Count > 1, "col-lg-6", "") %>">
                <bsk-review
                    is="bordered"
                    img-src="<%= ifNotNull(testimonial.Image) %>"
                    source-name="<%= ifNotNull(testimonial.SourceName) %>"
                    location="<%= ifNotNull(testimonial.Location) %>"
                    rating="<%= ifNotNull(testimonial.Rating) %>"
                    review-date="<%= ifNotNull(testimonial.Date) %>"
                >
                    <span slot="body">
                        <%=testimonial.Body %>
                    </span>
                </bsk-review>
            </div>
            <%
                Count += 1
                Next
            %>
        </div>
    </div>
    <% End If %>
</section>