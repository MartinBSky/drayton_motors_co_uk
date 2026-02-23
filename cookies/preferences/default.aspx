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
      'pageType': 'Cookies - Preferences' 
    });

    window.bsk = {pageType: 'Cookies - Preferences'}
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main mb-5" id="main">

      <div class="section">
        <div class="container">

          <div class="row">

            <div class="col-12">
              <h1>Update your cookie preferences</h1>
              <p>A 'cookie' is a piece of information which is placed onto your computer (or other electronic device) when you access our website so that the website can remember who you are. A cookie will typically contain the name of the domain from which the cookie has come, the 'lifetime' of the cookie, and a value, usually a randomly generated unique number.</p>
            </div>

          </div>

        </div>
      </div>

      <!-- start: cookie preferences options -->
      <div class="section bg_grey">
        <div class="container">
          <div class="row">

            <div class="col-12">

              <% If AllowVisitorsToDisableNonEssentialCookies.Active Then %>
                <!--#include file="/inc/modules/cookies/cookie-preferences_essential.aspx" -->
              <% Else %>
                <!--#include file="/inc/modules/cookies/cookie-preferences.aspx" -->
              <% End If %>

            </div>

            <div class="col-12">
              <p><strong>Cookie preferences are set to expire after <%=CookiePreferencesExpiryDays.Text%> days.</strong></p>
            </div>

          </div>
        </div>
      </div>
      <!-- end: cookie preferences options -->

    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->
    
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->

</body>
</html>
