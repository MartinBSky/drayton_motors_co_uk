<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Car Model</title>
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
    <% Dim _cogCmsNewCarModel As CogCmsNewCarModel = CmsNewCarService.GetNewCarModel(qString) %>
    <script bsk-data-response="details"
        type="application/json">
        {
         "body" : <%= safeJSON(  prepareGrid(_cogCmsNewCarModel.Body ) ) %>,
         "brochureUrl" : <%= safeJSON( _cogCmsNewCarModel.BrochureUrl ) %>,
         "capImageOverride" : <%= safeJSON( _cogCmsNewCarModel.CapImageOverride ) %>,
         "dataAcceleration0to60" : <%= safeJSON( _cogCmsNewCarModel.DataAcceleration0to60 ) %>,
         "dataBatteryCapacity" : <%= safeJSON( _cogCmsNewCarModel.DataBatteryCapacity ) %>,
         "dataBhp" : <%= safeJSON( _cogCmsNewCarModel.DataBhp ) %>,
         "dataBodyType" : <%= safeJSON( _cogCmsNewCarModel.DataBodyType ) %>,
         "dataCarbonEmissions" : <%= safeJSON( _cogCmsNewCarModel.DataCarbonEmissions ) %>,
         "dataChargeTime" : <%= safeJSON( _cogCmsNewCarModel.DataChargeTime ) %>,
         "dataDoors" : <%= safeJSON( _cogCmsNewCarModel.DataDoors ) %>,
         "dataEngineSizeInLitres" : <%= safeJSON( _cogCmsNewCarModel.DataEngineSizeInLitres ) %>,
         "dataFuelType" : <%= safeJSON( _cogCmsNewCarModel.DataFuelType ) %>,
         "dataManufacturer" : <%= safeJSON( _cogCmsNewCarModel.DataManufacturer ) %>,
         "dataModel" : <%= safeJSON( _cogCmsNewCarModel.DataModel ) %>,
         "dataMpg" : <%= safeJSON( _cogCmsNewCarModel.DataMpg ) %>,
         "dataPower" : <%= safeJSON( _cogCmsNewCarModel.DataPower ) %>,
         "dataPreviousPrice" : <%= safeJSON( _cogCmsNewCarModel.DataPreviousPrice ) %>,
         "dataPrice" : <%= safeJSON( _cogCmsNewCarModel.DataPrice ) %>,
         "dataRange" : <%= safeJSON( _cogCmsNewCarModel.DataRange ) %>,
         "dataRoadTax" : <%= safeJSON( _cogCmsNewCarModel.DataRoadTax ) %>,
         "dataSeats" : <%= safeJSON( _cogCmsNewCarModel.DataSeats ) %>,
         "dataTopSpeed" : <%= safeJSON( _cogCmsNewCarModel.DataTopSpeed ) %>,
         "dataTransmission" : <%= safeJSON( _cogCmsNewCarModel.DataTransmission ) %>,
         "embedCode360" : <%= safeJSON( _cogCmsNewCarModel.EmbedCode360 ) %>,
         "grid" : <%= safeJSON(  prepareGrid( _cogCmsNewCarModel.Grid ) ) %>,
         "hasCapData" : <%= safeJSON( _cogCmsNewCarModel.HasCapData ) %>,
         "isComingSoon" : <%= safeJSON( _cogCmsNewCarModel.IsComingSoon ) %>,
         "isRangePage" : <%= safeJSON( _cogCmsNewCarModel.IsRangePage ) %>,
         "mainImage" : <%= safeJSON( _cogCmsNewCarModel.MainImage ) %>,
         "mainImageLarge" : <%= safeJSON( _cogCmsNewCarModel.MainImageLarge ) %>,
         "mainImageSmall" : <%= safeJSON( _cogCmsNewCarModel.MainImageSmall ) %>,
         "newCarConfiguratorUrl" : <%= safeJSON( _cogCmsNewCarModel.NewCarConfiguratorUrl ) %>,
         "price" : <%= safeJSON( _cogCmsNewCarModel.Price ) %>,
         "reviews" : <%= safeJSON( _cogCmsNewCarModel.Reviews ) %>,
         "subTitle" : <%= safeJSON( _cogCmsNewCarModel.SubTitle ) %>,
         "tagsAsString" : <%= safeJSON( _cogCmsNewCarModel.TagsAsString ) %>,
         "title" : <%= safeJSON( _cogCmsNewCarModel.Title ) %>,
         "videoUrl" : <%= safeJSON( _cogCmsNewCarModel.VideoUrl ) %>,
         "modelsWithinRange" : [
          <% For Each model In _cogCmsNewCarModel.ModelsWithinRange %>
          {

            "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
            "listImage" : <%= safeJSON( model.ListImage ) %>,
            "listPrice" : <%= safeJSON( model.ListPrice ) %>,
            "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
            "listTitle" : <%= safeJSON( model.ListTitle ) %>,
            "menuImage" : <%= safeJSON( model.MenuImage ) %>,
            "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
            "url" : <%= safeJSON( model.Url ) %>

          }<% If Not model.Equals(_cogCmsNewCarModel.ModelsWithinRange.Last) Then %>,<% End If %>
          <% Next %>
         ],
         "versions" : [
          <% For Each version In _cogCmsNewCarModel.Versions %>
          {
            "body" : <%= safeJSON(  prepareGrid( version.Body ) ) %>,
            "buttonText" : <%= safeJSON( version.ButtonText ) %>,
            "buttonUrl" : <%= safeJSON( version.ButtonUrl ) %>,
            "features" : [
              <% For Each feature In version.Features %>
              {
                <%= safeJSON( feature.Label ) %> : <%= safeJSON( feature.Value ) %>
              }<% If Not feature.Equals(version.Features.Last) Then %>,<% End If %>
              <% Next %>
            ],
            "image" : <%= safeJSON( version.Image ) %>,
            "monthlyPrice" : <%= safeJSON( version.MonthlyPrice ) %>,
            "price" : <%= safeJSON( version.Price ) %>,
            "title" : <%= safeJSON( version.Title ) %>

          }<% If Not version.Equals(_cogCmsNewCarModel.Versions.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "banners" : [
          <% For Each banner In _cogCmsNewCarModel.Banners %>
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
              }<% If Not banner.Equals(_cogCmsNewCarModel.Banners.Last) Then %>,<% End If %>
          <% Next %>
        ],
        "capNewCarConfig" : {
          "bodyStyle" : <%= safeJSON( _cogCmsNewCarModel.CapNewCarConfig.BodyStyle ) %>,
          "fuelType" : <%= safeJSON( _cogCmsNewCarModel.CapNewCarConfig.FuelType ) %>,
          "longModel" : <%= safeJSON( _cogCmsNewCarModel.CapNewCarConfig.LongModel ) %>,
          "longVersion" : <%= safeJSON( _cogCmsNewCarModel.CapNewCarConfig.LongVersion ) %>,
          "make" : <%= safeJSON( _cogCmsNewCarModel.CapNewCarConfig.Make ) %>,
          "model" : <%= safeJSON( _cogCmsNewCarModel.CapNewCarConfig.Model ) %>,
          "transmission" : <%= safeJSON( _cogCmsNewCarModel.CapNewCarConfig.Transmission ) %>,
          "trim" : <%= safeJSON( _cogCmsNewCarModel.CapNewCarConfig.Trim ) %>
          },
          "gallery" : [
          <% For Each image In _cogCmsNewCarModel.Gallery %>
          <%= safeJSON(  image ) %><% If Not image.Equals(_cogCmsNewCarModel.Gallery.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "manufacturer" :   {

            "manufacturerBody" : <%= safeJSON(  prepareGrid( _cogCmsNewCarModel.Manufacturer.ManufacturerBody ) ) %>,
            "manufacturerLogo" : <%= safeJSON(  _cogCmsNewCarModel.Manufacturer.ManufacturerLogo ) %>,
            "manufacturerTitle" : <%= safeJSON(  _cogCmsNewCarModel.Manufacturer.ManufacturerTitle ) %>,
            "models" : [
              <% For Each model In _cogCmsNewCarModel.Manufacturer.Models %>
              {
                "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
                "listImage" : <%= safeJSON( model.ListImage ) %>,
                "listPrice" : <%= safeJSON( model.ListPrice ) %>,
                "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
                "listTitle" : <%= safeJSON( model.ListTitle ) %>,
                "menuImage" : <%= safeJSON( model.MenuImage ) %>,
                "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
                "url" : <%= safeJSON( model.Url ) %>
              }<% If Not model.Equals(_cogCmsNewCarModel.Manufacturer.Models.Last) Then %>,<% End If %>
              <% Next %>
              ]
            },

              <% If _cogCmsNewCarModel.IsRangePage = False Then %>

              "modelForList" : {

                "isComingSoon" : <%= safeJSON(  _cogCmsNewCarModel.ModelForList.IsComingSoon ) %>,
                "listImage" : <%= safeJSON(  _cogCmsNewCarModel.ModelForList.ListImage ) %>,
                "listPrice" : <%= safeJSON(  _cogCmsNewCarModel.ModelForList.ListPrice ) %>,
                "listSynopsis" : <%= safeJSON(  _cogCmsNewCarModel.ModelForList.ListSynopsis ) %>,
                "listTitle" : <%= safeJSON(  _cogCmsNewCarModel.ModelForList.ListTitle ) %>,
                "menuImage" : <%= safeJSON(  _cogCmsNewCarModel.ModelForList.MenuImage ) %>,
                "tagsAsString" : <%= safeJSON(  _cogCmsNewCarModel.ModelForList.TagsAsString ) %>,
                "url" : <%= safeJSON(  _cogCmsNewCarModel.ModelForList.Url ) %>

              },

              <% End If %>

              "offers" : [

              <% For Each offer In _cogCmsNewCarModel.Offers %>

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

              <% If Not offer.Equals(_cogCmsNewCarModel.Offers.Last) Then %>,<% End If %>
              <% Next %>

              ],


              "offers2" : [

              <% For Each offer In _cogCmsNewCarModel.Offers2 %>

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

              <% If Not offer.Equals(_cogCmsNewCarModel.Offers2.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers3" : [

              <% For Each offer In _cogCmsNewCarModel.Offers3 %>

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

              <% If Not offer.Equals(_cogCmsNewCarModel.Offers3.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers4" : [

              <% For Each offer In _cogCmsNewCarModel.Offers4 %>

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

              <% If Not offer.Equals(_cogCmsNewCarModel.Offers4.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers5" : [

              <% For Each offer In _cogCmsNewCarModel.Offers5 %>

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

              <% If Not offer.Equals(_cogCmsNewCarModel.Offers5.Last) Then %>,<% End If %>
              <% Next %>

              ],

              "offersInline" : [

              <% For Each inlineOffer In _cogCmsNewCarModel.OffersInline %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewCarModel.OffersInline.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline2" : [

              <% For Each inlineOffer In _cogCmsNewCarModel.OffersInline2 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewCarModel.OffersInline2.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline3" : [

              <% For Each inlineOffer In _cogCmsNewCarModel.OffersInline3 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewCarModel.OffersInline3.Last) Then %>,<% End If %>

              <% Next %>

              ],


              "offersInline4" : [

              <% For Each inlineOffer In _cogCmsNewCarModel.OffersInline4 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewCarModel.OffersInline4.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline5" : [

              <% For Each inlineOffer In _cogCmsNewCarModel.OffersInline5 %>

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
              }<% If Not inlineOffer.Equals(_cogCmsNewCarModel.OffersInline5.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersTitle1" : <%= safeJSON( _cogCmsNewCarModel.OffersTitle1 ) %>,
              "offersTitle2" : <%= safeJSON( _cogCmsNewCarModel.OffersTitle2 ) %>,
              "offersTitle3" : <%= safeJSON( _cogCmsNewCarModel.OffersTitle3 ) %>,
              "offersTitle4" : <%= safeJSON( _cogCmsNewCarModel.OffersTitle4 ) %>,
              "offersTitle5" : <%= safeJSON( _cogCmsNewCarModel.OffersTitle5 ) %>,
              "specification" : [

              <% For Each specItem In _cogCmsNewCarModel.Specification %>
              "<%= specItem.replace("""", "'") %>"<% If Not specItem.Equals(_cogCmsNewCarModel.Specification.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "technicalData" : [
              <% For Each dataPoint In _cogCmsNewCarModel.TechnicalData %>
                {
                  <%= safeJSON( dataPoint.Label ) %> : <%= safeJSON( dataPoint.Value ) %>
                }<% If Not dataPoint.Equals(_cogCmsNewCarModel.TechnicalData.Last) Then %>,<% End If %>
              <% Next %>
              ],
              "seoInformation" : {
                "canonicalLink" : <%= safeJSON(  _cogCmsNewCarModel.Manufacturer.SeoInformation.CanonicalLink) %>,
                "metaDescription" : <%= safeJSON(  _cogCmsNewCarModel.Manufacturer.SeoInformation.MetaDescription) %>,
                "metaTitle" : <%= safeJSON(  _cogCmsNewCarModel.Manufacturer.SeoInformation.MetaTitle) %>
              }

        }
    </script>
    <% End If %>
</form>