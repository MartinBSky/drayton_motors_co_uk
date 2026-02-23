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
      'pageType': 'Cookies' 
    });
  </script>
</head>
<body class="page page_cookies">
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <!--#include file="/inc/components/header.aspx" -->
    
    <main class="main page__main" id="main">

      <div class="section">
        <div class="container">

          <div class="row">

            <div class="col-12">
              <h1>Website Cookies</h1>
              <p>A 'cookie' is a piece of information which is placed onto your computer (or other electronic device) when you access our website so that the website can remember who you are. A cookie will typically contain the name of the domain from which the cookie has come, the 'lifetime' of the cookie, and a value, usually a randomly generated unique number.</p>
              <p><strong>This web site uses cookies in a number of ways which are as follows:</strong></p>

              <h2>Aggregated Site Usage Statistics</h2>
              <p>Cookies may be placed on your computer, phone or other Internet device to provide us with aggregated data of the usage of this site and the mediums which are driving traffic to the site. The data gathered by these is aggregated and therefore your individual usage of this site cannot be attributed to you.</p>
              <h2>Essential Site Features</h2>
              <p>Cookies may be placed upon your computer, phone or other Internet device in order to provide essential site features such as allowing you to compare different cars in stock and complete enquiry forms quickly.</p>
              <h2>Complimentary Site Features</h2>
              <p>The site may also use Cookies for certain complimentary purposes such as showing you the car that you last looked at on the home page. All these functions are designed to improve your experience of using the site. If you don't want this site to place Cookies on your device you can disable these using your Internet Browser settings.</p>
            </div>

          </div>

        </div>
      </div>

      <!-- start: cookie info -->
      <div class="section border_top">
        <div class="container">
          <div class="row">

            <div class="col-12">
              <h2>Website cookie settings and information</h2>
            </div>

            <div class="col-12">
              <div class="cookie-option">
                <h3>Cookie notice text:</h3> 
                <p><%=CookieNoticeText.Text%></p>
              </div>
            </div>

            <div class="col-12 col-lg-6">
              <div class="cookie-option">
                <h3>Essential cookie text:</h3> 
                <p><%=EssentialCookieText.Text%></p>
              </div>
            </div>

            <div class="col-12 col-lg-6">
              <div class="cookie-option">
                <h3>Non-Essential cookie text:</h3> 
                <p><%=NonEssentialCookieText.Text%></p>
              </div>
            </div>

          </div>
        </div>
      </div>
      <!-- end: cookie info -->

      <% If NonEssentialCookies.Active = False Then %>
      <!-- start: non-essential cookies notification -->
      <div class="section border_top">
        <div class="container">
          <div class="row">
            <div class="col-12">
              <div class="card mb-3">
                <div class="card-header">
                  Non-essential cookies are disabled
                </div>
                <div class="card-body">
                  <h5>Disabling Non-Essential cookies has stopped this feature from working for you</h5>
                  <p>From disabled non-essential cookies we cannot show you this feature as it will store non-essential cookies on your machine.</p>

                  <% If AllowVisitorsToDisableNonEssentialCookies.Active Then %>
                    <h5>Do you want to enable non-essential cookies?</h5>
                    <p>If you'd like to view this content, please confirm you would like to enable non-essential cookies by clicking the checkbox below.</p>
                    <div class="custom-control custom-switch">
                      <input class="custom-control-input non-essential-cookies-checkbox" id="non-essential-cookies-inline" type="checkbox" <% If NonEssentialCookies.Active Then %>checked <% End If %>/>
                      <label class="custom-control-label" for="non-essential-cookies-inline">Enable non-essential cookies</label>
                    </div>
                  <% End If %>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- end: non-essential cookies notification -->
      <% End If %>

    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->
    
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->

</body>
</html>
