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

        <section class="container">
            <div class="row">
                <div class="col-12">
                    <article style="max-width: 400px;">
                        <bsk-shortlist-global-heart child-class="text-dark" shortlist-icon-color="green" shortlist-icon-width="1.5rem"></bsk-shortlist-global-heart>
                    </article>

                </div>
            </div>

        </section>
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <article style="max-width: 400px;">
                        <bsk-shortlist-local-heart
                        shortlist-icon-color="green" shortlist-icon-width="1.5rem"
                            data="{'url' : '/used-car-details/used-seat-ibiza-10-mpi-80ps-fr-5-door-2046-hatchback-magnetic-grey-manual-petrol/id-5296/','manufacturer' : 'SEAT','model' : 'Ibiza','version' : '1.0 MPI (80ps) FR 5-Door. 20469 MILES ONLY','reg' : '19','year' : '2019','image' : 'https://bluesky.cdn.imgeng.in/cogstock-images/32487b44-a8b7-4994-8ce4-be9fa474feb2.jpg?imgeng=/w_300/','price' : '13,250','image' : 'https://bluesky.cdn.imgeng.in/cogstock-images/32487b44-a8b7-4994-8ce4-be9fa474feb2.jpg?imgeng=/w_300/','colour' : 'Magnetic Grey','mileage' : '20,649','fuelType' : 'Petrol','fuelType' : 'Petrol','transmission' : 'Manual','stockId' : '5296'}"

                            >
                          </bsk-shortlist-local-heart>

                        <bsk-shortlist-local-heart
                        shortlist-icon-color="green" shortlist-icon-width="1.5rem"
                            data="{'url' : '/used-car-details/used-audi-a3-sport-hatchback-manual-diesel/id-7262/','manufacturer' : 'Audi','model' : 'A3','version' : 'Sport','reg' : '~','year' : '~','image' : 'https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/','price' : '6,500','image' : 'https://bluesky.cdn.imgeng.in/cogstock-images/d2ba05b4-c3bd-46bb-841e-d3420211763d.jpg?imgeng=/w_300/','colour' : '~','mileage' : '65,000','fuelType' : 'Diesel','fuelType' : 'Diesel','transmission' : 'Manual','stockId' : '7262'}"
                           ></bsk-shortlist-local-heart>
                    </article>
                </div>
            </div>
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
          <h5>Great news! This has been added to your shortlist</h5>
          <a href="/shortlist/">view shortlist</a>
          <a href="#" data-bs-dismiss="modal">contine browsing</a>
        </span>
      </bsk-shortlist-modal>

    </main>


    <!-- <script defer="defer" src="/js/sl-bsk.js"></script> -->
  </form>
  <!--#include file="/inc/foot/foot.aspx" -->
  <script defer="defer" src="/js/search-counter.js"></script>


</body>

</html>