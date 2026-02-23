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
      'pageType': 'Compare' 
    });

    window.bsk = {pageType: 'Compare'}
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <COG:COGGarageButton_V1 ID="CompareAddToGarageButton" runat="server" visible="false"/>

		<!--#include file="/inc/components/header.aspx" -->
        
    <main class="main mb-5" id="main">

      <div class="container">
        <div class="row">
          <div class="col">
    
            <h1>Compare Vehicles</h1>
            <% If COGDynamicRepeater_V1.GetCount = 0 Then %>
              <p>You currently have no vehicles in your shortlist. Why not <a href="/advanced-search">search our full stock</a>?</p>
            <% Else %>
              <p>You have <strong><COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResultsList" runat="server" ShowGarage="True" /></strong> vehicles in your shortlist. Please click on a vehicle to view further details.</p>
              
              <table border="0" cellspacing="0" cellpadding="0">
                <tr>
                  <th scope="col"><COG:COGDynamicOrderResults_V1 ID="COGDynamicOrderResults_V1" runat="server" class="COGOrderResults"  /></th>
                  <th scope="col">Vehicle</th>
                  <th scope="col">Price</th>
                  <th scope="col">Mileage</th>
                  <th scope="col">Registration Year</th>
                  <th scope="col">Fuel Type</th>
                  <th scope="col">Colour</th>
                  <th scope="col">Bodystyle</th>
                  <th scope="col">Transmission</th>
                  <th scope="col"></th>
                </tr>
                <COG:COGDynamicRepeater_V1 ID="COGDynamicRepeater_V1" runat="server" DataType="UsedCarData" CarsPerPage="5" Template="/COGTemplates/Vehicles/CompareRepeat.ascx" ShowGarage="true" />
              </table>
                    
            <% End If %>

          </div><!-- Col End -->
        </div><!-- Row End -->
      </div><!-- Container End -->    

    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>