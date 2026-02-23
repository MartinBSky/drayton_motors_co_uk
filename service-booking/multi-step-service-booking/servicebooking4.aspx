<%@ Page Language="vb" AutoEventWireup="false" CodeFile="servicebooking4.aspx.vb" Inherits="ServiceBooking4" %>
<script runat="server">
  ReadOnly _cogCmsHomePage As CogCmsHomePageModel = CmsPagesService.GetHomePage()
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Service Booking")
</script>


<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title>#pagetitle#</title>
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
      'pageType': 'Service Booking - Step 4'
    });

    window.bsk = {pageType: 'Service Booking - Step 4'}
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->

    <main class="main mb-5" id="main">

      <div class="py-5 bg-light mb-2">
        <div class="container">
          <div class="row row align-items-sm-center">
            <div class="col-12 col-md-6">
              <h1 class="h4 mb-0 text-capitalize"><%= _cogCmsPageFolder.Title %></h1>
            </div>
            <div class="col-12 col-md-6">
              <nav aria-label="breadcrumb">
                <ol class="breadcrumb breadcrumb-no-gutter justify-content-md-end mb-0">
                  <li class="breadcrumb-item"><a href="/">Home</a></li>
                  <li class="breadcrumb-item active" aria-current="page"><%= _cogCmsPageFolder.Title %></li>
                </ol>
              </nav>
            </div>
          </div>
        </div>
      </div>

      <div class="container">
        <div class="row">
          <div class="col-12">

            <h1>Booking Complete</h1>
            <p>Thank you for booking your service.</p>

            <div class="booking-summary">
              <h2>Booking Summary</h2>

              <p>Your reg number:<br>
              <asp:Label ID="lblRegNo" runat="server"></asp:Label></p>

              <p>Your car:<br>
              <asp:Label ID="lblCar" runat="server"></asp:Label></p>

              <p>Your car's mileage:<br>
              <asp:Label ID="lblMileage" runat="server"></asp:Label></p>

              <p>Your service:<br>
              <asp:Label ID="lblService" runat="server"></asp:Label></p>

              <p>Your chosen extras:<br>
              <asp:Label ID="lblExtras" runat="server"></asp:Label></p>

              <p>Your comments:<br>
              <asp:Label ID="lblComments" runat="server"></asp:Label></p>

              <p>Your chosen location:<br>
              <asp:Label ID="lblLocation" runat="server"></asp:Label></p>

              <p>Your service date:<br>
              <asp:Label ID="lblDate" runat="server"></asp:Label></p>

              <p>Your total price:<br>
              <strong><asp:Label ID="lblTotalPrice" runat="server"></asp:Label></strong></p>
            </div>

          </div><!-- Col End -->
        </div><!-- Row End -->
      </div><!-- Container End -->

    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>