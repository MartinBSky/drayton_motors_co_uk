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
      'pageType': 'News Results' 
    });

    window.bsk = {pageType: 'News Results'}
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
            Use: <a class="btn btn-sm btn-primary" href="/testimonials/">COGCMS News</a>
          </div>
        </div>
      </div>
    </div>
        
    <div class="container">
      <div class="alert alert-danger">
        This page is deprecated. <a class="alert-link" href="/testimonials/">COGCMS News</a> should be used instead.
      </div>
    </div>

    <main class="main mb-5" id="main">       
            
      <div class="container">
        <div class="row">
          <div class="col-12">
            <h1>News &amp; Events</h1>
            <p class="text-capitalize"><COG:QueryParamLiteral runat="server" QueryParamName="category" DisplayMode="ParamNameAndValue">{name}: {value}</COG:QueryParamLiteral></p> 
            <p class="text-capitalize"><COG:QueryParamLiteral runat="server" QueryParamName="month" DisplayMode="ParamNameAndValue">{name}: {value}</COG:QueryParamLiteral></p>

            Archives
            <COG:NewsArchiveSelect runat="server" AutoPostBack="true" QueryParamName="month" DefaultSelection="Select Month"></COG:NewsArchiveSelect>
            Categories
            <COG:NewsCategorySelect runat="server" AutoPostBack="true" QueryParamName="category" DefaultSelection="Select Category"></COG:NewsCategorySelect>
                  
          </div><!-- Col End -->
        </div><!-- Row End -->
        <div class="row" id="results-controls">
          <div class="col-12">
            <div class="controls">
              <div class="pagination">
                <cog:cogdynamicpager_v2 id="PagerTop" runat="server" showfirstandlast="true" PageType="NewsData" />
              </div>
            </div>
          </div><!-- Col End -->
        </div><!-- Row End -->
        <div class="row" id="news-list">
          <COG:COGDynamicRepeater_V1 ID="NewsRepeater" runat="server" Template="/COGTemplates/News/NewsRepeater.ascx" dynamicpagerid1="PagerTop" dynamicpagerid2="PagerBottom" itemsperpage="12" EmptyTemplate="/COGTemplates/News/NewsRepeaterEmpty.ascx" DataType="NewsData" />
        </div><!-- Row End -->
        <div class="row" id="results-controls">
          <div class="col-12">
            <div class="controls">
              <div class="pagination">
                <cog:cogdynamicpager_v2 id="PagerBottom" runat="server" showfirstandlast="true" PageType="NewsData" />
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

