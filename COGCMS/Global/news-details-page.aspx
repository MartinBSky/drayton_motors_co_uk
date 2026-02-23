<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<%
  ' Template file used to display news details from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.News.CogCmsNewsItem.html '
  ' Example usage: '
%>
<script runat="server">
  ReadOnly _cogCmsNewsItem As CogCmsNewsItem = CmsNewsService.GetNewsItem()
  ReadOnly _cogCmsNewsSection As CogCmsNewsSection = CmsNewsService.GetNewsSection(9)
</script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js"><!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title><%=_cogCmsNewsItem.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsNewsItem.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsNewsItem.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsNewsItem.SeoInformation.CanonicalLink + """ />") %>
        <% End If  %>
        <!-- Open Graph meta tags -->
        <meta property="og:site_name"
            content="<%=Website_Name.Text%>" />
        <meta property="og:type"
            content="article" />
        <meta property="og:locale"
            content="en_GB" />
        <meta property="og:title"
            content="<%=_cogCmsNewsItem.Title%>" />
        <meta property="og:description"
            content="<%=_cogCmsNewsItem.Synopsis%>" />
        <meta property="og:image"
            content="<%=_cogCmsNewsItem.Image%>" />
        <!-- /Open Graph meta tags -->
        <script>
      window.dataLayer = window.dataLayer || [];
      window.dataLayer.push({
        'pageType': 'News details page - <%=_cogCmsNewsItem.Title%>'
      });

      window.bsk = {pageType: 'News details page - <%=_cogCmsNewsItem.Title%>'}
    </script>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
</head>

<body v-cloak
    class="page news-details">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <!--#include file="/inc/tracking/schema/news.aspx" -->
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <section class="section page-header">
                <picture>
                    <source srcset="<%=_cogCmsNewsItem.Image%>?width=1140"
                        media="(min-width: 1200px)"
                        width="1140">
                    <source srcset="<%=_cogCmsNewsItem.Image%>?width=936"
                        media="(min-width: 992px)"
                        width="936">
                    <source srcset="<%=_cogCmsNewsItem.Image%>?width=696"
                        media="(min-width: 768px)"
                        width="696">
                    <img src="<%=_cogCmsNewsItem.Image%>?width=540"
                        alt="<%=_cogCmsNewsItem.Title%>" />
                </picture>
                <div class="page-header__content">
                    <h1><%=_cogCmsNewsItem.Title%></h1>
                    <p class="mb-0">Date Posted: <%=_cogCmsNewsItem.PublishedDate%></p>
                </div>
            </section>
            <section class="section pt-0">
                <div class="container-xl">
                    <div class="row">
                        <div class="col-12">
                            <% modifyAndRenderGrid(_cogCmsNewsItem.Grid) %>
                        </div>
                    </div>
                </div>
            </section>
            <% If _cogCmsNewsSection.NewsItems.Any() Then %>
            <section class="section bg-light"
                id="RelatedArticles">
                <div class="container-xl related-articles">
                    <h2 class="mb-5 text-center">Related Articles</h2>
                    <div class="related-articles-carousel">
                        <% dim articleNumber = 0 %>
                        <% For each newsArticle In _cogCmsNewsSection.NewsItems %>
                        <%
                  Dim articleHasSimilarTags As Boolean = False

                  For i = 0 to newsArticle.TagsAsList.Count - 1
                    If _cogCmsNewsItem.TagsAsString.Contains(newsArticle.TagsAsList(i)) Then
                      articleHasSimilarTags = True
                    End If
                  next

                  If articleHasSimilarTags = False Then
                    Continue For
                  End If
                %>
                        <% If not newsArticle.Title = _cogCmsNewsItem.Title then%>
                        <% articleNumber = articleNumber + 1 %>
                        <!--#include file="/COGTemplates/COGCMS/News/NewsItemForListRelated.aspx" -->
                        <% If articleNumber = 6 Then%>
                        <% Exit For %>
                        <% End If %>
                        <% End If %>
                        <% next %>
                    </div>
                </div>
            </section>
            <%
        If articleNumber = 0 Then
          Response.Write("<style>#RelatedArticles{display:none;}</style>")
        End If
        %>
            <% End If %>
            <% If _cogCmsNewsSection.NewsItems.Any() Then %>
            <section class="section bg-light"
                id="RelatedArticlesV3">
                <div class="container-xl related-articles">
                    <h2 class="mb-5 text-center">Related Articles</h2>
                    <div class="related-articles-carousel">
                        <% dim articleNumber = 0 %>
                        <% For each newsArticle In _cogCmsNewsSection.NewsItems %>
                        <%

              Dim articleHasSimilarTags As Boolean = False
                For i = 0 to newsArticle.TagsAsList.Count - 1
                  If _cogCmsNewsItem.TagsAsString.Contains(newsArticle.TagsAsList(i)) Then
                    articleHasSimilarTags = True
                  End If
                next

                If articleHasSimilarTags = False Then
                  Continue For
                End If
              %>
                        <% If not newsArticle.Title = _cogCmsNewsItem.Title then%>
                        <% articleNumber = articleNumber + 1 %>
                        <!--#include file="/COGTemplates/COGCMS/News/NewsItemForListRelatedV3.aspx" -->
                        <% If articleNumber = 6 Then%>
                        <% Exit For %>
                        <% End If %>
                        <% End If %>
                        <% next %>
                    </div>
                </div>
            </section>
            <%
      If articleNumber = 0 Then
        Response.Write("<style>#RelatedArticlesV3{display:none;}</style>")
      End If
      %>
            <% End If %>
            <div class="bg-image">
                <div class="container text-center position-relative">
                    <h2 class="mb-3 text-white">Get in touch</h2>
                    <h3>Let us help choose your next car</h3>
                    <a href="/contact-us/"
                        class="btn btn-primary mt-4">Enquire Now</a>
                </div>
            </div>
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
            <!--#include file="/inc/modules/spotlights/site.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>