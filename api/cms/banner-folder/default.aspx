<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <%
    Dim hf As New CogHelperFunctions
    Dim qString As String = Request.QueryString("banner_folder")
    If String.IsNullOrEmpty(qString) Then qString = "Home"
    Dim _cogCmsBanners As List(Of CogCmsBanner) = CmsBannersService.GetBannersByFolderName(qString)
    %>

    <% For Each banner In _cogCmsBanners %>
    <script bsk-data-response="list" type="application/json">
        {
            "bannerHeadline" : <%= hf.ToJson ( banner.BannerHeadline ) %>,
            "bannerSubheading" : <%= hf.ToJson ( banner.BannerSubheading ) %>,
            "bannerText" : <%= hf.ToJson ( banner.BannerText ) %>,
            "buttonValue" : <%= hf.ToJson ( banner.ButtonValue ) %>,
            "image" : <%= hf.ToJson ( banner.Image ) %>,
            "imageAltText" : <%= hf.ToJson ( banner.ImageAltText ) %>,
            "largeImage" : <%= hf.ToJson ( banner.LargeImage ) %>,
            "openLinkInANewTab" : <%= hf.ToJson ( banner.OpenLinkInANewTab ) %>,
            "smallImage" : <%= hf.ToJson ( banner.SmallImage ) %>,
            "tagsAsString" : <%= hf.ToJson ( banner.TagsAsString ) %>,
            "url" : <%= hf.ToJson ( banner.Url ) %>
        }
    </script>
    <% Next %>
</form>