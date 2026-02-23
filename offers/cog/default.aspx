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
      'pageType': 'Offer Results' 
    });
  </script>
</head>
<body class="page page_offers-results">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

		<!--#include file="/inc/components/header.aspx" -->
        
        <main class="main page__main" id="main">         
            
            <div class="container">
            	<div class="row">
               		<div class="col">
                        <h1>Offers</h1>
                    </div><!-- Col End -->
                </div><!-- Row End -->
                <div class="row" id="results-controls">
                    <div class="col">
                        <div class="controls">
                            <div class="pagination">
                                <cog:cogdynamicpager_v2 id="PagerTop" runat="server" showfirstandlast="true" PageType="OfferData" />
                            </div>
                        </div>
                    </div><!-- Col End -->
                </div><!-- Row End -->
                <div class="row" id="offers-list">
                    <cog:cogdynamicrepeater_v1 id="OffersRepeater" runat="server" template="/COGTemplates/Offers/OffersRepeater.ascx" dynamicpagerid1="PagerTop" dynamicpagerid2="PagerBottom" itemsperpage="12" emptytemplate="/COGTemplates/Offers/OffersRepeaterEmpty.ascx" datatype="OfferData" />
                </div><!-- Row End -->
                <div class="row" id="results-controls">
                    <div class="col">
                        <div class="controls">
                            <div class="pagination">
                                <cog:cogdynamicpager_v2 id="PagerBottom" runat="server" showfirstandlast="true" PageType="OfferData" />
                            </div>
                        </div>
                    </div><!-- Col End -->
                </div><!-- Row End -->
            </div><!-- Container End -->

        </main>
        
        <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
