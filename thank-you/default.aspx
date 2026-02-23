<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title>Thank You For Your Enquiry | <%=Website_Name.Text%></title>
  <meta name="description" content="A member of our team will be in touch as soon as possible.">
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server"> 
    <COG:SEOCanonical runat="server" />
    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageType': 'Thank You' 
    });

    window.bsk = {pageType: 'Thank You'}
  </script>
</head>
<body class="page thankyou">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/tracking/datalayer/datalayer-thankyou.aspx" -->
    <!--#include file="/inc/components/header.aspx" -->
        
    <main class="main" id="main">        
        
      <div class="container thankyou-content"> 
          <div class="text-center">
            <h1 class="mb-4">Thankyou for your enquiry, Name</h1>
            <p class="mb-4">One of our team will be in touch soon in response to your enquiry.</p>
            <a href="/" class="btn btn-primary">Return to homepage</a>
          </div>
      </div>

      <!--#include file="/inc/modules/spotlights/site.aspx" -->
        
    </main>
        
    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
