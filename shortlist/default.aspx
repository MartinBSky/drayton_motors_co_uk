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
      'pageType': 'Shortlist' 
    });

    window.bsk = {pageType: 'Shortlist'}
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->
        
    <main>
      
        <div class="container">
          <div class="row">
            <div class="col-12">
              <h1>My Shortlist</h1>
              <% If COGDynamicRepeater_V1.GetCount = 0 Then %>
                <p>You currently have no vehicles in your shortlist. Why not <a href="/advanced-search">search our full stock</a>?</p>
              <% else %>
                <p>You have <strong><COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResultsList" runat="server" ShowGarage="True" /></strong> vehicles in your shortlist. Please click on a vehicle to view further details.</p>
              <% End If %>
            </div><!-- Col End -->
          </div><!-- Row End -->
        </div><!-- Container End -->
        
        <% If COGDynamicRepeater_V1.GetCount > 0 Then %>            
        <div class="container">
          <div class="row" id="results-controls">
            <div class="col-12">
              <div class="controls">
                <div class="sort">
                  Sort by <COG:COGDynamicOrderResults_V1 ID="COGDynamicOrderResultsTop" runat="server" />
                </div>
                <div class="pagination clearfix text-right">
                  <cog:COGDynamicPager_V1 id="PagerTop" runat="server" showfirstandlast="true" ShowGarage="True" />
                </div>
              </div>
            </div><!-- Col End -->
          </div><!-- Row End -->
          <div class="row" id="used-list">
            <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1" runat="server" DataType="UsedCarData" CarsPerPage="12" DynamicPagerID1="PagerTop" DynamicPagerID2="PagerBottom" Template="/COGTemplates/Vehicles/CarRepeat.ascx" ShowGarage="True" />
          </div><!-- Row End -->
          <div class="row" id="results-controls">
            <div class="col-12">
              <div class="controls">
                <div class="sort">
                  Sort by <COG:COGDynamicOrderResults_V1 ID="COGDynamicOrderResultsBottom" runat="server" />
                </div>
                <div class="pagination clearfix text-right">
                  <cog:COGDynamicPager_V1 id="PagerBottom" runat="server" showfirstandlast="true" ShowGarage="True" />
                </div>
              </div>
            </div><!-- Col End -->
          </div><!-- Row End -->
        </div><!-- Container End -->
        <% End If %>

    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
