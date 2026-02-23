<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsHomePage As CogCmsHomePageModel = CmsPagesService.GetHomePage()
  ReadOnly _cogCmsHomeBanners As List(Of CogCmsBanner) = CmsBannersService.GetBannersByFolderNodeId(56008)
  ReadOnly _cogCmsHomeLightboxBanners As List(Of CogCmsBanner) = CmsBannersService.GetBannersByFolderNodeId(53717)

   ReadOnly _cogCmsfooterLinksPanel1 As CogCmsPanelItem = CmsPanelService.GetPanel("footerLinks")
</script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js">
<!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title><%=_cogCmsHomePage.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsHomePage.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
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

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:scriptmanager id="ScriptManager1"
            runat="server"></asp:scriptmanager>
        <!--#include file="/inc/modules/template-logic/return-video-id.aspx" -->
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <bsk-grid-section-spacer>
                <div class="container-xxl">
                    <bsk-repeater static-query="?vehicleType=Car"
                        load-count="24"
                        repeater-id="Repeater1"
                        grid-class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4 g-3"
                        list-class="row row-cols-1 gap-3"
                        list-grid="grid"
                        item-class="col">
                    </bsk-repeater>
                </div>
                <!-- Banner Slider : START -->
                <div class="container-fluid">
                    <% If _cogCmsHomeBanners.Any() Then %>
                    <bsk-carousel-banner dots="true"
                        v-cloak>
                        <span slot="slides">
                            <% For Each banner In _cogCmsHomeBanners %>
                            <bsk-carousel-banner-slide v-cloak
                                headline="<%= banner.BannerHeadline %>"
                                synopsis="<%= banner.BannerText %>"
                                button-text="<%= banner.ButtonValue %>"
                                link-url="<%=banner.Url %>"
                                img-src="<%=banner.Image %>"
                                img-src-small="<%= banner.SmallImage %>"
                                img-src-large="<%=banner.LargeImage %>"
                                youtube-id="<%= If(Not String.IsNullOrEmpty(banner.Video), extractVideoId(banner.Video), "false")  %>"
                                delay-video-load="false">
                            </bsk-carousel-banner-slide>
                            <% Next %>
                        </span>
                    </bsk-carousel-banner>
                    <% End If %>
                </div>
                <!-- Banner Slider : END -->
                <!-- 3 x Spots - Strip Variant : START -->
                <section class="exclude-from-gap">
                    <bsk-simple-spotlight-group class="d-block mb-0"
                        is="strip">
                        <bsk-simple-spotlight url="/"
                            icon="fa-regular fa-gear"
                            title="Exceptional Sales Staff"
                            is="strip">
                        </bsk-simple-spotlight>
                        <bsk-simple-spotlight url="/"
                            icon="fa-regular fa-motorcycle"
                            title="Award Winning Dealer Group"
                            is="strip">
                        </bsk-simple-spotlight>
                        <bsk-simple-spotlight url="/"
                            icon="fa-regular fa-car-side"
                            title="Click & Collect Available"
                            is="strip">
                        </bsk-simple-spotlight>
                    </bsk-simple-spotlight-group>
                </section>
                <!-- 3 x Spots - Strip Variant : END -->
                <!-- Select Redirect : START -->
                <section>
                    <bsk-select-redirect title="View Another Page"
                        subtitle="Use the select redirect to view another page">
                        <span slot="select">
                            <select class="form-select">
                                <option value="-1">All makes</option>
                                <option value="/offers//">Offers</option>
                                <option value="/news/">News</option>
                                <option value="/careers/">Careers</option>
                            </select>
                        </span>
                    </bsk-select-redirect>
                </section>
                <!-- Select Redirect : END -->
                <!-- Speedy Search : START -->
                <section class="">
                    <div class="container">
                        <!--#include file="/inc/modules/search/speedy-search.aspx" -->
                    </div>
                </section>
                <!-- Speedy Search : END -->
                <!-- CTA Section : START -->
                <section>
                    <bsk-cta-section-full-width title="Take an action now!"
                        body-text="Enter your registration number and mileage to get a free valuation today."
                        btn-text="Get a Free Valuation"
                        single="false"
                        aspectRatio="16/9"
                        img-src="https://www.ford.co.uk/content/dam/guxeu/rhd/central/cars/2021-fiesta/future-vehicle/billboards/ford-fiesta-eu-ACT_01_B479_Fiesta_Ext_Front_3_4_Static_MY23-copy-21x9-2160x925-nbso.jpg.renditions.extra-large.jpeg">
                    </bsk-cta-section-full-width>
                </section>
                <!-- CTA Section : END -->
                <!--3 x Spots Section : START -->
                <section class="exclude-from-gap bg-light"
                    style="padding: var(--component-gap) 0;">
                    <bsk-simple-spotlight-group class="d-block mb-0">
                        <bsk-simple-spotlight url="/"
                            icon="fa-regular fa-gear"
                            title="I am a spotlight title"
                            body="I am the body copy passed to the spotlight component"></bsk-simple-spotlight>
                        <bsk-simple-spotlight url="/"
                            icon="fa-regular fa-motorcycle"
                            title="I am a spotlight title"
                            body="I am the body copy passed to the spotlight component"></bsk-simple-spotlight>
                        <bsk-simple-spotlight url="/"
                            icon="fa-regular fa-car-side"
                            title="I am a spotlight title"
                            body="I am the body copy passed to the spotlight component"></bsk-simple-spotlight>
                    </bsk-simple-spotlight-group>
                </section>
                <!--3 x Spots Section : END -->
                <!-- Featured Cars : START -->
                <section>
                    <div class="container">
                        <h2 class="h1 text-center mb-4">Latest Stock</h2>
                        <div class="carousel carousel-dark card-carousel slick">
                            <cog:cogdynamicrepeater_v1 id="Repeater_Carousel"
                                runat="server"
                                datatype="UsedCarData"
                                carsperpage="8"
                                template="/COGTemplates/Vehicles/FeaturedCars.ascx"
                                orderby="DATEADDED"
                                orderbydirection="DESC"
                                ShowOnlyCarsWithImages="True" />
                        </div>
                    </div>
                </section>
                <!-- Featured Cars : END -->
                <!-- Slick and Masonry Grid : START -->
                <section class="container-xxl">
                    <bsk-grid-masonry slick-mob="true">
                        <span slot="grid">
                            <a href="/">
                                <img class="w-100 h-auto"
                                    src="https://cogcms.co.uk/media/2aabzdnr/fiesta-2.jpg"
                                    alt="">
                            </a>
                            <a href="/">
                                <img class="w-100 h-auto"
                                    src="https://cogcms.co.uk/media/2aabzdnr/fiesta-2.jpg"
                                    alt="">
                            </a>
                            <a href="/">
                                <img class="w-100 h-auto"
                                    src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg?imgeng=/w_400/h_300/m_cropbox/"
                                    alt="">
                            </a>
                            <a href="/">
                                <img class="w-100 h-auto"
                                    src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg?imgeng=/w_400/h_300/m_cropbox/"
                                    alt="">
                            </a>
                            <a href="/">
                                <img class="w-100 h-auto"
                                    src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg?imgeng=/w_400/h_300/m_cropbox/"
                                    alt="">
                            </a>
                        </span>
                    </bsk-grid-masonry>
                </section>
                <!-- Slick and Masonry Grid : END -->
                <!-- CTA Section - Part Ex Variant : START -->
                <section>
                    <bsk-cta-section is="part-exchange"
                        title="Part exchange your vehicle"
                        body-text="Enter your registration number and mileage to get a free valuation today."
                        btn-text="Get a Free Valuation"
                        single="false"
                        aspectRatio="16/9"
                        img-src="https://cogcms.co.uk/media/2aabzdnr/fiesta-2.jpg">
                    </bsk-cta-section>
                </section>
                <!-- CTA Section - Part Ex Variant : END -->
                <!-- Slick to Grid with Thumbnails : START -->
                <section class="container-xxl">
                    <bsk-grid-slick-to-row>
                        <span slot="grid">
                            <bsk-thumbnail is="hover"
                                link-url="/new-cars/"
                                img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg"
                                title="Thumbnail Title"
                                body="Thumbnail Body Text">
                            </bsk-thumbnail>
                            <bsk-thumbnail is="hover"
                                link-url="/new-cars/"
                                img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg"
                                title="Thumbnail Title"
                                body="Thumbnail Body Text"></bsk-thumbnail>
                            <bsk-thumbnail is="hover"
                                link-url="/new-cars/"
                                img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg"
                                title="Thumbnail Title"
                                body="Thumbnail Body Text"></bsk-thumbnail>
                            <bsk-thumbnail is="hover"
                                link-url="/new-cars/"
                                img-src="https://bluesky-cogcms.cdn.imgeng.in/media/vw5b5nnl/new-cars.jpg"
                                title="Thumbnail Title"
                                body="Thumbnail Body Text"></bsk-thumbnail>
                        </span>
                    </bsk-grid-slick-to-row>
                </section>
                <!-- Slick to Grid with Thumbnails : START -->
                <!-- CMS Grid : START -->
                <section class="">
                    <div class="container">
                        <div class="row">
                            <div class="col-12">
                                <h1><%=_cogCmsHomePage.Title%></h1>
                                <% modifyAndRenderGrid(_cogCmsHomePage.Grid) %>
                            </div>
                        </div>
                    </div>
                </section>
                <!-- CMS Grid : END -->
                <section>
                    <bsk-cta-section is="find-us"
                        title="Find our convenient locations"
                        btn-text="Find your nearest"
                        single="false"
                        aspectRatio="4/3"
                        link="/find-us/"
                        img-src="https://cogcms.co.uk/media/2aabzdnr/fiesta-2.jpg">
                    </bsk-cta-section>
                </section>
                <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
                <!--#include file="/inc/partials/shared/vehicle-repeater-tabs.aspx" -->
                <!--#include file="/inc/partials/shared/recently-viewed.aspx" -->
            </bsk-grid-section-spacer>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
    <script defer="defer"
        src="/js/search-counter.js"></script>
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