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
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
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
  </script>
</head>
<body class="page page_home">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main page__main" id="main">

      <div class="container">

        <% If _cogCmsHomeBanners.Any() Then %>
        <!-- START: slider -->
        <div class="slider">
        
          <% For Each banner In _cogCmsHomeBanners %>
            <div class="slider-item slider__slider-item">
              <!--#include file="/COGTemplates/COGCMS/Banner.aspx" -->
            </div>
          <% Next %>
          
        </div>
        <!-- END: slider -->
        <% End If %>

      </div>

      <div class="container">
      
        <!-- START: speedy search -->
        <!--#include file="/inc/modules/search/speedy-search.aspx" -->
        <!-- END: speedy search -->

      </div>

      <div class="container">
        <!-- START: featured carousel -->
        <div class="row">
          <div class="col">
            <div class="carousel carousel_vehicle">
              <cog:cogdynamicrepeater_v1 id="Repeater_Carousel" runat="server" datatype="UsedCarData" carsperpage="8" template="/COGTemplates/Vehicles/FeaturedCars.ascx" orderby="DATEADDED" orderbydirection="DESC" ShowOnlyCarsWithImages="True" />
            </div>
          </div>
        </div>
        <!-- END: featured carousel -->
      </div>

      <div class="container">
        <!-- START: text example -->
        <section>
          <div class="row">
            <div class="col">
              <h1><%=_cogCmsHomePage.Title%></h1>
              <%=_cogCmsHomePage.Grid %>
            </div>
          </div>
        </section>
        <!-- END: text example -->

        <!-- START: valuation widget -->
        <!--#include file="/inc/modules/valuation/valuation.aspx" -->
        <!-- END: valuation widget -->

      </div>
      
    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->
    
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
  <script src="/js/search-counter.js"></script>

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
