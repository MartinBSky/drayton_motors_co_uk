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
      'pageType': 'Error' 
    });
  </>
</head>
<body class="page page_error">
  <code>
  </code>
  <form id="form1" runat="server">
  <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->

    <main class="main page__main error-page" id="main">
      <section class="section">
        <div class="container">
          <div class="row align-items-center justify-content-center">
            <div class="col-12 col-md-4 col-lg-3 text-md-center">              
              <h1 class="error-page__title"><%= Response.StatusCode %></h1>
            </div>
            <div class="col-12 col-md-8 col-lg-7 col-xl-6">
              <div class="error-page__body">
                <h3 class="error-page__subtitle">Oops, something went wrong.</h3>
                <div class="error-page__advice">
                  <p>You should try one of the following options:</p>
                  <ul class="error-page__list">
                    <li>Refresh the page</li>
                    <li>Return to the <a href="/">home page</a></li>
                    <li>Use our <a href="/sitemap.aspx">site map</a></li>
                    <li>If you still encounter problems then please <a href="/contact-us">contact us</a></li>       
                  </ul>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>
    </main>

    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
