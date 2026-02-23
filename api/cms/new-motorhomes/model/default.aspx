<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Motorhome Model</title>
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
    <% Dim _cogCmsNewMotorhomeModel As CogCmsNewMotorhomeModel = CmsNewMotorhomeService.GetNewMotorhomeModel(qString) %>
    <script bsk-data-response="details"
        type="application/json">
        {
         "body" : <%= safeJSON(  prepareGrid(_cogCmsNewMotorhomeModel.Body ) ) %>,
         "brochureUrl" : <%= safeJSON( _cogCmsNewMotorhomeModel.BrochureUrl ) %>,
         "dataAcceleration0to60" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataAcceleration0to60 ) %>,
         "dataBodyType" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataBodyType ) %>,
         "dataCarbonEmissions" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataCarbonEmissions ) %>,
         "dataDoors" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataDoors ) %>,
         "dataEngineSizeInLitres" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataEngineSizeInLitres ) %>,
         "dataFuelType" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataFuelType ) %>,
         "dataManufacturer" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataManufacturer ) %>,
         "dataModel" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataModel ) %>,
         "dataMpg" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataMpg ) %>,
         "dataPreviousPrice" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataPreviousPrice ) %>,
         "dataPrice" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataPrice ) %>,
         "dataRoadTax" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataRoadTax ) %>,
         "dataSeats" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataSeats ) %>,
         "dataTopSpeed" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataTopSpeed ) %>,
         "dataTransmission" : <%= safeJSON( _cogCmsNewMotorhomeModel.DataTransmission ) %>,
         "embedCode360" : <%= safeJSON( _cogCmsNewMotorhomeModel.EmbedCode360 ) %>,
         "grid" : <%= safeJSON(  prepareGrid(_cogCmsNewMotorhomeModel.Grid) ) %>,
         "isRangePage" : <%= safeJSON( _cogCmsNewMotorhomeModel.IsRangePage ) %>,
         "mainImage" : <%= safeJSON( _cogCmsNewMotorhomeModel.MainImage ) %>,
         "mainImageLarge" : <%= safeJSON( _cogCmsNewMotorhomeModel.MainImageLarge ) %>,
         "mainImageSmall" : <%= safeJSON( _cogCmsNewMotorhomeModel.MainImageSmall ) %>,
         "price" : <%= safeJSON( _cogCmsNewMotorhomeModel.Price ) %>,
         "reviews" : <%= safeJSON( _cogCmsNewMotorhomeModel.Reviews ) %>,
         "subTitle" : <%= safeJSON( _cogCmsNewMotorhomeModel.SubTitle ) %>,
         "tagsAsString" : <%= safeJSON( _cogCmsNewMotorhomeModel.TagsAsString ) %>,
         "title" : <%= safeJSON( _cogCmsNewMotorhomeModel.Title ) %>,
         "videoUrl" : <%= safeJSON( _cogCmsNewMotorhomeModel.VideoUrl ) %>,
         "modelsWithinRange" : [
          <% For Each model In _cogCmsNewMotorhomeModel.ModelsWithinRange %>
          {

            "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
            "listImage" : <%= safeJSON( model.ListImage ) %>,
            "listPrice" : <%= safeJSON( model.ListPrice ) %>,
            "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
            "listTitle" : <%= safeJSON( model.ListTitle ) %>,
            "menuImage" : <%= safeJSON( model.MenuImage ) %>,
            "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
            "url" : <%= safeJSON( model.Url ) %>

          }<% If Not model.Equals(_cogCmsNewMotorhomeModel.ModelsWithinRange.Last) Then %>,<% End If %>
          <% Next %>
         ],
          "banners" : [
          <% For Each banner In _cogCmsNewMotorhomeModel.Banners %>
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
              }<% If Not banner.Equals(_cogCmsNewMotorhomeModel.Banners.Last) Then %>,<% End If %>
          <% Next %>
        ],
          "gallery" : [
          <% For Each image In _cogCmsNewMotorhomeModel.Gallery %>
          <%= safeJSON(  image ) %><% If Not image.Equals(_cogCmsNewMotorhomeModel.Gallery.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "manufacturer" :   {

            "manufacturerBody" : <%= safeJSON(  prepareGrid( _cogCmsNewMotorhomeModel.Manufacturer.ManufacturerBody ) ) %>,
            "manufacturerLogo" : <%= safeJSON(  _cogCmsNewMotorhomeModel.Manufacturer.ManufacturerLogo ) %>,
            "manufacturerTitle" : <%= safeJSON(  _cogCmsNewMotorhomeModel.Manufacturer.ManufacturerTitle ) %>,
            "models" : [
              <% For Each model In _cogCmsNewMotorhomeModel.Manufacturer.Models %>
              {
                "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
                "listImage" : <%= safeJSON( model.ListImage ) %>,
                "listPrice" : <%= safeJSON( model.ListPrice ) %>,
                "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
                "listTitle" : <%= safeJSON( model.ListTitle ) %>,
                "menuImage" : <%= safeJSON( model.MenuImage ) %>,
                "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
                "url" : <%= safeJSON( model.Url ) %>
              }<% If Not model.Equals(_cogCmsNewMotorhomeModel.Manufacturer.Models.Last) Then %>,<% End If %>
              <% Next %>
              ]
            },

              <% If _cogCmsNewMotorhomeModel.IsRangePage = False Then %>

              "modelForList" : {

                "isComingSoon" : <%= safeJSON(  _cogCmsNewMotorhomeModel.ModelForList.IsComingSoon ) %>,
                "listImage" : <%= safeJSON(  _cogCmsNewMotorhomeModel.ModelForList.ListImage ) %>,
                "listPrice" : <%= safeJSON(  _cogCmsNewMotorhomeModel.ModelForList.ListPrice ) %>,
                "listSynopsis" : <%= safeJSON(  _cogCmsNewMotorhomeModel.ModelForList.ListSynopsis ) %>,
                "listTitle" : <%= safeJSON(  _cogCmsNewMotorhomeModel.ModelForList.ListTitle ) %>,
                "menuImage" : <%= safeJSON(  _cogCmsNewMotorhomeModel.ModelForList.MenuImage ) %>,
                "tagsAsString" : <%= safeJSON(  _cogCmsNewMotorhomeModel.ModelForList.TagsAsString ) %>,
                "url" : <%= safeJSON(  _cogCmsNewMotorhomeModel.ModelForList.Url ) %>

              },

              <% End If %>

              "offers" : [

              <% For Each offer In _cogCmsNewMotorhomeModel.Offers %>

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

              <% If Not offer.Equals(_cogCmsNewMotorhomeModel.Offers.Last) Then %>,<% End If %>
              <% Next %>

              ],


              "offers2" : [

              <% For Each offer In _cogCmsNewMotorhomeModel.Offers2 %>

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

              <% If Not offer.Equals(_cogCmsNewMotorhomeModel.Offers2.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers3" : [

              <% For Each offer In _cogCmsNewMotorhomeModel.Offers3 %>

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

              <% If Not offer.Equals(_cogCmsNewMotorhomeModel.Offers3.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers4" : [

              <% For Each offer In _cogCmsNewMotorhomeModel.Offers4 %>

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

              <% If Not offer.Equals(_cogCmsNewMotorhomeModel.Offers4.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers5" : [

              <% For Each offer In _cogCmsNewMotorhomeModel.Offers5 %>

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

              <% If Not offer.Equals(_cogCmsNewMotorhomeModel.Offers5.Last) Then %>,<% End If %>
              <% Next %>

              ],

              "offersInline" : [

              <% For Each inlineOffer In _cogCmsNewMotorhomeModel.OffersInline %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewMotorhomeModel.OffersInline.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline2" : [

              <% For Each inlineOffer In _cogCmsNewMotorhomeModel.OffersInline2 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewMotorhomeModel.OffersInline2.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline3" : [

              <% For Each inlineOffer In _cogCmsNewMotorhomeModel.OffersInline3 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewMotorhomeModel.OffersInline3.Last) Then %>,<% End If %>

              <% Next %>

              ],


              "offersInline4" : [

              <% For Each inlineOffer In _cogCmsNewMotorhomeModel.OffersInline4 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewMotorhomeModel.OffersInline4.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline5" : [

              <% For Each inlineOffer In _cogCmsNewMotorhomeModel.OffersInline5 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewMotorhomeModel.OffersInline5.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersTitle1" : <%= safeJSON( _cogCmsNewMotorhomeModel.OffersTitle1 ) %>,
              "offersTitle2" : <%= safeJSON( _cogCmsNewMotorhomeModel.OffersTitle2 ) %>,
              "offersTitle3" : <%= safeJSON( _cogCmsNewMotorhomeModel.OffersTitle3 ) %>,
              "offersTitle4" : <%= safeJSON( _cogCmsNewMotorhomeModel.OffersTitle4 ) %>,
              "offersTitle5" : <%= safeJSON( _cogCmsNewMotorhomeModel.OffersTitle5 ) %>,
              "specification" : [

              <% For Each specItem In _cogCmsNewMotorhomeModel.Specification %>
              "<%= specItem.replace("""", "'") %>"<% If Not specItem.Equals(_cogCmsNewMotorhomeModel.Specification.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "technicalData" : [
              <% For Each dataPoint In _cogCmsNewMotorhomeModel.TechnicalData %>
                {
                  <%= safeJSON( dataPoint.Label ) %> : <%= safeJSON( dataPoint.Value ) %>
                }<% If Not dataPoint.Equals(_cogCmsNewMotorhomeModel.TechnicalData.Last) Then %>,<% End If %>
              <% Next %>
              ]
        }
    </script>
    <% End If %>
</form>