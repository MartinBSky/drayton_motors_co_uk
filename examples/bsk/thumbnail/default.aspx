<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsOffersSection As CogCmsOffersSection = CmsOffersService.GetOffersSection()
  ReadOnly _cogCmsInlineOffers As List(Of CogCmsOfferInline) = CmsOffersService.GetInlineOffersByTag("")
  ReadOnly _cogCmsOffers As List(Of CogCmsOfferForList) = CmsOffersService.GetOffersByTag("")
</script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en" class="no-js">
<!--<![endif]-->

<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsOffersSection.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsOffersSection.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server">
    <% If String.IsNullOrEmpty(_cogCmsOffersSection.SeoInformation.CanonicalLink) Then %>
    <COG:SEOCanonical runat="server" />
    <% Else %>
    <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsOffersSection.SeoInformation.CanonicalLink + """ />") %>
    <% End If %>
    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>
  <script>
    window.dataLayer.push({
      'pageType': '<%=_cogCmsOffersSection.Title%>'
    });
    window.bsk = {
      pageType: '<%=_cogCmsOffersSection.Title%>'
    }
  </script>
</head>

<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
		<!--#include file="/inc/components/header.aspx" -->

    <section class="container-fluid px-0">
      <div class="px-4 py-4 mb-2 mb-md-5 text-center bg-dark text-white">
        <h1 class="display-5 fw-bold mb-3">Spotlight Components</h1>
        <div class="col-lg-6 mx-auto">
          <p class="lead mb-4">Bluesky Elements demo page spotlight components.</p>
        </div>
      </div>
    </section>

    <main class="main mb-5" id="main">

      <div class="container-xxl">
        <h3 class="fs-6 fw-normal my-3 text-muted text-center text-md-start">default</h3>
      </div>

      <section class="container-xxl overflow-hidden">

        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4 gy-4">

          <bsk-thumbnail link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text">

          </bsk-thumbnail>

          <bsk-thumbnail link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text"></bsk-thumbnail>

          <bsk-thumbnail link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text"></bsk-thumbnail>

          <bsk-thumbnail link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text"></bsk-thumbnail>
        </div>


      </section>


      <div class="container-xxl">
        <h3 class="fs-6 fw-normal my-3 text-muted text-center text-md-start">hover variant</h3>
      </div>

      <section class="container-xxl overflow-hidden">

        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4 gy-4">

          <bsk-thumbnail is="hover" link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text">

          </bsk-thumbnail>

          <bsk-thumbnail is="hover" link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text"></bsk-thumbnail>

          <bsk-thumbnail is="hover" link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text"></bsk-thumbnail>

          <bsk-thumbnail is="hover" link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text"></bsk-thumbnail>
        </div>


      </section>


      <div class="container-xxl">
        <h3 class="fs-6 fw-normal my-3 text-muted text-center text-md-start">hover variant with logo links</h3>
      </div>

      <section class="container-xxl overflow-hidden">

        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4 gy-4">

          <bsk-thumbnail is="hover" link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text">
            <span slot="logo-links">
              <bsk-thumbnail-logo-links
                logo-link-one="audi, /audi/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/audi.png"
                logo-link-two="ford, /ford/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/ford.png"
                logo-link-three="seat,/seat/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/seat.png"
                logo-link-four="skoda, /skoda/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/skoda.png"
                logo-link-five="volkswagen, /volkswagen/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/volkswagen.png"
                logo-link-six="volvo, /volvo/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/volvo.png">
              </bsk-thumbnail-logo-links>
            </span>
          </bsk-thumbnail>

          <bsk-thumbnail is="hover" link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text">
            <span slot="logo-links">
              <bsk-thumbnail-logo-links
                logo-link-one="audi, /audi/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/audi.png"
                logo-link-two="ford, /ford/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/ford.png"
                logo-link-three="seat,/seat/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/seat.png"
                logo-link-four="skoda, /skoda/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/skoda.png"
                logo-link-five="volkswagen, /volkswagen/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/volkswagen.png"
                logo-link-six="volvo, /volvo/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/volvo.png">
              </bsk-thumbnail-logo-links>
            </span>
          </bsk-thumbnail>
          <bsk-thumbnail is="hover" link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text">
            <span slot="logo-links">
              <bsk-thumbnail-logo-links
                logo-link-one="audi, /audi/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/audi.png"
                logo-link-two="ford, /ford/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/ford.png"
                logo-link-three="seat,/seat/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/seat.png"
                logo-link-four="skoda, /skoda/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/skoda.png"
                logo-link-five="volkswagen, /volkswagen/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/volkswagen.png"
                logo-link-six="volvo, /volvo/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/volvo.png">
              </bsk-thumbnail-logo-links>
            </span>
          </bsk-thumbnail>
          <bsk-thumbnail is="hover" link-url="/new-cars/"
            img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg" title="Thumbnail Title"
            body="Thumbnail Body Text">
            <span slot="logo-links">
              <bsk-thumbnail-logo-links
                logo-link-one="audi, /audi/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/audi.png"
                logo-link-two="ford, /ford/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/ford.png"
                logo-link-three="seat,/seat/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/seat.png"
                logo-link-four="skoda, /skoda/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/skoda.png"
                logo-link-five="volkswagen, /volkswagen/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/volkswagen.png"
                logo-link-six="volvo, /volvo/new-cars/, https://bluesky.sirv.com/Websites/Mon%20Motors/logos/volvo.png">
              </bsk-thumbnail-logo-links>
            </span>
          </bsk-thumbnail>

        </div>

      </section>


    </main>
    <!--#include file="/inc/components/footer.aspx" -->
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>

</html>