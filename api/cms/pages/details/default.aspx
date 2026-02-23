<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>Page Details</title>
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
    Dim _cogCmsPage As CogCmsPageModel = CmsPagesService.GetPage(qString)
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
          "title": <%= safeJSON( _cogCmsPage.Title) %>,
          "titleUrl": <%= safeJSON( _cogCmsPage.TitleUrl) %>,
          "template": <%= safeJSON( _cogCmsPage.Template) %>,
          "folder": <%= safeJSON( _cogCmsPage.Folder) %>,
          "grid": <%= safeJSON( prepareGrid( _cogCmsPage.Grid ) ) %>,
          "hasDataPointFields": <%= safeJSON( _cogCmsPage.HasDataPointFields) %>,
          "cta1": {
              "text": <%= safeJSON( _cogCmsPage.Cta1Text) %>,
              "url": <%= safeJSON( _cogCmsPage.Cta1Url) %>
          },
          "cta2": {
              "text": <%= safeJSON( _cogCmsPage.Cta2Text) %>,
              "url": <%= safeJSON( _cogCmsPage.Cta2Url) %>
          },
          "banners": [
          <% For Each banner As CogCmsBanner In _cogCmsPage.Banners %>
              {
                  "bannerHeadline": <%= safeJSON( banner.BannerHeadline) %>,
                  "bannerSubheading": <%= safeJSON( banner.BannerSubheading) %>,
                  "bannerText": <%= safeJSON( banner.BannerText) %>,
                  "buttonValue": <%= safeJSON( banner.ButtonValue) %>,
                  "image": <%= safeJSON( banner.Image) %>,
                  "imageAltText": <%= safeJSON( banner.ImageAltText) %>,
                  "largeImage": <%= safeJSON( banner.LargeImage) %>,
                  "smallImage": <%= safeJSON( banner.SmallImage) %>,
                  "openLinkInANewTab": <%= safeJSON( banner.OpenLinkInANewTab) %>,
                  "tagsAsString": <%= safeJSON( banner.TagsAsString) %>,
                  "url": <%= safeJSON( banner.Url) %>,
                  "video": <%= safeJSON( banner.Video) %>
              }<% If Not banner.Equals(_cogCmsPage.Banners.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "pageForList": {
              "title": <%= safeJSON( _cogCmsPage.PageForList.Title) %>,
              "url": <%= safeJSON( _cogCmsPage.PageForList.Url) %>,
              "synopsis": <%= safeJSON( _cogCmsPage.PageForList.Synopsis) %>,
              "image": <%= safeJSON( _cogCmsPage.PageForList.Image) %>
          },
          "seoInformation": {
              "canonicalLink": <%= safeJSON( _cogCmsPage.SeoInformation.CanonicalLink) %>,
              "metaDescription": <%= safeJSON( _cogCmsPage.SeoInformation.MetaDescription) %>,
              "metaTitle": <%= safeJSON( _cogCmsPage.SeoInformation.MetaTitle) %>
          }
      }
   </script>
    <% End If %>
</form>