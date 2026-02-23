<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<%
  ' Template file used to display sub pages from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Pages.CogCmsPageModel.html '
  ' Example usage: '
%>


<head runat="server">
  <title>CMS Page</title>
</head>
  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>
    <% Dim hf As New CogHelperFunctions %>
    <%
    Dim qString As String = Request.QueryString("page_url")

    Dim _cogCmsPage As CogCmsPageModel = CmsPagesService.GetPage(qString)
    Dim encodedString As String = HttpUtility.HtmlEncode(_cogCmsPage.Grid)
    dim currentdealer = _cogCmsPage.DataPointFields.Manufacturer
    %>


    <%  If String.IsNullOrEmpty(qString) Then %>
    <script bsk-data-response="details" type="application/json">
      {}
    </script>
    <% Else %>
    <script bsk-data-response="details" type="application/json">
        {
            "title": <%= hf.ToJson (_cogCmsPage.Title) %>,
            "titleUrl" : <%= hf.ToJson (_cogCmsPage.TitleUrl) %>,
            "cta1Text": <%= hf.ToJson(_cogCmsPage.Cta1Text) %>,
            "cta1Url" : <%= hf.ToJson(_cogCmsPage.Cta1Url) %>,
            "cta2Text": <%= hf.ToJson(_cogCmsPage.Cta2Text) %>,
            "cta2Url" : <%= hf.ToJson(_cogCmsPage.Cta2Url) %>,
            "folder" : <%= hf.ToJson(_cogCmsPage.Folder) %>,
            "grid" : <%= hf.ToJson(Trim(encodedString.replace("""", "&quot;"))) %>,
            "hasDataPointFields" : <%= hf.ToJson(_cogCmsPage.HasDataPointFields) %>,
            "template" : <%= hf.ToJson (_cogCmsPage.Template) %>,
            "pageForList" : {
                    "title" : <%= hf.ToJson (_cogCmsPage.PageForList.Title) %>,
                    "url" : <%= hf.ToJson (_cogCmsPage.PageForList.Url) %>,
                    "synopsis" : <%= hf.ToJson (_cogCmsPage.PageForList.Synopsis) %>,
                    "image" : <%= hf.ToJson (_cogCmsPage.PageForList.Image) %>
            },
            "banners" : [
                <% For Each banner In _cogCmsPage.Banners %>
                    {
                        "bannerHeadline" : <%= hf.ToJson (banner.BannerHeadline) %>,
                        "bannerSubheading" : <%= hf.ToJson (banner.BannerSubheading) %>,
                        "bannerText" : <%= hf.ToJson (banner.BannerText) %>,
                        "buttonValue" : <%= hf.ToJson (banner.ButtonValue) %>,
                        "image" : <%= hf.ToJson (banner.Image) %>,
                        "imageAltText" : <%= hf.ToJson (banner.ImageAltText) %>,
                        "largeImage" : <%= hf.ToJson (banner.LargeImage) %>,
                        "openLinkInANewTab" : <%= hf.ToJson (banner.OpenLinkInANewTab) %>,
                        "smallImage" : <%= hf.ToJson (banner.SmallImage) %>,
                        "tagsAsString" : <%= hf.ToJson (banner.TagsAsString) %>,
                        "url" : <%= hf.ToJson (banner.Url) %>,
                        "video" : <%= hf.ToJson (banner.Video) %>
                    }<% If Not banner.Equals(_cogCmsPage.Banners.Last) Then %>,<% End If %>
                <% Next %>
            ],
            "autoEdgeFields" : {
              "autoEdgePageType" : <%= hf.ToJson (_cogCmsPage.AutoEdgeFields.AutoEdgePageType) %>,
              "autoEdgeCustomPageType" : <%= hf.ToJson (_cogCmsPage.AutoEdgeFields.AutoEdgeCustomPageType) %>
            },
            "dataPointFields" : {
              "manufacturer" : <%= hf.ToJson (_cogCmsPage.DataPointFields.Manufacturer) %>,
              "model" : <%= hf.ToJson (_cogCmsPage.DataPointFields.Model) %>,
              "bodyType" : <%= hf.ToJson (_cogCmsPage.DataPointFields.BodyType) %>,
              "transmission" : <%= hf.ToJson( _cogCmsPage.DataPointFields.Tranmission) %>,
              "fuelType" : <%= hf.ToJson( _cogCmsPage.DataPointFields.FuelType) %>,
              "colour" : <%= hf.ToJson( _cogCmsPage.DataPointFields.Colour) %>,
              "locationIdS" : <%= hf.ToJson( _cogCmsPage.DataPointFields.LocationIdS) %>,
              "status" : <%= hf.ToJson( _cogCmsPage.DataPointFields.Status) %>,
              "enquiryType" : <%= hf.ToJson( _cogCmsPage.DataPointFields.EnquiryType) %>
            },
            "seoInformation" : {
                "canonicalLink" : <%= hf.ToJson (_cogCmsPage.SeoInformation.CanonicalLink) %>,
                "metaDescription" : <%= hf.ToJson (_cogCmsPage.SeoInformation.MetaDescription) %>,
                "metaTitle" : <%= hf.ToJson (_cogCmsPage.SeoInformation.MetaTitle) %>
            }
        }
    </script>

    <% End If %>

  </form>
