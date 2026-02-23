<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsNewsSection As CogCmsNewsSection = CmsNewsService.GetNewsSection(9)
</script>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title><%=_cogCmsNewsSection.SeoInformation.MetaTitle %></title>
  <%= "<meta name=""description"" content=""" + _cogCmsNewsSection.SeoInformation.MetaDescription + """ />" %>
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server">
    <% If String.IsNullOrEmpty(_cogCmsNewsSection.SeoInformation.CanonicalLink) Then %>
      <COG:SEOCanonical runat="server" />
    <% Else %>
      <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewsSection.SeoInformation.CanonicalLink + """ />") %>
    <% End If %>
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

    <%
      ' Get offer count '
      Dim newsCount As Integer
      For each newsArticle In _cogCmsNewsSection.NewsItems
        newsCount += 1
      Next 
    %>

    <!--#include file="/inc/components/header.aspx" -->
        
    <main class="main mb-5" id="main">       
            
      <div class="container">
        <div class="row">
          <div class="col-12">
            <h1><%=_cogCmsNewsSection.Title%></h1>
            <%=_cogCmsNewsSection.Body %>    
          </div>
        </div>

        
        <div class="row">
          
          <div class="col-12 md-5">
            <p>
              We have <strong><%=newsCount%></strong> news articles available 
              <% If Request.QueryString("filter") <> "" Then %>
              that match your search category
              <% End If %>
            </p>
          </div>

          <div class="col-12 col-md-4 col-lg-3 mb-3">
            <div class="card">
              <div class="card-header">
                <h2>Filter News</h2>
              </div>
              <div class="card-body">
                <% Dim filterRequest = Request.QueryString("filter") %>
                <label class="form-label" for="news-category">Browse by category:</label>
                <select id="news-category" class="form-select js-dd-reload-on-change">
                  <option value="/news/">All news</option>
                  <option value="/news/?filter=option 1" <% If filterRequest = "option 1" Then %>  selected="selected" <%End If %>>Filter option 1</option>
                  <option value="/news/?filter=option 2" <% If filterRequest = "option 2" Then %>  selected="selected" <%End If %>>Filter option 2</option>
                </select>
              </div>
            </div>
          </div>

          <div class="col-12 col-md-8 col-lg-9">
            <% If _cogCmsNewsSection.NewsItems.Any() Then %>

              <% For each newsArticle In _cogCmsNewsSection.NewsItems %>
                <!--#include file="/COGTemplates/COGCMS/NewsItemForList.aspx" -->
              <% next %>

              <div class="CogCmsPagination">
                <%=_cogCmsNewsSection.PagerHtml.Replace("«","First").Replace("‹","Previous").Replace("›","Next").Replace("»", "Last") %>
              </div>

            <% Else %>
              <p>Sorry, we do not have any news available<% If Request.QueryString("filter") <> "" Then %> that match your search category<% End If %>.</p>
            <% End If %>
          </div>

        </div>
      </div><!-- Container End -->              
    </main>
    <!--#include file="/inc/components/footer.aspx" -->
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>

