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
  </script>
</head>
<body class="page page_news-results">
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
        
    <main class="main page__main" id="main">       
            
      <div class="container">
        <div class="row">
          <div class="col-12">
            <h1><%=_cogCmsNewsSection.Title%></h1>
            <%=_cogCmsNewsSection.Body %>    
          </div><!-- Col End -->
        </div><!-- Row End -->

        <!-- start: news categories -->
        <div class="row">
          <div class="col-12">
            <div class="form-field">
              <% Dim filterRequest = Request.QueryString("filter") %>
              <label for="news-category">Browse by category:</label>
              <select id="news-category" class="input input--full-width js-dd-reload-on-change">
                <option value="/news/">All news</option>
                <option value="/news/?filter=option 1" <% If filterRequest = "option 1" Then %>  selected="selected" <%End If %>>Filter option 1</option>
                <option value="/news/?filter=option 2" <% If filterRequest = "option 2" Then %>  selected="selected" <%End If %>>Filter option 2</option>
              </select>
            </div>
          </div>
        </div>
        <!-- end: news categories -->

        <div class="row">
          <div class="col-12">
            <h3>
              We have <strong><%=newsCount%></strong> news articles available 
              <% If Request.QueryString("filter") <> "" Then %>
              that match your search category
              <% End If %>
            </h3>
          </div>
        </div>

        <% If _cogCmsNewsSection.NewsItems.Any() Then %>
        <div class="row">

          <% For each newsArticle In _cogCmsNewsSection.NewsItems %>
          <!--#include file="/COGTemplates/COGCMS/NewsItemForList.aspx" -->
          <% next %>

        </div>
        <% Else %>
        <div class="row">
          <div class="col-12">
            <p>Sorry, we do not have any news available<% If Request.QueryString("filter") <> "" Then %> that match your search category<% End If %>.</p>
          </div>
        </div>
        <% End If %>

      </div><!-- Container End -->              
        
    </main>
    
    <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>

