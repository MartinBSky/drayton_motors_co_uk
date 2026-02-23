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
			'pageType': 'Find Us' 
		});
	</script>
</head>
<body class="page page_dealership-details">
  <form id="form1" runat="server">
  
  <COG:CssBundle Files="/core/css/assets/bootstrap-reboot.min.css,/core/css/assets/bootstrap-grid.min.css,/core/css/assets/plugins.css,/core/css/assets/fonts/plugins.css" runat="server" />
  
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

		<!--#include file="/inc/components/header.aspx" -->
        
    <main class="main page__main" id="main">
    
      <div class="container">
        <div class="row">
          <div class="col">          
            <ul>
              <COG:COGDealerRepeater_V2 ID="FindUsRepeater" runat="server" Template="/COGTemplates/Dealer/FindUsRepeater.ascx" />        
            </ul>            
          </div><!-- Col End -->
        </div><!-- Row End -->
      </div><!-- Container End -->         
        
    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
