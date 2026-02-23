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

		window.bsk = {pageType: 'Contact Us'}
	</script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

		<!--#include file="/inc/components/header.aspx" -->
        
    <main class="main mb-5" id="main">
		
			<div class="container">
		
				<h1>Contact Us</h1>
		
				<div class="row">
					<div class="col-12 col-lg-7">
						<section class="section">
							<!--#include file="/inc/forms/contact.aspx" -->
						</section>
					</div>
					<div class="col-12 col-lg-5">
						<section class="section contact-us__dealers">
							<COG:COGDealerRepeater_V2 ID="DealerLocation" runat="server" Template="/COGTemplates/Dealer/DealerLocationRepeater.ascx" LoadOnPostBack="True" DealersToInclude="710710" />
						</section>
					</div>
				</div>
			</div>
		</main>
		
		<!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
  <COG:GoogleMapsAPIKey runat="server" ID="GoogleMapsAPIKey" />

</body>
</html>
