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
      'pageType': 'Testimonials' 
    });

    window.bsk = {pageType: 'Testimonials'}
  </script>

</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    
    <!--#include file="/inc/components/header.aspx" -->
    
    <div class="toast-container position-fixed  bottom-0 end-0 p-3">
      <div class="toast show" aria-live="assertive" aria-atomic="true">
        <div class="toast-header bg-danger text-white">
          <strong class="me-auto">Bluesky</strong>
        </div>
        <div class="toast-body">
          This page is for reference only. 
          <div class="mt-2 pt-2 border-top">
            Use: <a class="btn btn-sm btn-primary" href="/testimonials/">COGCMS Testemonioals</a>
          </div>
        </div>
      </div>
    </div>
        
    <div class="container">
      <div class="alert alert-danger">
        This page is deprecated. <a class="alert-link" href="/testimonials/">COGCMS Testemonioals</a> should be used instead.
      </div>
    </div>

    <main class="main mb-5" id="main">
    
      <div class="container">
        <div class="row">
          <div class="col">
            <h1>Testimonials</h1>
          </div><!-- Col End -->
        </div><!-- Row End -->
        <div class="row" id="results-controls">
          <div class="col">
            <div class="controls">
              <div class="pagination">
                <cog:COGDynamicPager_V1 id="PagerTop" runat="server" showfirstandlast="true" PageType="TestimonialsData" />
              </div>
            </div>
          </div><!-- Col End -->
        </div><!-- Row End -->
        <div class="row" id="testimonials-list">
          <cog:cogdynamicrepeater_v1 id="TestimonialsRepeater" runat="server" template="/COGTemplates/Testimonials/TestimonialsRepeater.ascx" dynamicpagerid1="PagerTop" dynamicpagerid2="PagerBottom" itemsperpage="12" emptytemplate="/COGTemplates/Testimonials/TestimonialsRepeaterEmpty.ascx" datatype="TestimonialsData" />
        </div><!-- Row End -->
        <div class="row" id="results-controls">
          <div class="col">
            <div class="controls">
              <div class="pagination">
                <cog:COGDynamicPager_V1 id="PagerBottom" runat="server" showfirstandlast="true" PageType="TestimonialsData" />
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
