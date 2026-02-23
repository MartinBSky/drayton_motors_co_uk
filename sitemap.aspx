<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
	<title>Sitemap | Harrogate, Keighley, Preston | Just Motor Group</title>
<meta name="description" content="Use our Sitemap for a quick and easy way to navigate our website." />
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server">
    <% Response.Write("<link rel=""canonical"" href=""" + Request.Url.GetLeftPart(UriPartial.Path).ToString().Replace("default.aspx", "") + """ />") %>
    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageType': 'Sitemap' 
    });

    window.bsk = {pageType: 'Sitemap'}
  </script>
</head>
<body>
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main sitemap-page container" id="sitemap">
      <h1>Sitemap</h1>

      <nav class="primary">
        <ul>
          <li id="home">
            <a href="/">
              Home
            </a>
            <ul>
              <li>
                <a href="/used-car-results.aspx">
                  Used Cars
                </a>
                <ul>
                  <li><a href="/advanced-search">Advanced Search</a></li>
                  <li><a href="used-car-results.aspx">Used Car Results</a></li>
                  <li><a href="/used-car-results-ivendi.aspx">Used Car Results (Ivendi)</a></li>
                  <li><a href="/used-car-results-codeweavers.aspx">Used Car Results (Codeweavers)</a></li>
                </ul>
              </li>
              <li>
                <a href="/valuation">
                  Valuation
                </a>
                <ul>
                  <li><a href="/valuation/basic-valuation">Single-Step Valuuation (basic)</a></li>
                  <li><a href="/valuation/single-step-valuation">Single-Step Valuation (with VRM lookup)</a></li>
                  <li><a href="/valuation/multi-step-valuation">Multi-Step Valuation</a></li>
                  <li><a href="/valuation/multi-step-valuation-advancecd">Multi-Step Valuation (Advanced)</a></li>
                  <li><a href="/valuation/cap-valuation">CAP Valuation</a></li>
                  <li><a href="/valuation/cap-valuation-commercial">CAP Valuation (Commercial)</a></li>
                </ul>
              </li>
              <li>
                <a href="//service-booking/service-booking/step-1/">
                  Service Booking
                </a>
                <ul>
                  <li><a href="/service-booking/service-booking/step-1">Service Booking</a></li>
                  <li><a href="/service-booking/multi-step-service-booking">Multi-Step Service Booking (old)</a></li>
                </ul>
              </li>
              <li>
                <a href="//service-booking/service-booking/step-1/">
                  Service Booking
                </a>
                <ul>
                  <li><a href="/service-booking/service-booking/step-1">Service Booking</a></li>
                  <li><a href="/service-booking/multi-step-service-booking">Multi-Step Service Booking (old)</a></li>
                </ul>
              </li>
            </ul>
          </li>
        </ul>
      </nav>
    </main>
    <!--#include file="/inc/components/footer.aspx" -->
  
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
