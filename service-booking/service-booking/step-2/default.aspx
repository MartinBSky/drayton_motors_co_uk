<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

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
      'pageType': 'Service Booking - Step 2'
    });
  </script>
</head>
<body class="page page_service-booking">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->
        
    <main class="main page__main" id="main">
        
      <div class="container"> 
        <div class="row">
          <div class="col-12 col-sm-8">
            <fieldset class="service-booking">
              <h1>Step 2 | Choose your Service & Location</h1>
              <p>Tell us about your car, and choose your service date and options. We'll do the rest!</p>
              <!--#include file="/inc/forms/service-booking-2.aspx" -->
            </fieldset>
          </div><!-- Col End -->
          <div class="col-12 col-sm-4">
            <div class="widget">
              <h3>Price match promise</h3>
            </div>
            <div class="widget">
              <h3>Can't be bothered with forms?</h3>
              <p class="tel">Ask questions & book over the phone<br><i class="far fa-phone"></i> <strong><COG:COGDealerRepeater_V1 ID="DealerServiceTel" runat="server" Template="/COGTemplates/DealerTelephone.ascx" LoadOnPostBack="True" /></strong></p>
              <div class="break"></div>
              <p class="live-chat">Easy instant online chat with one of our advisors<br><i class="far fa-comment"></i> <strong>Live Chat</strong></p>
            </div>
          </div><!-- Col End -->
        </div><!-- Row End -->
        <div class="row">
          <div class="col-12">
            <div class="widget">
              <h3>What do you get with a #sitename# service?</h3>
              <ul>
                <li>Item included in service</li>
                <li>Item included in service</li>
                <li>Item included in service</li>
                <li>Item included in service</li>
                <li>Item included in service</li>
                <li>Item included in service</li>
              </ul>
            </div>
          </div><!-- Col End -->
        </div><!-- Row End -->
      </div><!-- Container End -->         
            
    </main>
        
    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
  <script type="text/javascript" src="/core/js/assets/datetimepicker.js"></script>
  <script type="text/javascript" src="/js/service-booking/step-2.js"></script>
</body>
</html>
