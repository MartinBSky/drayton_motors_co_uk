<%@ Page Language="vb" AutoEventWireup="false" CodeFile="thankyou.aspx.vb" Inherits="thankyou" %>
<script runat="server">
  ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Valuation Thankyou")
</script>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsPageFolder.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsPageFolder.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server">
    <COG:SEOCanonical runat="server" />
    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageType': 'Multi-step Valuation - Thank You'
    });

    window.bsk = {pageType: 'Multi-step Valuation - Thank You'}
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/tracking/datalayer/datalayer-valuation-multistep.aspx" -->
		<!--#include file="/inc/components/header.aspx" -->
        
    <main class="main mb-5" id="main">
            
      <div class="container"> 
        <div class="row">
          <div class="col">

            <h1>Thank you</h1>      
            <div class="booking-summary">
              <h2>
                <strong>Your car:</strong>  <asp:Literal ID="CarDetails" runat="server" />
                <asp:Literal ID="CarDetails1" runat="server" />
              </h2>
            </div>
            
            <h3>What to Expect Next:</h3>
            
            <p>A member of our team will be in touch shortly to provide you with a valuation of your vehicle<br />
            If you are busy when we call you, don't worry! You can simply arrange a time that is suitable for you to be contacted.</p>
          
          </div><!-- Col End -->
        </div><!-- Row End -->
			</div><!-- Container End --> 
            
    </main>
        
    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>   
            	               
	
