<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<form id="form1"
    runat="server">
    <asp:ScriptManager ID="ScriptManager1"
        runat="server"></asp:ScriptManager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <%
    Dim qString As String = Request.QueryString("banner_folder")
    If String.IsNullOrEmpty(qString) Then qString = "Home"
    Dim _cogCmsBanners As List(Of CogCmsBanner) = CmsBannersService.GetBannersByFolderName(qString)
    %>
    <script bsk-data-response="details"
        type="application/json">
        {
            "folderName" : <%= safeJSON( qString ) %>,
            "banners" : [<% For Each banner In _cogCmsBanners %>
            {
                "bannerHeadline": <%= safeJSON( banner.BannerHeadline ) %>,
                "bannerSubheading": <%= safeJSON( banner.BannerSubheading ) %>,
                "bannerText": <%= safeJSON( banner.BannerText ) %>,
                "buttonValue": <%= safeJSON( banner.ButtonValue ) %>,
                "image": <%= safeJSON( banner.Image ) %>,
                "imageAltText": <%= safeJSON( banner.ImageAltText ) %>,
                "largeImage": <%= safeJSON( banner.LargeImage ) %>,
                "openLinkInANewTab": <%= safeJSON( banner.OpenLinkInANewTab ) %>,
                "smallImage": <%= safeJSON( banner.SmallImage ) %>,
                "tagsAsString": <%= safeJSON( banner.TagsAsString ) %>,
                "url": <%= safeJSON( banner.Url ) %>,
                "video": <%= safeJSON( banner.Video ) %>
            }<% If Not banner.Equals(_cogCmsBanners.Last) Then %>,<% End If %>
            <% Next %>
            ]
        }

     </script>
</form>