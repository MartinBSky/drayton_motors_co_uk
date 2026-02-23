<%
  ' Template file to be used to ensure DRY code for COG CMS loops '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Offers.CogCmsOfferInline.html '
  ' Example usage: '
%>

<!-- start: inline offer -->
<div class="col-12">

  <!-- start: list item -->
  <article class="card offer offer_inline">

    <% If Not String.IsNullOrEmpty(offer.Image) %>
      <picture>
        <source srcset="<%=offer.Image %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" media="(min-width: 1200px)" width="1110">
        <source srcset="<%=offer.Image %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" media="(min-width: 992px)" width="1110">
        <img src="<%=offer.Image %>?width=400&amp;height=300&amp;scale=both&amp;mode=crop" alt="<%=offer.Title %>" alt="<%=offer.Title%>" class="offer__image lazyload card-img-top" loading="lazy" />
      </picture>
    <% End If %>

    <!-- start: offer content -->
    <div class="card-body offer__content">

      <!-- start: title -->
      <h2 class="card-title offer__title"><%=offer.Title %></h2>
      <!-- end: title -->

      <div class="d-flex justify-content-between">

        <% If Not String.IsNullOrEmpty(offer.Price) %>
        <!-- start: price -->
          <p class="offer__price">£<%=FormatNumber(offer.Price) %></p>
        <!-- end: price -->
        <% End If %>
        
        <% If Not String.IsNullOrEmpty(offer.Saving) %>
        <!-- start: saving -->
          <p class="offer__saving">£<%=FormatNumber(offer.Saving) %></p>
        <!-- end: saving -->
        <% End If %>
      </div>

      <% If Not String.IsNullOrEmpty(offer.Body) %>
        <!-- start: body -->
        <%=offer.Body %>
        <!-- end: body -->
      <% End If %>
      
      <% If offer.FinanceDetails.Any() %>
        <!-- start: finance details -->
        <table class="offer__table table">
          <tbody>
            <% For each financeInfo In offer.FinanceDetails %>
              <tr>
                <th><%=financeInfo.Label %></th>
                <td><%=financeInfo.Value %></td>
              </tr>
            <% Next %>
          </tbody>
        </table>
        <!-- end: finance details -->
      <% End If %>

      <% If Not String.IsNullOrEmpty(offer.Terms) %>
        <!-- start: terms -->
        <p class="offer__terms"><small><%=offer.Terms %></small></p>
        <!-- end: terms -->
      <% End If %>

      <% If Not String.IsNullOrEmpty(offer.CallToActionUrl) %>
        <!-- start: call to action -->
        <a href="<%=offer.CallToActionUrl %>" class="btn btn-primary" title="<%=offer.Title %>">
          <% If Not String.IsNullOrEmpty(offer.CallToActionText) %>
            <%=offer.CallToActionText %>
          <% Else %>
            Find out more
          <% End If %>
        </a>
        <!-- end: call to action -->
      <% End If %>

    </div>
    <!-- end: offer content -->

  </article>
  <!-- end: list item -->

</div>
<!-- end: inline offer -->