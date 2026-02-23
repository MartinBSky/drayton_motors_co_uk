<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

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

		window.bsk = {
			pageType: 'Contact Us'
		}
	</script>
</head>

<body class="page">
	<form id="form1" runat="server">
		<asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

		<!--#include file="/inc/components/header.aspx" -->

		<main class="main mb-5 text-white" id="main" style="background-color: var(--bs-indigo);">

            <bsk-page-hero-img is="lg"
				opacity="1"
				img-src-mob="https://cogcms.co.uk/media/p0hlcoco/contact-us-hero-mob-compressed.jpg"
                img-src="https://cogcms.co.uk/media/o50jf2c2/contact-us-hero-compressed.jpg" hero-height="50vh" class="d-block mb-5">
            </bsk-page-hero-img>


			<div class="container py-2 py-lg-5">

				<div class="row">
					<div class="col-12 col-lg-10 offset-lg-1">
						<section class="section text-center text-lg-start px-3 px-md-5 px-lg-0">
							<h1 class="mb-3">Contact Us</h1>
							<p class="mb-4">Welcome to our Contact Us page, where we ensure your queries are met with responsive solutions. Please feel free to reach out at any time.</p>
							<!--#include file="/inc/forms/contact.aspx" -->
						</section>
					</div>
					<div class="col-12 col-lg-5">
						<section class="section contact-us__dealers">
							<COG:COGDealerRepeater_V2 ID="DealerLocation" runat="server"
								Template="/COGTemplates/Dealer/DealerLocationRepeater.ascx" LoadOnPostBack="True"
								DealersToInclude="8630" />
						</section>
					</div>
				</div>
			</div>
			<section class="bg-white text-dark py-5">
				<div class="container">
					<h2 class="fw-bold mb-4 w-100 text-center">Our locations</h2>
					<bsk-dealership-card-group>
						<COG:COGDealerRepeater_V2 ID="FindUsRepeater" runat="server"
						Template="/COGTemplates/Dealer/FindUsRepeater.ascx" />
					</bsk-dealership-card-group>
				</div>
			</section>
		</main>

		<!--#include file="/inc/components/footer.aspx" -->

	</form>
	<!--#include file="/inc/js/js-foot.aspx" -->
	<COG:GoogleMapsAPIKey runat="server" ID="GoogleMapsAPIKey" />

</body>

</html>