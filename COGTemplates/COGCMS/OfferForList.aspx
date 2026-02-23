<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Offers.CogCmsOfferForList.html '
  ' Example usage: '
%>

<!-- start: offer for list -->
<div class="col-12 col-md-6 col-lg-4">

  <!-- start: list item -->
  <article class="card offer offer_page">
                    
    <% If Not String.IsNullOrEmpty(offer.ListImage) %>
      <!-- start: image -->
      <a href="<%=offer.Url %>" class="offer__link" class="gtm-track--repeater_image">
        <figure class="lazyload_fade">
          <img
            src="<%=offer.ListImage%>?width=400&amp;quality=1" data-src="<%=offer.ListImage%>?width=400"
            alt="<%=offer.ListTitle %>"
            class="offer__img lazyload card-img-top"
            loading="lazy"
          >
          <noscript>
            <img
              src="<%=offer.ListImage%>?width=400"
              alt="<%=offer.ListTitle %>"
              class="card-img-top"
            >
          </noscript>
        </figure>
      </a>
      <!-- end: image -->
    <% End If %>

    <!-- start: offer content -->
    <div class="card-body offer__content">
  
      <!-- start: title -->
      <h2 class="card-title offer__title"><a href="<%=offer.Url %>" class="gtm-track--repeater_heading"><%=offer.ListTitle %></a></h2>
      <!-- end: title -->

      <div class="d-flex justify-content-between">
        <% If Not String.IsNullOrEmpty(offer.Price) And CInt(offer.Price) > 0 %>
        <!-- start: price -->
        <p class="offer__price">£<%=FormatNumber(offer.Price) %></></p>
        <!-- end: price -->
        <% End If %>
        
        <% If Not String.IsNullOrEmpty(offer.Saving) And CInt(offer.Saving) > 0 %>
        <!-- start: saving -->
          <p class="offer__saving">Save £<%=FormatNumber(offer.Saving) %></></p>
        <!-- end: saving -->
        <% End If %>
      </div>

      <% If Not String.IsNullOrEmpty(offer.Synopsis) %>
        <!-- start: synopsis -->
        <p class="card-text offer__synopsis"><%=offer.Synopsis %></p>
        <!-- end: synopsis -->
      <% End If %>

      <!-- start: link -->
      <a href="<%=offer.Url %>" class="btn btn-primary gtm-track--repeater_btn" title="More on <%=offer.ListTitle %>">Find out more</a>
      <!-- end: link -->

    </div>
    <!-- end: offer content -->

  </article>
  <!-- end: list item -->

</div>
<!-- end: offer for list -->
