<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<%@ Import Namespace="CogCms.ClientModels.NewTrucks" %>

<head runat="server">
    <title>New Truck Model</title>
</head>
<form id="form1"
    runat="server">
    <asp:scriptmanager id="ScriptManager1"
        runat="server"></asp:scriptmanager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <% Dim qString As String = Request.QueryString("model_url") %>
    <%  If String.IsNullOrEmpty(qString) Then %>
    <script bsk-data-response="details"
        type="application/json">
      {}
    </script>
    <% Else %>
    <% Dim _cogCmsNewTruckModel As CogCmsNewTruckModel = CmsNewTruckService.GetNewTruckModel(qString) %>
    <script bsk-data-response="details"
        type="application/json">
        {
         "body" : <%= safeJSON(  prepareGrid(_cogCmsNewTruckModel.Body ) ) %>,
         "brochureUrl" : <%= safeJSON( _cogCmsNewTruckModel.BrochureUrl ) %>,
         "dataAcceleration0to60" : <%= safeJSON( _cogCmsNewTruckModel.DataAcceleration0to60 ) %>,
         "dataBodyType" : <%= safeJSON( _cogCmsNewTruckModel.DataBodyType ) %>,
         "dataCarbonEmissions" : <%= safeJSON( _cogCmsNewTruckModel.DataCarbonEmissions ) %>,
         "dataDoors" : <%= safeJSON( _cogCmsNewTruckModel.DataDoors ) %>,
         "dataEngineSizeInLitres" : <%= safeJSON( _cogCmsNewTruckModel.DataEngineSizeInLitres ) %>,
         "dataFuelType" : <%= safeJSON( _cogCmsNewTruckModel.DataFuelType ) %>,
         "dataManufacturer" : <%= safeJSON( _cogCmsNewTruckModel.DataManufacturer ) %>,
         "dataModel" : <%= safeJSON( _cogCmsNewTruckModel.DataModel ) %>,
         "dataMpg" : <%= safeJSON( _cogCmsNewTruckModel.DataMpg ) %>,
         "dataPreviousPrice" : <%= safeJSON( _cogCmsNewTruckModel.DataPreviousPrice ) %>,
         "dataPrice" : <%= safeJSON( _cogCmsNewTruckModel.DataPrice ) %>,
         "dataRoadTax" : <%= safeJSON( _cogCmsNewTruckModel.DataRoadTax ) %>,
         "dataSeats" : <%= safeJSON( _cogCmsNewTruckModel.DataSeats ) %>,
         "dataTopSpeed" : <%= safeJSON( _cogCmsNewTruckModel.DataTopSpeed ) %>,
         "dataTransmission" : <%= safeJSON( _cogCmsNewTruckModel.DataTransmission ) %>,
         "embedCode360" : <%= safeJSON( _cogCmsNewTruckModel.EmbedCode360 ) %>,
         "grid" : <%= safeJSON(  prepareGrid(_cogCmsNewTruckModel.Grid) ) %>,
         "isComingSoon" : <%= safeJSON( _cogCmsNewTruckModel.IsComingSoon ) %>,
         "isRangePage" : <%= safeJSON( _cogCmsNewTruckModel.IsRangePage ) %>,
         "mainImage" : <%= safeJSON( _cogCmsNewTruckModel.MainImage ) %>,
         "mainImageLarge" : <%= safeJSON( _cogCmsNewTruckModel.MainImageLarge ) %>,
         "mainImageSmall" : <%= safeJSON( _cogCmsNewTruckModel.MainImageSmall ) %>,
         "price" : <%= safeJSON( _cogCmsNewTruckModel.Price ) %>,
         "reviews" : <%= safeJSON( _cogCmsNewTruckModel.Reviews ) %>,
         "subTitle" : <%= safeJSON( _cogCmsNewTruckModel.SubTitle ) %>,
         "tagsAsString" : <%= safeJSON( _cogCmsNewTruckModel.TagsAsString ) %>,
         "title" : <%= safeJSON( _cogCmsNewTruckModel.Title ) %>,
         "videoUrl" : <%= safeJSON( _cogCmsNewTruckModel.VideoUrl ) %>,
         "modelsWithinRange" : [
          <% For Each model In _cogCmsNewTruckModel.ModelsWithinRange %>
          {

            "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
            "listImage" : <%= safeJSON( model.ListImage ) %>,
            "listPrice" : <%= safeJSON( model.ListPrice ) %>,
            "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
            "listTitle" : <%= safeJSON( model.ListTitle ) %>,
            "menuImage" : <%= safeJSON( model.MenuImage ) %>,
            "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
            "url" : <%= safeJSON( model.Url ) %>

          }<% If Not model.Equals(_cogCmsNewTruckModel.ModelsWithinRange.Last) Then %>,<% End If %>
          <% Next %>
         ],
          "banners" : [
          <% For Each banner In _cogCmsNewTruckModel.Banners %>
              {
                  "bannerHeadline" : <%= safeJSON( banner.BannerHeadline) %>,
                  "bannerSubheading" : <%= safeJSON( banner.BannerSubheading) %>,
                  "bannerText" : <%= safeJSON( banner.BannerText) %>,
                  "buttonValue" : <%= safeJSON( banner.ButtonValue) %>,
                  "image" : <%= safeJSON( banner.Image) %>,
                  "imageAltText" : <%= safeJSON( banner.ImageAltText) %>,
                  "largeImage" : <%= safeJSON( banner.LargeImage) %>,
                  "openLinkInANewTab" : <%= safeJSON( banner.OpenLinkInANewTab) %>,
                  "smallImage" : <%= safeJSON( banner.SmallImage) %>,
                  "tagsAsString" : <%= safeJSON( banner.TagsAsString) %>,
                  "url" : <%= safeJSON( banner.Url) %>,
                  "video" : <%= safeJSON( banner.Video) %>
              }<% If Not banner.Equals(_cogCmsNewTruckModel.Banners.Last) Then %>,<% End If %>
          <% Next %>
        ],
          "gallery" : [
          <% For Each image In _cogCmsNewTruckModel.Gallery %>
          <%= safeJSON(  image ) %><% If Not image.Equals(_cogCmsNewTruckModel.Gallery.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "manufacturer" :   {

            "manufacturerBody" : <%= safeJSON(  prepareGrid( _cogCmsNewTruckModel.Manufacturer.ManufacturerBody ) ) %>,
            "manufacturerLogo" : <%= safeJSON(  _cogCmsNewTruckModel.Manufacturer.ManufacturerLogo ) %>,
            "manufacturerTitle" : <%= safeJSON(  _cogCmsNewTruckModel.Manufacturer.ManufacturerTitle ) %>,
            "models" : [
              <% For Each model In _cogCmsNewTruckModel.Manufacturer.Models %>
              {
                "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
                "listImage" : <%= safeJSON( model.ListImage ) %>,
                "listPrice" : <%= safeJSON( model.ListPrice ) %>,
                "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
                "listTitle" : <%= safeJSON( model.ListTitle ) %>,
                "menuImage" : <%= safeJSON( model.MenuImage ) %>,
                "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
                "url" : <%= safeJSON( model.Url ) %>
              }<% If Not model.Equals(_cogCmsNewTruckModel.Manufacturer.Models.Last) Then %>,<% End If %>
              <% Next %>
              ]
            },

              <% If _cogCmsNewTruckModel.IsRangePage = False Then %>

              "modelForList" : {

                "isComingSoon" : <%= safeJSON(  _cogCmsNewTruckModel.ModelForList.IsComingSoon ) %>,
                "listImage" : <%= safeJSON(  _cogCmsNewTruckModel.ModelForList.ListImage ) %>,
                "listPrice" : <%= safeJSON(  _cogCmsNewTruckModel.ModelForList.ListPrice ) %>,
                "listSynopsis" : <%= safeJSON(  _cogCmsNewTruckModel.ModelForList.ListSynopsis ) %>,
                "listTitle" : <%= safeJSON(  _cogCmsNewTruckModel.ModelForList.ListTitle ) %>,
                "menuImage" : <%= safeJSON(  _cogCmsNewTruckModel.ModelForList.MenuImage ) %>,
                "tagsAsString" : <%= safeJSON(  _cogCmsNewTruckModel.ModelForList.TagsAsString ) %>,
                "url" : <%= safeJSON(  _cogCmsNewTruckModel.ModelForList.Url ) %>

              },

              <% End If %>

              "offers" : [

              <% For Each offer In _cogCmsNewTruckModel.Offers %>

              {
                "dateCreated" : <%= safeJSON(  offer.DateCreated ) %>,
                "dateUpdated" : <%= safeJSON(  offer.DateUpdated ) %>,
                "id" : <%= safeJSON(  offer.Id ) %>,
                "isFullPrice" : <%= safeJSON(  offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON(  offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON(  offer.IsPlusVat ) %>,
                "listImage" : <%= safeJSON(  offer.ListImage ) %>,
                "listTitle" : <%= safeJSON(  offer.ListTitle ) %>,
                "price" : <%= safeJSON(  offer.Price ) %>,
                "saving" : <%= safeJSON(  offer.Saving ) %>,
                "synopsis" : <%= safeJSON(  offer.Synopsis ) %>,
                "tagsAsString" : <%= safeJSON(  offer.TagsAsString ) %>,
                "url" : <%= safeJSON(  offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewTruckModel.Offers.Last) Then %>,<% End If %>
              <% Next %>

              ],


              "offers2" : [

              <% For Each offer In _cogCmsNewTruckModel.Offers2 %>

              {
                "dateCreated" : <%= safeJSON(  offer.DateCreated ) %>,
                "dateUpdated" : <%= safeJSON(  offer.DateUpdated ) %>,
                "id" : <%= safeJSON(  offer.Id ) %>,
                "isFullPrice" : <%= safeJSON(  offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON(  offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON(  offer.IsPlusVat ) %>,
                "listImage" : <%= safeJSON(  offer.ListImage ) %>,
                "listTitle" : <%= safeJSON(  offer.ListTitle ) %>,
                "price" : <%= safeJSON(  offer.Price ) %>,
                "saving" : <%= safeJSON(  offer.Saving ) %>,
                "synopsis" : <%= safeJSON(  offer.Synopsis ) %>,
                "tagsAsString" : <%= safeJSON(  offer.TagsAsString ) %>,
                "url" : <%= safeJSON(  offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewTruckModel.Offers2.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers3" : [

              <% For Each offer In _cogCmsNewTruckModel.Offers3 %>

              {
                "dateCreated" : <%= safeJSON(  offer.DateCreated ) %>,
                "dateUpdated" : <%= safeJSON(  offer.DateUpdated ) %>,
                "id" : <%= safeJSON(  offer.Id ) %>,
                "isFullPrice" : <%= safeJSON(  offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON(  offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON(  offer.IsPlusVat ) %>,
                "listImage" : <%= safeJSON(  offer.ListImage ) %>,
                "listTitle" : <%= safeJSON(  offer.ListTitle ) %>,
                "price" : <%= safeJSON(  offer.Price ) %>,
                "saving" : <%= safeJSON(  offer.Saving ) %>,
                "synopsis" : <%= safeJSON(  offer.Synopsis ) %>,
                "tagsAsString" : <%= safeJSON(  offer.TagsAsString ) %>,
                "url" : <%= safeJSON(  offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewTruckModel.Offers3.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers4" : [

              <% For Each offer In _cogCmsNewTruckModel.Offers4 %>

              {
                "dateCreated" : <%= safeJSON(  offer.DateCreated ) %>,
                "dateUpdated" : <%= safeJSON(  offer.DateUpdated ) %>,
                "id" : <%= safeJSON(  offer.Id ) %>,
                "isFullPrice" : <%= safeJSON(  offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON(  offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON(  offer.IsPlusVat ) %>,
                "listImage" : <%= safeJSON(  offer.ListImage ) %>,
                "listTitle" : <%= safeJSON(  offer.ListTitle ) %>,
                "price" : <%= safeJSON(  offer.Price ) %>,
                "saving" : <%= safeJSON(  offer.Saving ) %>,
                "synopsis" : <%= safeJSON(  offer.Synopsis ) %>,
                "tagsAsString" : <%= safeJSON(  offer.TagsAsString ) %>,
                "url" : <%= safeJSON(  offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewTruckModel.Offers4.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers5" : [

              <% For Each offer In _cogCmsNewTruckModel.Offers5 %>

              {
                "dateCreated" : <%= safeJSON(  offer.DateCreated ) %>,
                "dateUpdated" : <%= safeJSON(  offer.DateUpdated ) %>,
                "id" : <%= safeJSON(  offer.Id ) %>,
                "isFullPrice" : <%= safeJSON(  offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON(  offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON(  offer.IsPlusVat ) %>,
                "listImage" : <%= safeJSON(  offer.ListImage ) %>,
                "listTitle" : <%= safeJSON(  offer.ListTitle ) %>,
                "price" : <%= safeJSON(  offer.Price ) %>,
                "saving" : <%= safeJSON(  offer.Saving ) %>,
                "synopsis" : <%= safeJSON(  offer.Synopsis ) %>,
                "tagsAsString" : <%= safeJSON(  offer.TagsAsString ) %>,
                "url" : <%= safeJSON(  offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewTruckModel.Offers5.Last) Then %>,<% End If %>
              <% Next %>

              ],

              "offersInline" : [

              <% For Each inlineOffer In _cogCmsNewTruckModel.OffersInline %>

              {
                "body" : <%= safeJSON(  prepareGrid( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= safeJSON(  inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= safeJSON(  inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= safeJSON( financeDetail.Label ) %> : <%= safeJSON( financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= safeJSON(  inlineOffer.Image ) %>,
                "isFullPrice" : <%= safeJSON(  inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON(  inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON(  inlineOffer.IsPlusVat ) %>,
                "price" : <%= safeJSON(  inlineOffer.Price ) %>,
                "saving" : <%= safeJSON(  inlineOffer.Saving ) %>,
                "tagsAsString" : <%= safeJSON(  inlineOffer.TagsAsString ) %>,
                "terms" : <%= safeJSON(  inlineOffer.Terms ) %>,
                "title" : <%= safeJSON(  inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewTruckModel.OffersInline.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline2" : [

              <% For Each inlineOffer In _cogCmsNewTruckModel.OffersInline2 %>

              {
                "body" : <%= safeJSON(  prepareGrid( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= safeJSON(  inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= safeJSON(  inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= safeJSON( financeDetail.Label ) %> : <%= safeJSON( financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= safeJSON(  inlineOffer.Image ) %>,
                "isFullPrice" : <%= safeJSON(  inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON(  inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON(  inlineOffer.IsPlusVat ) %>,
                "price" : <%= safeJSON(  inlineOffer.Price ) %>,
                "saving" : <%= safeJSON(  inlineOffer.Saving ) %>,
                "tagsAsString" : <%= safeJSON(  inlineOffer.TagsAsString ) %>,
                "terms" : <%= safeJSON(  inlineOffer.Terms ) %>,
                "title" : <%= safeJSON(  inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewTruckModel.OffersInline2.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline3" : [

              <% For Each inlineOffer In _cogCmsNewTruckModel.OffersInline3 %>

              {
                "body" : <%= safeJSON(  prepareGrid( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= safeJSON(  inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= safeJSON(  inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= safeJSON( financeDetail.Label ) %> : <%= safeJSON( financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= safeJSON(  inlineOffer.Image ) %>,
                "isFullPrice" : <%= safeJSON(  inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON(  inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON(  inlineOffer.IsPlusVat ) %>,
                "price" : <%= safeJSON(  inlineOffer.Price ) %>,
                "saving" : <%= safeJSON(  inlineOffer.Saving ) %>,
                "tagsAsString" : <%= safeJSON(  inlineOffer.TagsAsString ) %>,
                "terms" : <%= safeJSON(  inlineOffer.Terms ) %>,
                "title" : <%= safeJSON(  inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewTruckModel.OffersInline3.Last) Then %>,<% End If %>

              <% Next %>

              ],


              "offersInline4" : [

              <% For Each inlineOffer In _cogCmsNewTruckModel.OffersInline4 %>

              {
                "body" : <%= safeJSON(  prepareGrid( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= safeJSON(  inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= safeJSON(  inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= safeJSON( financeDetail.Label ) %> : <%= safeJSON( financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= safeJSON(  inlineOffer.Image ) %>,
                "isFullPrice" : <%= safeJSON(  inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON(  inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON(  inlineOffer.IsPlusVat ) %>,
                "price" : <%= safeJSON(  inlineOffer.Price ) %>,
                "saving" : <%= safeJSON(  inlineOffer.Saving ) %>,
                "tagsAsString" : <%= safeJSON(  inlineOffer.TagsAsString ) %>,
                "terms" : <%= safeJSON(  inlineOffer.Terms ) %>,
                "title" : <%= safeJSON(  inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewTruckModel.OffersInline4.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline5" : [

              <% For Each inlineOffer In _cogCmsNewTruckModel.OffersInline5 %>

              {
                "body" : <%= safeJSON(  prepareGrid( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= safeJSON(  inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= safeJSON(  inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= safeJSON( financeDetail.Label ) %> : <%= safeJSON( financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= safeJSON(  inlineOffer.Image ) %>,
                "isFullPrice" : <%= safeJSON(  inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON(  inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON(  inlineOffer.IsPlusVat ) %>,
                "price" : <%= safeJSON(  inlineOffer.Price ) %>,
                "saving" : <%= safeJSON(  inlineOffer.Saving ) %>,
                "tagsAsString" : <%= safeJSON(  inlineOffer.TagsAsString ) %>,
                "terms" : <%= safeJSON(  inlineOffer.Terms ) %>,
                "title" : <%= safeJSON(  inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewTruckModel.OffersInline5.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersTitle1" : <%= safeJSON( _cogCmsNewTruckModel.OffersTitle1 ) %>,
              "offersTitle2" : <%= safeJSON( _cogCmsNewTruckModel.OffersTitle2 ) %>,
              "offersTitle3" : <%= safeJSON( _cogCmsNewTruckModel.OffersTitle3 ) %>,
              "offersTitle4" : <%= safeJSON( _cogCmsNewTruckModel.OffersTitle4 ) %>,
              "offersTitle5" : <%= safeJSON( _cogCmsNewTruckModel.OffersTitle5 ) %>,
              "specification" : [

              <% For Each specItem In _cogCmsNewTruckModel.Specification %>
              "<%= specItem.replace("""", "'") %>"<% If Not specItem.Equals(_cogCmsNewTruckModel.Specification.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "technicalData" : [
              <% For Each dataPoint In _cogCmsNewTruckModel.TechnicalData %>
                {
                  <%= safeJSON( dataPoint.Label ) %> : <%= safeJSON( dataPoint.Value ) %>
                }<% If Not dataPoint.Equals(_cogCmsNewTruckModel.TechnicalData.Last) Then %>,<% End If %>
              <% Next %>
              ]

        }
    </script>
    <% End If %>
</form>