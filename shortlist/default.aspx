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

<body v-cloak class="page">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>
    <!--#include file="/inc/modules/template-logic/return-video-id.aspx" -->


    <main>

      <div class="container">
        <bsk-shortlist-ajax used-list-url="/inc/modules/used-list/ajax-test.aspx" rm-delay-time="250"></bsk-shortlist-ajax>
        <bsk-shortlist-loading></bsk-shortlist-loading>
    </div>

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
        <bsk-shortlist-modal>
          <span slot="modal-body">
            <bsk-shortlist-confirm></bsk-shortlist-confirm>
          </span>
        </bsk-shortlist-modal>
    </main>


    <!-- <script defer="defer" src="/js/sl-bsk.js"></script> -->
  </form>
  <!--#include file="/inc/foot/foot.aspx" -->
  <script defer="defer" src="/js/search-counter.js"></script>


</body>

</html>