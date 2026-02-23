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
			'pageType': 'Contact Us' 
		});
	</script>
</head>
<body class="page page_contact-us">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

		<!--#include file="/inc/components/header.aspx" -->
        
    <main class="main page__main" id="main">
        
			<div class="container">
				<div class="row">
					<div class="col-12 col-md-6">
						<COG:COGDealerRepeater_V2 ID="DealerLocation" runat="server" Template="/COGTemplates/Dealer/DealerLocation.ascx" LoadOnPostBack="True" DealersToInclude="710710" />
					</div>
					<div class="col-12 col-md-6">
						<COG:COGDealerRepeater_V2 ID="DealerMap" runat="server" Template="/COGTemplates/Dealer/DealerMap.ascx" LoadOnPostBack="True" DealersToInclude="710710" />
					</div>
				</div>
				<div class="row">
					<div class="col-12 col-md-9 col-md-push-3">          
						<!--#include file="/inc/forms/contact.aspx" -->	            
					</div><!-- Col End -->
					<div class="col-12 col-md-3 col-md-pull-9">            
						<!--#include file="/inc/modules/search/speedy-search.aspx" -->	           
					</div>
				</div><!-- Row End -->
			</div><!-- Container End -->                    
				
		</main>
		
		<!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
  <COG:GoogleMapsAPIKey runat="server" ID="GoogleMapsAPIKey" />

</body>
</html>
