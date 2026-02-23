<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Bike Model</title>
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
    <% Dim _cogCmsNewBikeModel As CogCmsNewBikeModel = CmsNewBikeService.GetNewBikeModel(qString) %>
    <script bsk-data-response="details"
        type="application/json">
        {
         "body" : <%= safeJSON(  prepareGrid(_cogCmsNewBikeModel.Body ) ) %>,
         "brochureUrl" : <%= safeJSON( _cogCmsNewBikeModel.BrochureUrl ) %>,
         "capImageOverride" : <%= safeJSON( _cogCmsNewBikeModel.CapImageOverride ) %>,
         "dataAcceleration0to60" : <%= safeJSON( _cogCmsNewBikeModel.DataAcceleration0to60 ) %>,
         "dataBhp" : <%= safeJSON( _cogCmsNewBikeModel.DataBhp ) %>,
         "dataCarbonEmissions" : <%= safeJSON( _cogCmsNewBikeModel.DataCarbonEmissions ) %>,
         "dataEngineSizeInLitres" : <%= safeJSON( _cogCmsNewBikeModel.DataEngineSizeInLitres ) %>,
         "dataManufacturer" : <%= safeJSON( _cogCmsNewBikeModel.DataManufacturer ) %>,
         "dataModel" : <%= safeJSON( _cogCmsNewBikeModel.DataModel ) %>,
         "dataMpg" : <%= safeJSON( _cogCmsNewBikeModel.DataMpg ) %>,
         "dataPreviousPrice" : <%= safeJSON( _cogCmsNewBikeModel.DataPreviousPrice ) %>,
         "dataPrice" : <%= safeJSON( _cogCmsNewBikeModel.DataPrice ) %>,
         "dataRange" : <%= safeJSON( _cogCmsNewBikeModel.DataRange ) %>,
         "dataRoadTax" : <%= safeJSON( _cogCmsNewBikeModel.DataRoadTax ) %>,
         "dataTopSpeed" : <%= safeJSON( _cogCmsNewBikeModel.DataTopSpeed ) %>,
         "embedCode360" : <%= safeJSON( _cogCmsNewBikeModel.EmbedCode360 ) %>,
         "grid" : <%= safeJSON(  prepareGrid( _cogCmsNewBikeModel.Grid ) ) %>,
         "hasCapData" : <%= safeJSON( _cogCmsNewBikeModel.HasCapData ) %>,
         "isComingSoon" : <%= safeJSON( _cogCmsNewBikeModel.IsComingSoon ) %>,
         "isRangePage" : <%= safeJSON( _cogCmsNewBikeModel.IsRangePage ) %>,
         "mainImage" : <%= safeJSON( _cogCmsNewBikeModel.MainImage ) %>,
         "mainImageLarge" : <%= safeJSON( _cogCmsNewBikeModel.MainImageLarge ) %>,
         "mainImageSmall" : <%= safeJSON( _cogCmsNewBikeModel.MainImageSmall ) %>,
         "price" : <%= safeJSON( _cogCmsNewBikeModel.Price ) %>,
         "reviews" : <%= safeJSON( _cogCmsNewBikeModel.Reviews ) %>,
         "subTitle" : <%= safeJSON( _cogCmsNewBikeModel.SubTitle ) %>,
         "tagsAsString" : <%= safeJSON( _cogCmsNewBikeModel.TagsAsString ) %>,
         "title" : <%= safeJSON( _cogCmsNewBikeModel.Title ) %>,
         "videoUrl" : <%= safeJSON( _cogCmsNewBikeModel.VideoUrl ) %>,
         "modelsWithinRange" : [
          <% For Each model In _cogCmsNewBikeModel.ModelsWithinRange %>
          {

            "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
            "listImage" : <%= safeJSON( model.ListImage ) %>,
            "listPrice" : <%= safeJSON( model.ListPrice ) %>,
            "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
            "listTitle" : <%= safeJSON( model.ListTitle ) %>,
            "menuImage" : <%= safeJSON( model.MenuImage ) %>,
            "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
            "url" : <%= safeJSON( model.Url ) %>

          }<% If Not model.Equals(_cogCmsNewBikeModel.ModelsWithinRange.Last) Then %>,<% End If %>
          <% Next %>
         ],
          "banners" : [
          <% For Each banner In _cogCmsNewBikeModel.Banners %>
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
              }<% If Not banner.Equals(_cogCmsNewBikeModel.Banners.Last) Then %>,<% End If %>
          <% Next %>
        ],
        "capNewBikeConfig" : {
          "bodyStyle" : <%= safeJSON( _cogCmsNewBikeModel.CapNewBikeConfig.BodyStyle ) %>,
          "fuelType" : <%= safeJSON( _cogCmsNewBikeModel.CapNewBikeConfig.FuelType ) %>,
          "longModel" : <%= safeJSON( _cogCmsNewBikeModel.CapNewBikeConfig.LongModel ) %>,
          "longVersion" : <%= safeJSON( _cogCmsNewBikeModel.CapNewBikeConfig.LongVersion ) %>,
          "make" : <%= safeJSON( _cogCmsNewBikeModel.CapNewBikeConfig.Make ) %>,
          "model" : <%= safeJSON( _cogCmsNewBikeModel.CapNewBikeConfig.Model ) %>,
          "transmission" : <%= safeJSON( _cogCmsNewBikeModel.CapNewBikeConfig.Transmission ) %>,
          "trim" : <%= safeJSON( _cogCmsNewBikeModel.CapNewBikeConfig.Trim ) %>
          },
          "gallery" : [
          <% For Each image In _cogCmsNewBikeModel.Gallery %>
          <%= safeJSON(  image ) %><% If Not image.Equals(_cogCmsNewBikeModel.Gallery.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "manufacturer" :   {

            "manufacturerBody" : <%= safeJSON(  prepareGrid( _cogCmsNewBikeModel.Manufacturer.ManufacturerBody ) ) %>,
            "manufacturerLogo" : <%= safeJSON(  _cogCmsNewBikeModel.Manufacturer.ManufacturerLogo ) %>,
            "manufacturerTitle" : <%= safeJSON(  _cogCmsNewBikeModel.Manufacturer.ManufacturerTitle ) %>,
            "models" : [
              <% For Each model In _cogCmsNewBikeModel.Manufacturer.Models %>
              {
                "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
                "listImage" : <%= safeJSON( model.ListImage ) %>,
                "listPrice" : <%= safeJSON( model.ListPrice ) %>,
                "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
                "listTitle" : <%= safeJSON( model.ListTitle ) %>,
                "menuImage" : <%= safeJSON( model.MenuImage ) %>,
                "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
                "url" : <%= safeJSON( model.Url ) %>
              }<% If Not model.Equals(_cogCmsNewBikeModel.Manufacturer.Models.Last) Then %>,<% End If %>
              <% Next %>
              ]
            },

              <% If _cogCmsNewBikeModel.IsRangePage = False Then %>

              "modelForList" : {

                "isComingSoon" : <%= safeJSON(  _cogCmsNewBikeModel.ModelForList.IsComingSoon ) %>,
                "listImage" : <%= safeJSON(  _cogCmsNewBikeModel.ModelForList.ListImage ) %>,
                "listPrice" : <%= safeJSON(  _cogCmsNewBikeModel.ModelForList.ListPrice ) %>,
                "listSynopsis" : <%= safeJSON(  _cogCmsNewBikeModel.ModelForList.ListSynopsis ) %>,
                "listTitle" : <%= safeJSON(  _cogCmsNewBikeModel.ModelForList.ListTitle ) %>,
                "menuImage" : <%= safeJSON(  _cogCmsNewBikeModel.ModelForList.MenuImage ) %>,
                "tagsAsString" : <%= safeJSON(  _cogCmsNewBikeModel.ModelForList.TagsAsString ) %>,
                "url" : <%= safeJSON(  _cogCmsNewBikeModel.ModelForList.Url ) %>

              },

              <% End If %>

              "offers" : [

              <% For Each offer In _cogCmsNewBikeModel.Offers %>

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

              <% If Not offer.Equals(_cogCmsNewBikeModel.Offers.Last) Then %>,<% End If %>
              <% Next %>

              ],


              "offers2" : [

              <% For Each offer In _cogCmsNewBikeModel.Offers2 %>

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

              <% If Not offer.Equals(_cogCmsNewBikeModel.Offers2.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers3" : [

              <% For Each offer In _cogCmsNewBikeModel.Offers3 %>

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

              <% If Not offer.Equals(_cogCmsNewBikeModel.Offers3.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers4" : [

              <% For Each offer In _cogCmsNewBikeModel.Offers4 %>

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

              <% If Not offer.Equals(_cogCmsNewBikeModel.Offers4.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers5" : [

              <% For Each offer In _cogCmsNewBikeModel.Offers5 %>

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

              <% If Not offer.Equals(_cogCmsNewBikeModel.Offers5.Last) Then %>,<% End If %>
              <% Next %>

              ],

              "offersInline" : [

              <% For Each inlineOffer In _cogCmsNewBikeModel.OffersInline %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewBikeModel.OffersInline.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline2" : [

              <% For Each inlineOffer In _cogCmsNewBikeModel.OffersInline2 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewBikeModel.OffersInline2.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline3" : [

              <% For Each inlineOffer In _cogCmsNewBikeModel.OffersInline3 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewBikeModel.OffersInline3.Last) Then %>,<% End If %>

              <% Next %>

              ],


              "offersInline4" : [

              <% For Each inlineOffer In _cogCmsNewBikeModel.OffersInline4 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewBikeModel.OffersInline4.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline5" : [

              <% For Each inlineOffer In _cogCmsNewBikeModel.OffersInline5 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewBikeModel.OffersInline5.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersTitle1" : <%= safeJSON( _cogCmsNewBikeModel.OffersTitle1 ) %>,
              "offersTitle2" : <%= safeJSON( _cogCmsNewBikeModel.OffersTitle2 ) %>,
              "offersTitle3" : <%= safeJSON( _cogCmsNewBikeModel.OffersTitle3 ) %>,
              "offersTitle4" : <%= safeJSON( _cogCmsNewBikeModel.OffersTitle4 ) %>,
              "offersTitle5" : <%= safeJSON( _cogCmsNewBikeModel.OffersTitle5 ) %>,
              "specification" : [

              <% For Each specItem In _cogCmsNewBikeModel.Specification %>
              "<%= specItem.replace("""", "'") %>"<% If Not specItem.Equals(_cogCmsNewBikeModel.Specification.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "technicalData" : [
              <% For Each dataPoint In _cogCmsNewBikeModel.TechnicalData %>
                {
                  <%= safeJSON( dataPoint.Label ) %> : <%= safeJSON( dataPoint.Value ) %>
                }<% If Not dataPoint.Equals(_cogCmsNewBikeModel.TechnicalData.Last) Then %>,<% End If %>
              <% Next %>
              ]
        }
    </script>
    <% End If %>
</form>