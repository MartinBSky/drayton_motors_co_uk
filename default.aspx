<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsHomePage As CogCmsHomePageModel = CmsPagesService.GetHomePage()
  ReadOnly _cogCmsHomeBanners As List(Of CogCmsBanner) = CmsBannersService.GetBannersByFolderNodeId(56008)
  ReadOnly _cogCmsHomeLightboxBanners As List(Of CogCmsBanner) = CmsBannersService.GetBannersByFolderNodeId(53717)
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
  <title><%=_cogCmsHomePage.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsHomePage.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server">

    <% If String.IsNullOrEmpty(_cogCmsHomePage.SeoInformation.CanonicalLink) Then %>
    <COG:SEOCanonical runat="server" />
    <% Else %>
    <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsHomePage.SeoInformation.CanonicalLink + """ />") %>
    <% End If %>

    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageType': 'Home'
    });

    window.bsk = {
      pageType: 'Home'
    }
  </script>

</head>

<body class="page">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>
    <!--#include file="/inc/modules/template-logic/return-video-id.aspx" -->
    <!--#include file="/inc/components/header.aspx" -->

    <main class="main" id="main">

      <bsk-grid-section-spacer>
          <!-- Banner Slider : START -->
          <div class="container-fluid">
            <% If _cogCmsHomeBanners.Any() Then %>
            <bsk-carousel-banner dots="true" v-cloak>
              <% For Each banner In _cogCmsHomeBanners %>
              <bsk-carousel-banner-slide
                v-cloak
                headline="<%= banner.BannerHeadline %>"
                synopsis="<%= banner.BannerText %>"
                button-text="<%= banner.ButtonValue %>"
                link-url="/test"
                img-src="<%=banner.Image %>"
                img-src-small="<%= banner.SmallImage %>"
                img-src-large="<%=banner.LargeImage %>"
                youtube-id="<%= If(Not String.IsNullOrEmpty(banner.Video), extractVideoId(banner.Video), "false")  %>">
              </bsk-carousel-banner-slide>
              <% Next %>
            </bsk-carousel-banner>
            <% End If %>
          </div>
          <!-- Banner Slider : END -->

            <!--3 x Spots Section : START -->
            <section class="exclude-from-gap bg-light flex-c-col gap-5" style="padding: 5rem 0;">
              <div class="mb-0">
                <h2 class="h1 fw-bold mb-2 text-center">Stress-Free Buying</h2>
                <p class="text-center mb-0">We make buying a new vehicle as easy as buying an iPhone.</p>
              </div>

              <bsk-simple-spotlight-group class="d-block mb-0">
                <bsk-simple-spotlight icon="fa-regular fa-gear" title="I am a spotlight title"
                    body="I am the body copy passed to the spotlight component"></bsk-simple-spotlight>
                    <span class="vr px-0 h-50 d-none d-lg-block align-self-center"></span>
                    <bsk-simple-spotlight icon="fa-regular fa-gear" title="I am a spotlight title"
                    body="I am the body copy passed to the spotlight component"></bsk-simple-spotlight>
                    <span class="vr px-0 h-50 d-none d-lg-block align-self-center"></span>
                    <bsk-simple-spotlight icon="fa-regular fa-gear" title="I am a spotlight title"
                    body="I am the body copy passed to the spotlight component"></bsk-simple-spotlight>
                    <span class="vr px-0 h-50 d-none d-lg-block align-self-center"></span>
                    <bsk-simple-spotlight icon="fa-regular fa-gear" title="I am a spotlight title"
                    body="I am the body copy passed to the spotlight component"></bsk-simple-spotlight>
              </bsk-simple-spotlight-group>

              <div class="mb-0">
                <h2 class="h1 fw-bold mb-2 text-center">Great Upfront Pricing And A 100% Online Experience</h2>
              </div>

            </section>
            <!--3 x Spots Section : END -->




      <!-- Featured Cars : START -->
      <section>
        <div class="container">
          <h2 class="h1 text-center mb-4">Latest Stock</h2>
          <div class="carousel carousel-dark card-carousel slick">
            <cog:cogdynamicrepeater_v1 id="Repeater_Carousel" runat="server" datatype="UsedCarData" carsperpage="8"
              template="/COGTemplates/Vehicles/FeaturedCars.ascx" orderby="DATEADDED" orderbydirection="DESC"
              ShowOnlyCarsWithImages="True" />
          </div>
        </div>
      </section>
      <!-- Featured Cars : END -->


      <!-- CTA Section : START -->
      <section class="py-5 exclude-from-gap">
     <article class="flex-c-col gap-3 py-5">
      <i class="fa-regular fa-messages display-1 text-muted"></i>
      <h2 class="h1 mb-0">Speak To An Ambassador</h2>
      <p class="fs-3 mb-0">Call on <a class="text-dark" href="tel:01234 123 123">01234 123 123</a></p>
     </article>
      </section>
      <!-- CTA Section : END -->

    </bsk-grid-section-spacer>
    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
  <script defer="defer" src="/js/search-counter.js"></script>

  <% If _cogCmsHomeLightboxBanners.Any() Then %>
  <div style="display: none;">
    <div id="blueskybox">
      <% For Each banner In _cogCmsHomeLightboxBanners.Take(1) %>
      <!--#include file="/COGTemplates/COGCMS/Banner_Lightbox.aspx" -->
      <% Next %>
    </div>
  </div>
  <% End If %>

</body>

</html>