<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
	ReadOnly _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder("Car Not Found")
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
	<meta name="author" content="Bluesky Interactive" />
	<meta name="robots" content="index,follow,noodp,noydir" />
	<meta charset="utf-8" />
	<asp:PlaceHolder runat="server">
	  <% If String.IsNullOrEmpty(_cogCmsPageFolder.SeoInformation.CanonicalLink) Then %>
	  <COG:SEOCanonical runat="server" />
	  <% Else %>
		<% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsPageFolder.SeoInformation.CanonicalLink + """ />") %>
	  <% End If  %>
	  <!--#include file="/inc/head/head.aspx" -->
	</asp:PlaceHolder>

	<script>
		window.dataLayer.push({
			'pageType': 'Car Not Found' 
		});

		window.bsk = {pageType: 'Car Not Found'}
	</script>
</head>
<body v-cloak class="page car-not-found">
  <form id="form1" runat="server">
  <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

	<!--#include file="/inc/components/header.aspx" -->
        
	<main class="main pt-lg-5 mt-5" id="main">         
            
		<div class="container  page-title text-center"> 
			<h1 class="mb-3"><%=_cogCmsPageFolder.Title %></h1>
			<% If COGDynamicNumberOfResults.NumberOfResults = 0 Then %>
				<div>
					<h3 class="fs-4 mb-4">Currently we have no other models in stock.</h3>
					<a href="/used-cars/" class="btn btn-primary mt-2">Return to search</a>
				</div>
			<% Else %>
				<h3 class="fs-4">But the good news is we still have <COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResults" runat="server" /> <span class="trans"></span> <span class="fuel"></span> <span class="make text-capitalize"></span> models in stock</h3>
			<% End If %>
		</div>
				
		<% 
		If Featured_Carousel.GetCount = 0 Then
			YouMightLike.Visible = False
		End If
		%>
		<asp:Panel runat="server" ID="YouMightLike">
			<div class="container-lg slider-wrapper py-5">				
				<div class="carousel">
					<COG:COGDynamicRepeater_V1 id="Featured_Carousel" ShowSimilar="True" runat="server" RandomizeResults="true" carsperpage="12" template="/COGTemplates/Vehicles/FeaturedCars.ascx" />
				</div>
			</div>
			<div class="bg-image bg-continue-search mt-5">
				<div class="container text-center position-relative"> 
					<h2 class="mb-4 text-white">Continue your search</h2>
					<a href="/used-cars/" class="btn btn-primary btn-lg d-lg-none mt-3">View our stock</a>
					<a href="/used-cars/" class="btn btn-primary  d-none d-lg-inline-block mt-3">View our stock</a>
				</div>
			</div>
		</asp:Panel>
	<!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
  </main>
        
  <!--#include file="/inc/components/footer.aspx" -->
	
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
  <script>
	// Read a page's GET URL variables and return them as an associative array.
	function getUrlVars()
	{
		var vars = [], hash;
		var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
		for(var i = 0; i < hashes.length; i++)
		{
			hash = hashes[i].split('=');
		   vars.push(hash[0]);
			vars[hash[0]] = hash[1];
		}
		return vars;
	}

	var make = getUrlVars()["COGManufacturer"].toLowerCase();
	var fuel = getUrlVars()["COGFuelType"].toLowerCase();
	var trans = getUrlVars()["COGTransmission"].toLowerCase();
	  
	$(document).ready(function () {
		//if ( document.location.href.indexOf('[LIKE]') > -1 ) {
		   //location.href=location.href.replace("[LIKE]", "");
		//}
		
		$('.make').append(decodeURI(make));
		$('.fuel').append(decodeURI(fuel));
		$('.trans').append(decodeURI(trans));
	});
	
</script>
</body>
</html>
