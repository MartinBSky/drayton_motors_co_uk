<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title>Shortlist</title>
  <meta name="description" content="#pagedescription#">
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server">
    <COG:SEOCanonical runat="server" />
    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageType': 'Shortlist'
    });

    window.bsk = {pageType: 'Shortlist'}
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->

    <main>

      <main>

        <div class="container">
          <div class="row" id="used-list">
            <!-- Short List Cars : START -->
            <div v-scope="ShortListData()" v-cloak>
              <!-- No Items -->
              <div v-if="slStore.count === 0">
                <p>Add some items to your shortlist</p>
              </div>
              <!-- With Items -->
              <div v-else class="row">
                <!-- Shortlist Item : START -->
                <div v-for="car in data" class="col-12 col-md-6 col-xl-4 list-col-12 mb-4 grid-item">
                  <article class="card text-center">
                    <a :href="car.url" class="gtm-track--repeater_image card-head" :title="`${car.manufacturer} ${car.model} | £${car.price}`"
                      data-vehicle_regyear="~" :data-vehicle_manufacturer="car.manufacturer" :data-vehicle_model="car.modle" data-vehicle_version=""
                      :data-vehicle_price="car.price" :data-vehicle_stockid="car.stockID" data-item_index="1" data-link_identifier="list image"
                      data-item_description="Car Thumbnail">
                      <img :src="car.image" width="300" :alt="..." class="card-img-top ls-is-cached lazyloaded">
                      <noscript>
                        <img class="card-img-top" :src="car.image" :alt="...">
                      </noscript>
                    </a>
                    <div class="card-body">
                      <h3 class="card-title fs-6">
                        <a :href="car.url" class="text-muted text-decoration-none gtm-track--repeater_heading">
                          <span class="small fw-bold d-block">{{car.manufacturer}}</span>
                          <span>{{car.model}}</span>
                          <span>{{car.version}}</span>
                        </a>
                      </h3>
                      <table class="d-flex mb-4">
                        <tbody class="w-100">
                          <tr class="d-flex justify-content-between">
                            <th>Price</th>
                            <td>{{car.price}}</td>
                          </tr>
                        </tbody>
                      </table>
                      <table class="d-flex mb-2">
                        <tbody class="w-100">
                          <tr class="d-flex justify-content-between">
                            <th>Color</th>
                            <td>{{car.colour}}</td>
                          </tr>
                          <tr class="d-flex justify-content-between">
                            <th>Mileage</th>
                            <td>{{car.mileage}} miles</td>
                          </tr>
                          <tr class="d-flex justify-content-between">
                            <th>Fuel</th>
                            <td>{{car.fuelType}}</td>
                          </tr>
                          <tr class="d-flex justify-content-between">
                          </tr>
                          <tr class="d-flex justify-content-between">
                            <th>Transmission</th>
                            <td>{{car.transmission}}</td>
                          </tr>
                          <tr class="d-flex justify-content-between">
                            <th>Reg Year</th>
                            <td>{{car.reg}}</td>
                          </tr>
                          <tr class="d-flex justify-content-between">
                            <th>Location</th>
                            <td>
                              <a href="/find-us/boilerplate/8685/DealershipDetails.aspx">Boilerplate</a>
                            </td>
                          </tr>
                        </tbody>
                      </table>
                      <a :href="car.url"
                        class="d-flex justify-content-center btn btn-outline-primary btn-block gtm-track--repeater_button">
                        View car details
                      </a>
                    </div>
                  </article>
                </div>
                <!-- Shortlist Item : END -->
              </div>
            </div>
            <!-- Short List Cars : END -->
          </div>
          </div>
      </main>

    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
