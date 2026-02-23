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
<html lang="en"
    class="no-js">
<!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title><%=_cogCmsOffersSection.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsOffersSection.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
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

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <section class="container-fluid px-0">
            <div class="px-4 py-4 mb-2 mb-md-5 text-center bg-dark text-white">
                <h1 class="display-5 fw-bold mb-3">Banner Carousel & Slide Components</h1>
                <div class="col-lg-6 mx-auto">
                    <p class="lead mb-4">Bluesky Elements demo page slick.js banner carousel + components.</p>
                </div>
            </div>
        </section>
        <main class="main"
            id="main">
            <bsk-carousel-banner v-cloak>
                <span slot="slides">
                    <bsk-carousel-banner-slide v-cloak
                        youtube-id="ywFnUyzBb6I"
                        headline="I am the 1st video"
                        synopsis="I am a test synopsis"
                        button-text="Search Our Stock"
                        link-url="https://www.blueskyinteractive.com"
                        img-src="https://bluesky-cogcms.cdn.imgeng.in/media/kb4hlthl/group-inspire-ext-brand.jpg">
                    </bsk-carousel-banner-slide>
                    <bsk-carousel-banner-slide v-cloak
                        youtube-id="5a-U1UXERf4"
                        headline="I am the 2nd video"
                        synopsis="I am a test synopsis"
                        button-text="Search Our Stock"
                        link-url="https://www.blueskyinteractive.com"
                        img-src="https://bluesky-cogcms.cdn.imgeng.in/media/kb4hlthl/group-inspire-ext-brand.jpg">
                    </bsk-carousel-banner-slide>
                    <bsk-carousel-banner-slide v-cloak
                        overlay="false"
                        link-url="https://www.blueskyinteractive.com"
                        img-src="https://bluesky-cogcms.cdn.imgeng.in/media/kb4hlthl/group-inspire-ext-brand.jpg">
                    </bsk-carousel-banner-slide>
                    <bsk-carousel-banner-slide v-cloak
                        headline="I am the 2nd headline"
                        synopsis="I am a test synopsis"
                        button-text="Search Our Stock"
                        link-url="https://www.blueskyinteractive.com"
                        img-src="https://bluesky-cogcms.cdn.imgeng.in/media/kb4hlthl/group-inspire-ext-brand.jpg">
                    </bsk-carousel-banner-slide>
                </span>
            </bsk-carousel-banner>
            <!-- Page Hero Banners : START -->
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Page Hero Spotlights</h3>
            </div>
            <% Dim _cogCmsHomeBannerBgImage As List(Of CogCmsBanner) = CmsBannersService.GetBannersByFolderNodeId("270331") %>
            <bsk-hero-spotlights main-spotlight-img="<%= _cogCmsHomeBannerBgImage(0).Image %>"
                main-spotlight-headline="<%= _cogCmsHomeBannerBgImage(0).BannerHeadline %>"
                main-spotlight-subheadline="This is a main spotlight subheadline"
                second-spotlight-img="<%= _cogCmsHomeBannerBgImage(1).Image %>"
                second-spotlight-url="<%= _cogCmsHomeBannerBgImage(1).Url %>"
                third-spotlight-img="<%= _cogCmsHomeBannerBgImage(2).Image %>"
                third-spotlight-url="<%= _cogCmsHomeBannerBgImage(2).Url %>">
                <span slot="main-spotlight-copy">
                    <p>Hello I'm new banner copy block</p>
                </span>
                <span slot="second-spotlight-copy">
                    <p class="m-0"><%= _cogCmsHomeBannerBgImage(1).BannerHeadline %></p>
                </span>
                <div slot="third-spotlight-copy">
                    <p><%= _cogCmsHomeBannerBgImage(2).BannerHeadline %></p>
                    <p class="mb-0">and second line</p>
                </div>
            </bsk-hero-spotlights>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>