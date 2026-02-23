<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>News Details</title>
</head>
<form id="form1"
    runat="server">
    <asp:scriptmanager id="ScriptManager1"
        runat="server"></asp:scriptmanager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <%
    Dim qString As String = Request.QueryString("page_url")
    Dim _cogCmsNewsItem As CogCmsNewsItem = CmsNewsService.GetNewsItem(qString)
    %>
    <%  If String.IsNullOrEmpty(qString) Then %>
    <script bsk-data-response="details"
        type="application/json">
        {}
    </script>
    <% Else %>
    <script bsk-data-response="details"
        type="application/json">
        {
            "title": <%= safeJSON( _cogCmsNewsItem.Title) %>,
            "articleLength": <%= safeJSON( _cogCmsNewsItem.ArticleLength) %>,
            "author": <%= safeJSON( _cogCmsNewsItem.Author) %>,
            "featured": <%= safeJSON( _cogCmsNewsItem.Featured) %>,
            "grid": <%= safeJSON( prepareGrid( _cogCmsNewsItem.Grid ) ) %>,
            "image": <%= safeJSON( _cogCmsNewsItem.Image) %>,
            "lastUpdatedDate": <%= safeJSON( _cogCmsNewsItem.LastUpdatedDate) %>,
            "nextItemUrl": <%= safeJSON( _cogCmsNewsItem.NextItemUrl) %>,
            "previousItemUrl": <%= safeJSON( _cogCmsNewsItem.PreviousItemUrl) %>,
            "publishedDate": <%= safeJSON( _cogCmsNewsItem.PublishedDate) %>,
            "synopsis": <%= safeJSON( _cogCmsNewsItem.Synopsis) %>,
            "tagsAsString": <%= safeJSON( _cogCmsNewsItem.TagsAsString) %>,
            "trending": <%= safeJSON( _cogCmsNewsItem.Trending) %>,
            "url": <%= safeJSON( _cogCmsNewsItem.Url) %>,
            "tagsAsList": [
            <% For Each tag As String In _cogCmsNewsItem.TagsAsList %>
                <%= safeJSON( tag) %><% If Not tag.Equals(_cogCmsNewsItem.TagsAsList.Last) Then %>,<% End If %>
            <% Next %>
            ],
            "newsItemForList": {
                "title": <%= safeJSON( _cogCmsNewsItem.NewsItemForList.Title) %>,
                "articleLength": <%= safeJSON( _cogCmsNewsItem.NewsItemForList.ArticleLength) %>,
                "author": <%= safeJSON( _cogCmsNewsItem.NewsItemForList.Author) %>,
                "featured": <%= safeJSON( _cogCmsNewsItem.NewsItemForList.Featured) %>,
                "lastUpdatedDate": <%= safeJSON( _cogCmsNewsItem.NewsItemForList.LastUpdatedDate) %>,
                "listImage": <%= safeJSON( _cogCmsNewsItem.NewsItemForList.ListImage) %>,
                "publishedDate": <%= safeJSON( _cogCmsNewsItem.NewsItemForList.PublishedDate) %>,
                "synopsis": <%= safeJSON( _cogCmsNewsItem.NewsItemForList.Synopsis) %>,
                "tagsAsString": <%= safeJSON( _cogCmsNewsItem.NewsItemForList.TagsAsString) %>,
                "trending": <%= safeJSON( _cogCmsNewsItem.NewsItemForList.Trending) %>,
                "url": <%= safeJSON( _cogCmsNewsItem.NewsItemForList.Url) %>,
                "tagsAsList": [
                <% For Each tag As String In _cogCmsNewsItem.NewsItemForList.TagsAsList %>
                    <%= safeJSON( tag) %><% If Not tag.Equals(_cogCmsNewsItem.NewsItemForList.TagsAsList.Last) Then %>,<% End If %>
                <% Next %>
                ]
            },
            "seoInformation": {
                "canonicalLink": <%= safeJSON( _cogCmsNewsItem.SeoInformation.CanonicalLink) %>,
                "metaDescription": <%= safeJSON( _cogCmsNewsItem.SeoInformation.MetaDescription) %>,
                "metaTitle": <%= safeJSON( _cogCmsNewsItem.SeoInformation.MetaTitle) %>
            }
        }
     </script>
    <% End If %>
</form>