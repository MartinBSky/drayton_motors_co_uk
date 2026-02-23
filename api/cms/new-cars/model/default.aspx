<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<%
  ' Template file used to display sub pages from COG CMS '
  ' API Documentation: https://cogcms.co.uk/apihelp/api/CogCms.ClientModels.Pages.CogCmsPageModel.html '
  ' Example usage: '
%>

<head runat="server">
  <title>New Car Section</title>
</head>

  <form id="form1" runat="server">
    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>
    <% Dim hf As New CogHelperFunctions %>
    <%
    Dim qString As String = Request.QueryString("model_url")
    If String.IsNullOrEmpty(qString) Then qString = ""
    Dim _cogCmsNewCarModel As CogCmsNewCarModel = CmsNewCarService.GetNewCarModel(qString)
    %>

    <script bsk-data-response="details" type="application/json">
        {
         "body" : <%= hf.ToJson ( HttpUtility.HtmlEncode(_cogCmsNewCarModel.Body ) ) %>,
         "brochureUrl" : <%= hf.ToJson (_cogCmsNewCarModel.BrochureUrl ) %>,
         "capImageOverride" : <%= hf.ToJson (_cogCmsNewCarModel.CapImageOverride ) %>,
         "dataAcceleration0to60" : <%= hf.ToJson (_cogCmsNewCarModel.DataAcceleration0to60 ) %>,
         "dataBatteryCapacity" : <%= hf.ToJson (_cogCmsNewCarModel.DataBatteryCapacity ) %>,
         "dataBhp" : <%= hf.ToJson (_cogCmsNewCarModel.DataBhp ) %>,
         "dataBodyType" : <%= hf.ToJson (_cogCmsNewCarModel.DataBodyType ) %>,
         "dataCarbonEmissions" : <%= hf.ToJson (_cogCmsNewCarModel.DataCarbonEmissions ) %>,
         "dataChargeTime" : <%= hf.ToJson (_cogCmsNewCarModel.DataChargeTime ) %>,
         "dataDoors" : <%= hf.ToJson (_cogCmsNewCarModel.DataDoors ) %>,
         "dataEngineSizeInLitres" : <%= hf.ToJson (_cogCmsNewCarModel.DataEngineSizeInLitres ) %>,
         "dataFuelType" : <%= hf.ToJson (_cogCmsNewCarModel.DataFuelType ) %>,
         "dataManufacturer" : <%= hf.ToJson (_cogCmsNewCarModel.DataManufacturer ) %>,
         "dataModel" : <%= hf.ToJson (_cogCmsNewCarModel.DataModel ) %>,
         "dataMpg" : <%= hf.ToJson (_cogCmsNewCarModel.DataMpg ) %>,
         "dataPower" : <%= hf.ToJson (_cogCmsNewCarModel.DataPower ) %>,
         "dataPreviousPrice" : <%= hf.ToJson (_cogCmsNewCarModel.DataPreviousPrice ) %>,
         "dataPrice" : <%= hf.ToJson (_cogCmsNewCarModel.DataPrice ) %>,
         "dataRange" : <%= hf.ToJson (_cogCmsNewCarModel.DataRange ) %>,
         "dataRoadTax" : <%= hf.ToJson (_cogCmsNewCarModel.DataRoadTax ) %>,
         "dataSeats" : <%= hf.ToJson (_cogCmsNewCarModel.DataSeats ) %>,
         "dataTopSpeed" : <%= hf.ToJson (_cogCmsNewCarModel.DataTopSpeed ) %>,
         "dataTransmission" : <%= hf.ToJson (_cogCmsNewCarModel.DataTransmission ) %>,
         "embedCode360" : <%= hf.ToJson (_cogCmsNewCarModel.EmbedCode360 ) %>,
         "grid" : <%= hf.ToJson ( HttpUtility.HtmlEncode(_cogCmsNewCarModel.Grid) ) %>,
         "hasCapData" : <%= hf.ToJson (_cogCmsNewCarModel.HasCapData ) %>,
         "isComingSoon" : <%= hf.ToJson (_cogCmsNewCarModel.IsComingSoon ) %>,
         "isRangePage" : <%= hf.ToJson (_cogCmsNewCarModel.IsRangePage ) %>,
         "mainImage" : <%= hf.ToJson (_cogCmsNewCarModel.MainImage ) %>,
         "mainImageLarge" : <%= hf.ToJson (_cogCmsNewCarModel.MainImageLarge ) %>,
         "mainImageSmall" : <%= hf.ToJson (_cogCmsNewCarModel.MainImageSmall ) %>,
         "newCarConfiguratorUrl" : <%= hf.ToJson (_cogCmsNewCarModel.NewCarConfiguratorUrl ) %>,
         "price" : <%= hf.ToJson (_cogCmsNewCarModel.Price ) %>,
         "reviews" : <%= hf.ToJson (_cogCmsNewCarModel.Reviews ) %>,
         "subTitle" : <%= hf.ToJson (_cogCmsNewCarModel.SubTitle ) %>,
         "tagsAsString" : <%= hf.ToJson (_cogCmsNewCarModel.TagsAsString ) %>,
         "title" : <%= hf.ToJson (_cogCmsNewCarModel.Title ) %>,
         "videoUrl" : <%= hf.ToJson (_cogCmsNewCarModel.VideoUrl ) %>,
         "modelsWithinRange" : [
          <% For Each model In _cogCmsNewCarModel.ModelsWithinRange %>
          {

            "isComingSoon" : <%= hf.ToJson (model.IsComingSoon ) %>,
            "listImage" : <%= hf.ToJson (model.ListImage ) %>,
            "listPrice" : <%= hf.ToJson (model.ListPrice ) %>,
            "listSynopsis" : <%= hf.ToJson (model.ListSynopsis ) %>,
            "listTitle" : <%= hf.ToJson (model.ListTitle ) %>,
            "menuImage" : <%= hf.ToJson (model.MenuImage ) %>,
            "tagsAsString" : <%= hf.ToJson (model.TagsAsString ) %>,
            "url" : <%= hf.ToJson (model.Url ) %>

          }<% If Not model.Equals(_cogCmsNewCarModel.ModelsWithinRange.Last) Then %>,<% End If %>
          <% Next %>
         ],
         "versions" : [
          <% For Each version In _cogCmsNewCarModel.Versions %>
          {
            "body" : <%= hf.ToJson ( HttpUtility.HtmlEncode(version.Body) ) %>,
            "buttonText" : <%= hf.ToJson (version.ButtonText ) %>,
            "buttonUrl" : <%= hf.ToJson (version.ButtonUrl ) %>,
            "features" : [
              <% For Each feature In version.Features %>
              {
                <%= hf.ToJson (feature.Label ) %> : <%= hf.ToJson (feature.Value ) %>
              }<% If Not feature.Equals(version.Features.Last) Then %>,<% End If %>
              <% Next %>
            ],
            "image" : <%= hf.ToJson (version.Image ) %>,
            "monthlyPrice" : <%= hf.ToJson (version.MonthlyPrice ) %>,
            "price" : <%= hf.ToJson (version.Price ) %>,
            "title" : <%= hf.ToJson (version.Title ) %>

          }<% If Not version.Equals(_cogCmsNewCarModel.Versions.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "banners" : [
          <% For Each banner In _cogCmsNewCarModel.Banners %>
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
              }<% If Not banner.Equals(_cogCmsNewCarModel.Banners.Last) Then %>,<% End If %>
          <% Next %>
        ],
        "capNewCarConfig" : {
          "bodyStyle" : <%= hf.ToJson (_cogCmsNewCarModel.CapNewCarConfig.BodyStyle ) %>,
          "fuelType" : <%= hf.ToJson (_cogCmsNewCarModel.CapNewCarConfig.FuelType ) %>,
          "longModel" : <%= hf.ToJson (_cogCmsNewCarModel.CapNewCarConfig.LongModel ) %>,
          "longVersion" : <%= hf.ToJson (_cogCmsNewCarModel.CapNewCarConfig.LongVersion ) %>,
          "make" : <%= hf.ToJson (_cogCmsNewCarModel.CapNewCarConfig.Make ) %>,
          "model" : <%= hf.ToJson (_cogCmsNewCarModel.CapNewCarConfig.Model ) %>,
          "transmission" : <%= hf.ToJson (_cogCmsNewCarModel.CapNewCarConfig.Transmission ) %>,
          "trim" : <%= hf.ToJson (_cogCmsNewCarModel.CapNewCarConfig.Trim ) %>
          },
          "gallery" : [
          <% For Each image In _cogCmsNewCarModel.Gallery %>
          <%= hf.ToJson ( image ) %><% If Not image.Equals(_cogCmsNewCarModel.Gallery.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "manufacturer" :   {

            "manufacturerBody" : <%= hf.ToJson ( HttpUtility.HtmlEncode( _cogCmsNewCarModel.Manufacturer.ManufacturerBody ) ) %>,
            "manufacturerLogo" : <%= hf.ToJson ( _cogCmsNewCarModel.Manufacturer.ManufacturerLogo ) %>,
            "manufacturerTitle" : <%= hf.ToJson ( _cogCmsNewCarModel.Manufacturer.ManufacturerTitle ) %>,
            "models" : [
              <% For Each model In _cogCmsNewCarModel.Manufacturer.Models %>
              {
                "isComingSoon" : <%= hf.ToJson (model.IsComingSoon ) %>,
                "listImage" : <%= hf.ToJson (model.ListImage ) %>,
                "listPrice" : <%= hf.ToJson (model.ListPrice ) %>,
                "listSynopsis" : <%= hf.ToJson (model.ListSynopsis ) %>,
                "listTitle" : <%= hf.ToJson (model.ListTitle ) %>,
                "menuImage" : <%= hf.ToJson (model.MenuImage ) %>,
                "tagsAsString" : <%= hf.ToJson (model.TagsAsString ) %>,
                "url" : <%= hf.ToJson (model.Url ) %>
              }<% If Not model.Equals(_cogCmsNewCarModel.Manufacturer.Models.Last) Then %>,<% End If %>
              <% Next %>
              ]
            },

              <% If _cogCmsNewCarModel.IsRangePage = False Then %>

              "modelForList" : {

                "isComingSoon" : <%= hf.ToJson ( _cogCmsNewCarModel.ModelForList.IsComingSoon ) %>,
                "listImage" : <%= hf.ToJson ( _cogCmsNewCarModel.ModelForList.ListImage ) %>,
                "listPrice" : <%= hf.ToJson ( _cogCmsNewCarModel.ModelForList.ListPrice ) %>,
                "listSynopsis" : <%= hf.ToJson ( _cogCmsNewCarModel.ModelForList.ListSynopsis ) %>,
                "listTitle" : <%= hf.ToJson ( _cogCmsNewCarModel.ModelForList.ListTitle ) %>,
                "menuImage" : <%= hf.ToJson ( _cogCmsNewCarModel.ModelForList.MenuImage ) %>,
                "tagsAsString" : <%= hf.ToJson ( _cogCmsNewCarModel.ModelForList.TagsAsString ) %>,
                "url" : <%= hf.ToJson ( _cogCmsNewCarModel.ModelForList.Url ) %>

              },

              <% End If %>

              "offers" : [

              <% For Each offer In _cogCmsNewCarModel.Offers %>

              {
                "dateCreated" : <%= hf.ToJson ( offer.DateCreated ) %>,
                "dateUpdated" : <%= hf.ToJson ( offer.DateUpdated ) %>,
                "id" : <%= hf.ToJson ( offer.Id ) %>,
                "isFullPrice" : <%= hf.ToJson ( offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= hf.ToJson ( offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= hf.ToJson ( offer.IsPlusVat ) %>,
                "listImage" : <%= hf.ToJson ( offer.ListImage ) %>,
                "listTitle" : <%= hf.ToJson ( offer.ListTitle ) %>,
                "price" : <%= hf.ToJson ( offer.Price ) %>,
                "saving" : <%= hf.ToJson ( offer.Saving ) %>,
                "synopsis" : <%= hf.ToJson ( offer.Synopsis ) %>,
                "tagsAsString" : <%= hf.ToJson ( offer.TagsAsString ) %>,
                "url" : <%= hf.ToJson ( offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewCarModel.Offers.Last) Then %>,<% End If %>
              <% Next %>

              ],


              "offers2" : [

              <% For Each offer In _cogCmsNewCarModel.Offers2 %>

              {
                "dateCreated" : <%= hf.ToJson ( offer.DateCreated ) %>,
                "dateUpdated" : <%= hf.ToJson ( offer.DateUpdated ) %>,
                "id" : <%= hf.ToJson ( offer.Id ) %>,
                "isFullPrice" : <%= hf.ToJson ( offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= hf.ToJson ( offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= hf.ToJson ( offer.IsPlusVat ) %>,
                "listImage" : <%= hf.ToJson ( offer.ListImage ) %>,
                "listTitle" : <%= hf.ToJson ( offer.ListTitle ) %>,
                "price" : <%= hf.ToJson ( offer.Price ) %>,
                "saving" : <%= hf.ToJson ( offer.Saving ) %>,
                "synopsis" : <%= hf.ToJson ( offer.Synopsis ) %>,
                "tagsAsString" : <%= hf.ToJson ( offer.TagsAsString ) %>,
                "url" : <%= hf.ToJson ( offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewCarModel.Offers2.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers3" : [

              <% For Each offer In _cogCmsNewCarModel.Offers3 %>

              {
                "dateCreated" : <%= hf.ToJson ( offer.DateCreated ) %>,
                "dateUpdated" : <%= hf.ToJson ( offer.DateUpdated ) %>,
                "id" : <%= hf.ToJson ( offer.Id ) %>,
                "isFullPrice" : <%= hf.ToJson ( offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= hf.ToJson ( offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= hf.ToJson ( offer.IsPlusVat ) %>,
                "listImage" : <%= hf.ToJson ( offer.ListImage ) %>,
                "listTitle" : <%= hf.ToJson ( offer.ListTitle ) %>,
                "price" : <%= hf.ToJson ( offer.Price ) %>,
                "saving" : <%= hf.ToJson ( offer.Saving ) %>,
                "synopsis" : <%= hf.ToJson ( offer.Synopsis ) %>,
                "tagsAsString" : <%= hf.ToJson ( offer.TagsAsString ) %>,
                "url" : <%= hf.ToJson ( offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewCarModel.Offers3.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers4" : [

              <% For Each offer In _cogCmsNewCarModel.Offers4 %>

              {
                "dateCreated" : <%= hf.ToJson ( offer.DateCreated ) %>,
                "dateUpdated" : <%= hf.ToJson ( offer.DateUpdated ) %>,
                "id" : <%= hf.ToJson ( offer.Id ) %>,
                "isFullPrice" : <%= hf.ToJson ( offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= hf.ToJson ( offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= hf.ToJson ( offer.IsPlusVat ) %>,
                "listImage" : <%= hf.ToJson ( offer.ListImage ) %>,
                "listTitle" : <%= hf.ToJson ( offer.ListTitle ) %>,
                "price" : <%= hf.ToJson ( offer.Price ) %>,
                "saving" : <%= hf.ToJson ( offer.Saving ) %>,
                "synopsis" : <%= hf.ToJson ( offer.Synopsis ) %>,
                "tagsAsString" : <%= hf.ToJson ( offer.TagsAsString ) %>,
                "url" : <%= hf.ToJson ( offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewCarModel.Offers4.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers5" : [

              <% For Each offer In _cogCmsNewCarModel.Offers5 %>

              {
                "dateCreated" : <%= hf.ToJson ( offer.DateCreated ) %>,
                "dateUpdated" : <%= hf.ToJson ( offer.DateUpdated ) %>,
                "id" : <%= hf.ToJson ( offer.Id ) %>,
                "isFullPrice" : <%= hf.ToJson ( offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= hf.ToJson ( offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= hf.ToJson ( offer.IsPlusVat ) %>,
                "listImage" : <%= hf.ToJson ( offer.ListImage ) %>,
                "listTitle" : <%= hf.ToJson ( offer.ListTitle ) %>,
                "price" : <%= hf.ToJson ( offer.Price ) %>,
                "saving" : <%= hf.ToJson ( offer.Saving ) %>,
                "synopsis" : <%= hf.ToJson ( offer.Synopsis ) %>,
                "tagsAsString" : <%= hf.ToJson ( offer.TagsAsString ) %>,
                "url" : <%= hf.ToJson ( offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewCarModel.Offers5.Last) Then %>,<% End If %>
              <% Next %>

              ],

              "offersInline" : [

              <% For Each inlineOffer In _cogCmsNewCarModel.OffersInline %>

              {
                "body" : <%= hf.ToJson ( HttpUtility.HtmlEncode( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= hf.ToJson ( inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= hf.ToJson ( inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= hf.ToJson (financeDetail.Label ) %> : <%= hf.ToJson (financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= hf.ToJson ( inlineOffer.Image ) %>,
                "isFullPrice" : <%= hf.ToJson ( inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= hf.ToJson ( inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= hf.ToJson ( inlineOffer.IsPlusVat ) %>,
                "price" : <%= hf.ToJson ( inlineOffer.Price ) %>,
                "saving" : <%= hf.ToJson ( inlineOffer.Saving ) %>,
                "tagsAsString" : <%= hf.ToJson ( inlineOffer.TagsAsString ) %>,
                "terms" : <%= hf.ToJson ( inlineOffer.Terms ) %>,
                "title" : <%= hf.ToJson ( inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewCarModel.OffersInline.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline2" : [

              <% For Each inlineOffer In _cogCmsNewCarModel.OffersInline2 %>

              {
                "body" : <%= hf.ToJson ( HttpUtility.HtmlEncode( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= hf.ToJson ( inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= hf.ToJson ( inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= hf.ToJson (financeDetail.Label ) %> : <%= hf.ToJson (financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= hf.ToJson ( inlineOffer.Image ) %>,
                "isFullPrice" : <%= hf.ToJson ( inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= hf.ToJson ( inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= hf.ToJson ( inlineOffer.IsPlusVat ) %>,
                "price" : <%= hf.ToJson ( inlineOffer.Price ) %>,
                "saving" : <%= hf.ToJson ( inlineOffer.Saving ) %>,
                "tagsAsString" : <%= hf.ToJson ( inlineOffer.TagsAsString ) %>,
                "terms" : <%= hf.ToJson ( inlineOffer.Terms ) %>,
                "title" : <%= hf.ToJson ( inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewCarModel.OffersInline2.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline3" : [

              <% For Each inlineOffer In _cogCmsNewCarModel.OffersInline3 %>

              {
                "body" : <%= hf.ToJson ( HttpUtility.HtmlEncode( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= hf.ToJson ( inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= hf.ToJson ( inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= hf.ToJson (financeDetail.Label ) %> : <%= hf.ToJson (financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= hf.ToJson ( inlineOffer.Image ) %>,
                "isFullPrice" : <%= hf.ToJson ( inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= hf.ToJson ( inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= hf.ToJson ( inlineOffer.IsPlusVat ) %>,
                "price" : <%= hf.ToJson ( inlineOffer.Price ) %>,
                "saving" : <%= hf.ToJson ( inlineOffer.Saving ) %>,
                "tagsAsString" : <%= hf.ToJson ( inlineOffer.TagsAsString ) %>,
                "terms" : <%= hf.ToJson ( inlineOffer.Terms ) %>,
                "title" : <%= hf.ToJson ( inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewCarModel.OffersInline3.Last) Then %>,<% End If %>

              <% Next %>

              ],


              "offersInline4" : [

              <% For Each inlineOffer In _cogCmsNewCarModel.OffersInline4 %>

              {
                "body" : <%= hf.ToJson ( HttpUtility.HtmlEncode( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= hf.ToJson ( inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= hf.ToJson ( inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= hf.ToJson (financeDetail.Label ) %> : <%= hf.ToJson (financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= hf.ToJson ( inlineOffer.Image ) %>,
                "isFullPrice" : <%= hf.ToJson ( inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= hf.ToJson ( inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= hf.ToJson ( inlineOffer.IsPlusVat ) %>,
                "price" : <%= hf.ToJson ( inlineOffer.Price ) %>,
                "saving" : <%= hf.ToJson ( inlineOffer.Saving ) %>,
                "tagsAsString" : <%= hf.ToJson ( inlineOffer.TagsAsString ) %>,
                "terms" : <%= hf.ToJson ( inlineOffer.Terms ) %>,
                "title" : <%= hf.ToJson ( inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewCarModel.OffersInline4.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline5" : [

              <% For Each inlineOffer In _cogCmsNewCarModel.OffersInline5 %>

              {
                "body" : <%= hf.ToJson ( HttpUtility.HtmlEncode( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= hf.ToJson ( inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= hf.ToJson ( inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= hf.ToJson (financeDetail.Label ) %> : <%= hf.ToJson (financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= hf.ToJson ( inlineOffer.Image ) %>,
                "isFullPrice" : <%= hf.ToJson ( inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= hf.ToJson ( inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= hf.ToJson ( inlineOffer.IsPlusVat ) %>,
                "price" : <%= hf.ToJson ( inlineOffer.Price ) %>,
                "saving" : <%= hf.ToJson ( inlineOffer.Saving ) %>,
                "tagsAsString" : <%= hf.ToJson ( inlineOffer.TagsAsString ) %>,
                "terms" : <%= hf.ToJson ( inlineOffer.Terms ) %>,
                "title" : <%= hf.ToJson ( inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewCarModel.OffersInline5.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersTitle1" : <%= hf.ToJson (_cogCmsNewCarModel.OffersTitle1 ) %>,
              "offersTitle2" : <%= hf.ToJson (_cogCmsNewCarModel.OffersTitle2 ) %>,
              "offersTitle3" : <%= hf.ToJson (_cogCmsNewCarModel.OffersTitle3 ) %>,
              "offersTitle4" : <%= hf.ToJson (_cogCmsNewCarModel.OffersTitle4 ) %>,
              "offersTitle5" : <%= hf.ToJson (_cogCmsNewCarModel.OffersTitle5 ) %>,
              "specification" : [

              <% For Each specItem In _cogCmsNewCarModel.Specification %>
              "<%= specItem.replace("""", "'") %>"<% If Not specItem.Equals(_cogCmsNewCarModel.Specification.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "technicalData" : [
              <% For Each dataPoint In _cogCmsNewCarModel.TechnicalData %>
                {
                  <%= hf.ToJson (dataPoint.Label ) %> : <%= hf.ToJson (dataPoint.Value ) %>
                }<% If Not dataPoint.Equals(_cogCmsNewCarModel.TechnicalData.Last) Then %>,<% End If %>
              <% Next %>
              ],
              "seoInformation" : {
                "canonicalLink" : <%= hf.ToJson ( _cogCmsNewCarModel.Manufacturer.SeoInformation.CanonicalLink) %>,
                "metaDescription" : <%= hf.ToJson ( _cogCmsNewCarModel.Manufacturer.SeoInformation.MetaDescription) %>,
                "metaTitle" : <%= hf.ToJson ( _cogCmsNewCarModel.Manufacturer.SeoInformation.MetaTitle) %>
              }

        }
    </script>

  </form>
