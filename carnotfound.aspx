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
			'pageType': 'Car Not Found' 
		});

		window.bsk = {pageType: 'Car Not Found'}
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
          <h1>Sorry, someone just snapped up this car...</h1>
					<% If COGDynamicNumberOfResults.NumberOfResults = 0 Then %>
					<% Else %>
						<h3>But the good news is we still have <COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResults" runat="server" /> <span class="trans"></span> <span class="fuel"></span> <span class="make text-capitalize"></span> models in stock</h3>
					<% End If %>
                
        </div><!-- Col End -->
      </div><!-- Row End -->
    </div><!-- Container End -->
            
    <% 
    If Featured_Carousel.GetCount = 0 Then
        YouMightLike.Visible = False
    End If
    %>
    <asp:Panel runat="server" ID="YouMightLike">
    <div class="container">				
      <div class="row">
        <div class="col">
          <COG:COGDynamicRepeater_V1 id="Featured_Carousel" ShowSimilar="True" runat="server" RandomizeResults="true" carsperpage="12" template="/COGTemplates/Vehicles/FeaturedCars.ascx" />
        </div><!-- Col End -->
      </div><!-- Row End -->
    </div><!-- Container End -->
    </asp:Panel>
            
    <div class="container"> 
      <div class="row">
        <div class="col">
          <!--#include file="/inc/modules/search/speedy-search.aspx" -->    
        </div><!-- Col End -->
      </div><!-- Row End -->
    </div><!-- Container End -->  
            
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
