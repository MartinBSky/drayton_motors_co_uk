<% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.OffersTitle1) Then %>

<hr />

<!-- start: offer title 1 -->
<div class="container">
  <h2 class="heading_subtitle"><%=_cogCmsNewCarModel.OffersTitle1 %></h2>
</div>
<!-- end: offer title 1 -->

<% End If %>

<% If _cogCmsNewCarModel.Offers.Any() %>

<hr />

<!-- start: offer pages (1) -->
<section class="section">
  <div class="container">
  <h2 class="heading_subtitle">Offer Pages</h2>
          
  <div class="row">

    <% For each offer In _cogCmsNewCarModel.Offers %>
      <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
    <% Next %>
    
  </div>
</div>
</section>
<!-- end: offer pages (1) -->

<% End If %>

<% If _cogCmsNewCarModel.OffersInline.Any() %>   

<hr />

<!-- start: inline offers (1) -->
<section class="section">
  <div class="container">
  <h2 class="heading_subtitle">Inline offers</h2>

  <div class="row">
    
    <% For each offer In _cogCmsNewCarModel.OffersInline %>
      <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
    <% Next %>

  </div>
</div>
</section>
<!-- end: inline offers (1) -->

<% End If %>

<% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.OffersTitle2) %>

<hr />

<!-- start: offer title 2 -->
<div class="container">
  <h2 class="heading_subtitle"><%=_cogCmsNewCarModel.OffersTitle2 %></h2>
</div>
<!-- end: offer title 2 -->

<% End If %>

<% If _cogCmsNewCarModel.Offers2.Any() %>

<hr />

<!-- start: offer pages (2) -->
<section class="section">
  <div class="container">
          
  <div class="row">

    <% For each offer In _cogCmsNewCarModel.Offers2 %>
      <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
    <% Next %>
    
  </div>
</div>
</section>
<!-- end: offer pages (2) -->

<% End If %>

<% If _cogCmsNewCarModel.OffersInline2.Any() %>   

<hr />

<!-- start: inline offers (2) -->
<section class="section">
  <div class="container">
  <h2 class="heading_subtitle">Inline offers</h2>

  <div class="row">
    
    <% For each offer In _cogCmsNewCarModel.OffersInline2 %>
      <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
    <% Next %>

  </div>
</div>
</section>
<!-- end: inline offers (2) -->

<% End If %>

<% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.OffersTitle3) Then %>

<hr />

<!-- start: offer title 3 -->
<div class="container">
  <h2 class="heading_subtitle"><%=_cogCmsNewCarModel.OffersTitle3 %></h2>
</div>
<!-- end: offer title 3 -->

<% End If %>

<% If _cogCmsNewCarModel.Offers3.Any() %>

<hr />

<!-- start: offer pages (3) -->
<section class="section">
  <div class="container">
          
  <div class="row">

    <% For each offer In _cogCmsNewCarModel.Offers3 %>
      <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
    <% Next %>
    
  </div>
</div>
</section>
<!-- end: offer pages (3) -->

<% End If %>

<% If _cogCmsNewCarModel.OffersInline3.Any() %>   

<hr />

<!-- start: inline offers (3) -->
<section class="section">
  <div class="container">
  <h2 class="heading_subtitle">Inline offers</h2>

  <div class="row">
    
    <% For each offer In _cogCmsNewCarModel.OffersInline3 %>
      <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
    <% Next %>

  </div>
</div>
</section>
<!-- end: inline offers (3) -->

<% End If %>

<% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.OffersTitle4) Then %>

<hr />

<!-- start: offer title 4 -->
<div class="container">
  <h2 class="heading_subtitle"><%=_cogCmsNewCarModel.OffersTitle4 %></h2>
</div>
<!-- end: offer title 4 -->

<% End If %>

<% If _cogCmsNewCarModel.Offers4.Any() %>

<hr />

<!-- start: offer pages (4) -->
<section class="section">
  <div class="container">
          
  <div class="row">

    <% For each offer In _cogCmsNewCarModel.Offers4 %>
      <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
    <% Next %>
    
  </div>
</div>
</section>
<!-- end: offer pages (4) -->

<% End If %>

<% If _cogCmsNewCarModel.OffersInline4.Any() %>   

<hr />

<!-- start: inline offers (4) -->
<section class="section">
  <div class="container">
  <h2 class="heading_subtitle">Inline offers</h2>

  <div class="row">
    
    <% For each offer In _cogCmsNewCarModel.OffersInline4 %>
      <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
    <% Next %>

  </div>
</div>
</section>
<!-- end: inline offers (4) -->

<% End If %>

<% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.OffersTitle5) Then %>

<hr />

<!-- start: offer title 5 -->
<div class="container">
  <h2 class="heading_subtitle"><%=_cogCmsNewCarModel.OffersTitle5 %></h2>
</div>
<!-- end: offer title 5 -->

<% End If %>

<% If _cogCmsNewCarModel.Offers5.Any() %>

<hr />

<!-- start: offer pages (5) -->
<section class="section">
  <div class="container">
          
  <div class="row">

    <% For each offer In _cogCmsNewCarModel.Offers5 %>
      <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
    <% Next %>
    
  </div>
</div>
</section>
<!-- end: offer pages (5) -->

<% End If %>

<% If _cogCmsNewCarModel.OffersInline5.Any() %>   

<hr />

<!-- start: inline offers (5) -->
<section class="section">
  <div class="container">
  <h2 class="heading_subtitle">Inline offers</h2>

  <div class="row">
    
    <% For each offer In _cogCmsNewCarModel.OffersInline5 %>
      <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
    <% Next %>

  </div>
</div>
</section>
<!-- end: inline offers (5) -->

<% End If %>