<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title>Shortlist</title>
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

    <main class="main pb-5 mb-5">
      <section class="container-fluid py-5">
        <div class="container">
          <div class="row">
            <div class="col-12">
              <div class="d-flex flex-column justify-content-center">
                <h1 class="mb-3">Your Shortlist</h1>
                <p>
                  You have <bsk-shortlist-item-count></bsk-shortlist-item-count>vehicles saved in your shortlist.
                </p>
                  <a href="/used-cars/"  class="btn btn-primary" style="width: fit-content;">
                    Back to All Stock
                  </a>
              </div>
            </div>
          </div>
        </div>
      </section>
      <div class="container results-container">
        <bsk-shortlist-ajax :style="`--rm-delay-time: 500ms;`">
          <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4 no-gutters" id="used-list">
          </div>
        </bsk-shortlist-ajax>
        <bsk-shortlist-loading></bsk-shortlist-loading>
      </div>
    </main>


    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
