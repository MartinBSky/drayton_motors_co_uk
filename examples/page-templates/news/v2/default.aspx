<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<script runat="server">
  ReadOnly _cogCmsNewsSection As CogCmsNewsSection = CmsNewsService.GetNewsSection(9)
  ReadOnly _cogCmsFeaturedArticle As List(Of CogCmsNewsItemForList) = CmsNewsService.GetNewsItemsByTag("Featured")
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
<body v-cloak class="page news">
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
        
    <main class="main" id="main">       
            <div class="bg-light">
              <div class="container pt-5">
                <div class="row">
                  <div class="col-12">
                    <h1><%=_cogCmsNewsSection.Title%></h1>
                    <%=_cogCmsNewsSection.Body %>    
                    <p class="mt-3">Showing <strong><%=newsCount%></strong> news articles</p>  
                  </div>
                </div>
        
                
                <div class="row mt-5">
                  <div class="col-12 col-lg-3 mb-3">
                    <div class="card">
                        
                      <div class="card-body">
                        <h3 class="fs-5">
                          <i class="fal fa-filter"></i>
                          Filter posts by category
                        </h3>
                        <% Dim filterRequest = Request.QueryString("filter") %>
                        <label class="form-label mt-4 fw-bold" for="news-category">Category</label>
                        <select id="news-category" class="form-select js-dd-reload-on-change">
                          <option value="/news/v2/">All news</option>
                          <option value="/news/v2/?filter=Events" <% If filterRequest = "Events" Then %>  selected="selected" <%End If %>>Events</option>
                          <option value="/news/v2/?filter=Promotions" <% If filterRequest = "Promotions" Then %>  selected="selected" <%End If %>>Promotions</option>
                        </select>
                      </div>
                    </div>
                  </div>
        
                  <div class="col-12 col-lg-9">
        
                    <div class="row">
                      <% If _cogCmsFeaturedArticle.Any() Then %>
                      <div class="col-12">
                        <div class="news-featured-slider">
          
                          <% Dim filterQuery = Request.QueryString("filter") %>
              
                          <% If filterQuery = "" Then %>
                            <% For each newsArticle In _cogCmsFeaturedArticle %>
                              <!--#include file="/COGTemplates/COGCMS/News/NewsItemForListFeatured.aspx" -->
                            <% next %>
                          <% Else %>
                            <% For each newsArticle In _cogCmsFeaturedArticle%>
                              <% If newsArticle.TagsAsString.Contains(filterQuery) Then %>
                                <!--#include file="/COGTemplates/COGCMS/News/NewsItemForListFeatured.aspx" -->
                              <% End If %>
                            <% next %>
                          <% End If %>
        
                        </div>
                      </div>
                        
                      <% End If %>
        
                    <% If _cogCmsNewsSection.NewsItems.Any() Then %>
                      <% If Not _cogCmsFeaturedArticle.Any() Then %>
                      <% For each newsArticle In _cogCmsNewsSection.NewsItems.Take(1) %>
                      <!--#include file="/COGTemplates/COGCMS/News/NewsItemForListFeatured.aspx" -->
                    <% next %>
                      <% For each newsArticle In _cogCmsNewsSection.NewsItems.Skip(1) %>
                        <!--#include file="/COGTemplates/COGCMS/News/NewsItemForListV2.aspx" -->
                      <% next %>
                    <% Else %>
                      <% For each newsArticle In _cogCmsNewsSection.NewsItems %>
                        <!--#include file="/COGTemplates/COGCMS/News/NewsItemForListV2.aspx" -->
                      <% next %>
                    <% End If %>
                    </div>
                     
        
                      <div class="CogCmsPagination">
                        <%=_cogCmsNewsSection.PagerHtml.Replace("«","First").Replace("‹","Previous").Replace("›","Next").Replace("»", "Last") %>
                      </div>
        
                    <% Else %>
                      <p>Sorry, we do not have any news available<% If Request.QueryString("filter") <> "" Then %> that match your search category<% End If %>.</p>
                    <% End If %>
                  </div>
        
                </div>
              </div>
            </div>
     <!-- Container End -->       
     <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->       
    </main>
    <!--#include file="/inc/components/footer.aspx" -->
  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>

