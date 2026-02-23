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
      'pageType': 'Service Booking - Email Error'
    });

    window.bsk = {pageType: 'Service Booking - Email Error'}
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

		<!--#include file="/inc/components/header.aspx" -->
        
    <main class="main mb-5" id="main">
        
      <div class="container"> 
        <div class="row">
          <div class="col">
            <h1>OH NO!</h1>
            <p><strong>We encountered a problem</strong> whilst trying to submit your message. Probably the best things for you to do are</p>
            <ul>
              <!--GET A TELEPHONE NUMBER FROM ADMIN (CHANGE DEALERID AS REQUIRED)-->
              <li>Give us a call instead - you can reach us on <strong><COG:COGDealerRepeater_V1 ID="DealerTel" runat="server" DealerID="8685" Template="/COGTemplates/Dealer/DealerTelephone.ascx" LoadOnPostBack="True" /></strong></li>
              <li>Alternatively, you can give this form <a href="/service-booking/step-1">another try</a> later</li>
            </ul>
            <p>Sorry for the inconvenience!</p>
          </div><!-- Col End -->
        </div><!-- Row End -->
      </div><!-- Container End -->
        
    </main>
        
    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
