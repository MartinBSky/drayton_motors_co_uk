<div class="container-xxl">
    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.OffersTitle1) Then %>
    <hr />
    <!-- start: offer title 1 -->
    <h2 class="heading_subtitle"><%=_cogCmsNewModel.OffersTitle1 %></h2>
    <!-- end: offer title 1 -->
    <% End If %>
    <% If _cogCmsNewModel.Offers.Any() %>
    <hr />
    <!-- start: offer pages (1) -->
    <section>
        <h2 class="heading_subtitle">Offer Pages</h2>
        <div class="row">
            <% For each offer In _cogCmsNewModel.Offers %>
            <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
            <% Next %>
        </div>
    </section>
    <!-- end: offer pages (1) -->
    <% End If %>
    <% If _cogCmsNewModel.OffersInline.Any() %>
    <hr />
    <!-- start: inline offers (1) -->
    <section>
        <h2 class="heading_subtitle">Inline offers</h2>
        <div class="row">
            <% For each offer In _cogCmsNewModel.OffersInline %>
            <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
            <% Next %>
        </div>
    </section>
    <!-- end: inline offers (1) -->
    <% End If %>
    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.OffersTitle2) %>
    <hr />
    <!-- start: offer title 2 -->
    <h2 class="heading_subtitle"><%=_cogCmsNewModel.OffersTitle2 %></h2>
    <!-- end: offer title 2 -->
    <% End If %>
    <% If _cogCmsNewModel.Offers2.Any() %>
    <hr />
    <!-- start: offer pages (2) -->
    <section>
        <div class="row">
            <% For each offer In _cogCmsNewModel.Offers2 %>
            <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
            <% Next %>
        </div>
    </section>
    <!-- end: offer pages (2) -->
    <% End If %>
    <% If _cogCmsNewModel.OffersInline2.Any() %>
    <hr />
    <!-- start: inline offers (2) -->
    <section>
        <h2 class="heading_subtitle">Inline offers</h2>
        <div class="row">
            <% For each offer In _cogCmsNewModel.OffersInline2 %>
            <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
            <% Next %>
        </div>
    </section>
    <!-- end: inline offers (2) -->
    <% End If %>
    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.OffersTitle3) Then %>
    <hr />
    <!-- start: offer title 3 -->
    <h2 class="heading_subtitle"><%=_cogCmsNewModel.OffersTitle3 %></h2>
    <!-- end: offer title 3 -->
    <% End If %>
    <% If _cogCmsNewModel.Offers3.Any() %>
    <hr />
    <!-- start: offer pages (3) -->
    <section>
        <div class="row">
            <% For each offer In _cogCmsNewModel.Offers3 %>
            <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
            <% Next %>
        </div>
    </section>
    <!-- end: offer pages (3) -->
    <% End If %>
    <% If _cogCmsNewModel.OffersInline3.Any() %>
    <hr />
    <!-- start: inline offers (3) -->
    <section>
        <h2 class="heading_subtitle">Inline offers</h2>
        <div class="row">
            <% For each offer In _cogCmsNewModel.OffersInline3 %>
            <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
            <% Next %>
        </div>
    </section>
    <!-- end: inline offers (3) -->
    <% End If %>
    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.OffersTitle4) Then %>
    <hr />
    <!-- start: offer title 4 -->
    <h2 class="heading_subtitle"><%=_cogCmsNewModel.OffersTitle4 %></h2>
    <!-- end: offer title 4 -->
    <% End If %>
    <% If _cogCmsNewModel.Offers4.Any() %>
    <hr />
    <!-- start: offer pages (4) -->
    <section>
        <div class="row">
            <% For each offer In _cogCmsNewModel.Offers4 %>
            <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
            <% Next %>
        </div>
    </section>
    <!-- end: offer pages (4) -->
    <% End If %>
    <% If _cogCmsNewModel.OffersInline4.Any() %>
    <hr />
    <!-- start: inline offers (4) -->
    <section>
        <h2 class="heading_subtitle">Inline offers</h2>
        <div class="row">
            <% For each offer In _cogCmsNewModel.OffersInline4 %>
            <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
            <% Next %>
        </div>
    </section>
    <!-- end: inline offers (4) -->
    <% End If %>
    <% If Not String.IsNullOrEmpty(_cogCmsNewModel.OffersTitle5) Then %>
    <hr />
    <!-- start: offer title 5 -->
    <h2 class="heading_subtitle"><%=_cogCmsNewModel.OffersTitle5 %></h2>
    <!-- end: offer title 5 -->
    <% End If %>
    <% If _cogCmsNewModel.Offers5.Any() %>
    <hr />
    <!-- start: offer pages (5) -->
    <section>
        <div class="row">
            <% For each offer In _cogCmsNewModel.Offers5 %>
            <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
            <% Next %>
        </div>
    </section>
    <!-- end: offer pages (5) -->
    <% End If %>
    <% If _cogCmsNewModel.OffersInline5.Any() %>
    <hr />
    <!-- start: inline offers (5) -->
    <section>
        <h2 class="heading_subtitle">Inline offers</h2>
        <div class="row">
            <% For each offer In _cogCmsNewModel.OffersInline5 %>
            <!--#include file="/COGTemplates/COGCMS/OfferInline.aspx" -->
            <% Next %>
        </div>
    </section>
    <!-- end: inline offers (5) -->
    <% End If %>
</div>