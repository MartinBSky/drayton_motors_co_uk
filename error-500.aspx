<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<%
  Response.Status = "500 Internal Server Error"
  Response.StatusCode = 500
%>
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
      'pageType': 'Error - 500' 
    });
  </script>
</head>
<body class="page page_error">
  <form id="form1" runat="server">
  <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main page__main" id="main">
    
      <div class="container"> 
        <div class="row">
          <div class="col">

            <h1>500: Server Error</h1>
            <h3>Sorry, but the page you are looking for has returned an error. Try checking the URL for errors, then hit the refresh button on your browser.</h3>
            <p>You could also try one of the following options:</p>
            <ul>
              <li>Return to the <a href="/">home page</a></li>
              <li>Use our <a href="/sitemap.aspx">site map</a></li>
              <li>If you still encounter problems then please <a href="/contact-us">contact us</a></li>       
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
