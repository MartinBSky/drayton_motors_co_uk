<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
    ReadOnly _cogCmsNewsSection As CogCmsNewsSection = CmsNewsService.GetNewsSection(999)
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
    <title>News Summary</title>
</head>
<form id="form1"
    runat="server">
    <asp:ScriptManager ID="ScriptManager1"
        runat="server"></asp:ScriptManager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <script bsk-data-response="details"
        type="application/json">
        {
            "title": <%= safeJSON( _cogCmsNewsSection.Title) %>,
            "body": <%= safeJSON( prepareGrid( _cogCmsNewsSection.Body ) ) %>,
            "pagerHtml": <%= safeJSON( prepareGrid ( _cogCmsNewsSection.PagerHtml, False ) ) %>,
            "seoInformation": {
                "canonicalLink": <%= safeJSON( _cogCmsNewsSection.SeoInformation.CanonicalLink) %>,
                "metaDescription": <%= safeJSON( _cogCmsNewsSection.SeoInformation.MetaDescription) %>,
                "metaTitle": <%= safeJSON( _cogCmsNewsSection.SeoInformation.MetaTitle) %>
            },
            "newsItems": [
                <% For Each newsItem As CogCmsNewsItemForList In _cogCmsNewsSection.NewsItems %>
                {
                    "title": <%= safeJSON( newsItem.Title) %>,
                    "url": <%= safeJSON( newsItem.Url) %>,
                    "synopsis": <%= safeJSON( newsItem.Synopsis) %>,
                    "listImage": <%= safeJSON( newsItem.ListImage) %>,
                    "publishedDate": <%= safeJSON( newsItem.PublishedDate) %>,
                    "lastUpdatedDate": <%= safeJSON( newsItem.LastUpdatedDate) %>,
                    "author": <%= safeJSON( newsItem.Author) %>,
                    "articleLength": <%= safeJSON( newsItem.ArticleLength) %>,
                    "featured": <%= safeJSON( newsItem.Featured) %>,
                    "trending": <%= safeJSON( newsItem.Trending) %>,
                    "tagsAsString": <%= safeJSON( newsItem.TagsAsString) %>
                }<% If Not newsItem.Equals(_cogCmsNewsSection.NewsItems.Last) Then %>,<% End If %>
                <% Next %>
            ]
        }
     </script>
</form>

</html>