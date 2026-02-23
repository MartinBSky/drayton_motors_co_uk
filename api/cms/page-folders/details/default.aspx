<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<form id="form1"
    runat="server">
    <asp:ScriptManager ID="ScriptManager1"
        runat="server"></asp:ScriptManager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <% Dim qString As String = Request.QueryString("page_folder") %>
    <%  If String.IsNullOrEmpty(qString) Then %>
    <script bsk-data-response="details"
        type="application/json">
      {}
    </script>
    <% Else %>
    <% Dim _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder(qString) %>
    <script bsk-data-response="details"
        type="application/json">
        {
            "title": <%= safeJSON( _cogCmsPageFolder.Title) %>,
            "grid": <%= safeJSON( prepareGrid( _cogCmsPageFolder.Grid ) ) %>,
            "image": <%= safeJSON( _cogCmsPageFolder.Image) %>,
            "listImage": <%= safeJSON( _cogCmsPageFolder.ListImage) %>,
            "template": <%= safeJSON( _cogCmsPageFolder.Template) %>,
            "seoInformation": {
                "canonicalLink": <%= safeJSON( _cogCmsPageFolder.SeoInformation.CanonicalLink) %>,
                "metaDescription": <%= safeJSON( _cogCmsPageFolder.SeoInformation.MetaDescription) %>,
                "metaTitle": <%= safeJSON( _cogCmsPageFolder.SeoInformation.MetaTitle) %>
            },
            "banners": [
            <% For Each banner As CogCmsBanner In _cogCmsPageFolder.Banners %>
                {
                    "bannerHeadline": <%= safeJSON( banner.BannerHeadline) %>,
                    "bannerSubheading": <%= safeJSON( banner.BannerSubheading) %>,
                    "bannerText": <%= safeJSON( banner.BannerText) %>,
                    "buttonValue": <%= safeJSON( banner.ButtonValue) %>,
                    "image": <%= safeJSON( banner.Image) %>,
                    "imageAltText": <%= safeJSON( banner.ImageAltText) %>,
                    "largeImage": <%= safeJSON( banner.LargeImage) %>,
                    "openLinkInANewTab": <%= safeJSON( banner.OpenLinkInANewTab) %>,
                    "smallImage": <%= safeJSON( banner.SmallImage) %>,
                    "tagsAsString": <%= safeJSON( banner.TagsAsString) %>,
                    "url": <%= safeJSON( banner.Url) %>,
                    "video": <%= safeJSON( banner.Video) %>
                }<% If Not banner.Equals(_cogCmsPageFolder.Banners.Last) Then %>,<% End If %>
            <% Next %>
            ],
            "subPages": [
            <% For Each subPage As CogCmsPageModelForList In _cogCmsPageFolder.SubPages %>
                {
                    "title": <%= safeJSON( subPage.Title) %>,
                    "url": <%= safeJSON( subPage.Url) %>,
                    "synopsis": <%= safeJSON( subPage.Synopsis) %>,
                    "image": <%= safeJSON( subPage.Image) %>
                }<% If Not subPage.Equals(_cogCmsPageFolder.SubPages.Last) Then %>,<% End If %>
            <% Next %>
            ]
        }
     </script>
    <% End If %>
</form>