<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>New Van Model</title>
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
    <% Dim _cogCmsNewVanModel As CogCmsNewVanModel = CmsNewVanService.GetNewVanModel(qString) %>
    <script bsk-data-response="details"
        type="application/json">
        {
         "body" : <%= safeJSON( prepareGrid(_cogCmsNewVanModel.Body ) ) %>,
         "brochureUrl" : <%= safeJSON( _cogCmsNewVanModel.BrochureUrl ) %>,
         "capImageOverride" : <%= safeJSON( _cogCmsNewVanModel.CapImageOverride ) %>,
         "dataAcceleration0to60" : <%= safeJSON( _cogCmsNewVanModel.DataAcceleration0to60 ) %>,
         "dataBatteryCapacity" : <%= safeJSON( _cogCmsNewVanModel.DataBatteryCapacity ) %>,
         "dataBodyType" : <%= safeJSON( _cogCmsNewVanModel.DataBodyType ) %>,
         "dataCarbonEmissions" : <%= safeJSON( _cogCmsNewVanModel.DataCarbonEmissions ) %>,
         "dataChargeTime" : <%= safeJSON( _cogCmsNewVanModel.DataChargeTime ) %>,
         "dataDoors" : <%= safeJSON( _cogCmsNewVanModel.DataDoors ) %>,
         "dataEngineSizeInLitres" : <%= safeJSON( _cogCmsNewVanModel.DataEngineSizeInLitres ) %>,
         "dataFuelType" : <%= safeJSON( _cogCmsNewVanModel.DataFuelType ) %>,
         "dataManufacturer" : <%= safeJSON( _cogCmsNewVanModel.DataManufacturer ) %>,
         "dataModel" : <%= safeJSON( _cogCmsNewVanModel.DataModel ) %>,
         "dataMpg" : <%= safeJSON( _cogCmsNewVanModel.DataMpg ) %>,
         "dataPower" : <%= safeJSON( _cogCmsNewVanModel.DataPower ) %>,
         "dataPreviousPrice" : <%= safeJSON( _cogCmsNewVanModel.DataPreviousPrice ) %>,
         "dataPrice" : <%= safeJSON( _cogCmsNewVanModel.DataPrice ) %>,
         "dataRange" : <%= safeJSON( _cogCmsNewVanModel.DataRange ) %>,
         "dataRoadTax" : <%= safeJSON( _cogCmsNewVanModel.DataRoadTax ) %>,
         "dataSeats" : <%= safeJSON( _cogCmsNewVanModel.DataSeats ) %>,
         "dataTopSpeed" : <%= safeJSON( _cogCmsNewVanModel.DataTopSpeed ) %>,
         "dataTransmission" : <%= safeJSON( _cogCmsNewVanModel.DataTransmission ) %>,
         "embedCode360" : <%= safeJSON( _cogCmsNewVanModel.EmbedCode360 ) %>,
         "grid" : <%= safeJSON( prepareGrid(_cogCmsNewVanModel.Grid) ) %>,
         "hasCapData" : <%= safeJSON( _cogCmsNewVanModel.HasCapData ) %>,
         "isComingSoon" : <%= safeJSON( _cogCmsNewVanModel.IsComingSoon ) %>,
         "isRangePage" : <%= safeJSON( _cogCmsNewVanModel.IsRangePage ) %>,
         "mainImage" : <%= safeJSON( _cogCmsNewVanModel.MainImage ) %>,
         "mainImageLarge" : <%= safeJSON( _cogCmsNewVanModel.MainImageLarge ) %>,
         "mainImageSmall" : <%= safeJSON( _cogCmsNewVanModel.MainImageSmall ) %>,
         "NewVanConfiguratorUrl" : <%= safeJSON( _cogCmsNewVanModel.NewVanConfiguratorUrl ) %>,
         "price" : <%= safeJSON( _cogCmsNewVanModel.Price ) %>,
         "reviews" : <%= safeJSON( _cogCmsNewVanModel.Reviews ) %>,
         "subTitle" : <%= safeJSON( _cogCmsNewVanModel.SubTitle ) %>,
         "tagsAsString" : <%= safeJSON( _cogCmsNewVanModel.TagsAsString ) %>,
         "title" : <%= safeJSON( _cogCmsNewVanModel.Title ) %>,
         "videoUrl" : <%= safeJSON( _cogCmsNewVanModel.VideoUrl ) %>,
         "modelsWithinRange" : [
          <% For Each model In _cogCmsNewVanModel.ModelsWithinRange %>
          {

            "isComingSoon" : <%= safeJSON( model.IsComingSoon ) %>,
            "listImage" : <%= safeJSON( model.ListImage ) %>,
            "listPrice" : <%= safeJSON( model.ListPrice ) %>,
            "listSynopsis" : <%= safeJSON( model.ListSynopsis ) %>,
            "listTitle" : <%= safeJSON( model.ListTitle ) %>,
            "menuImage" : <%= safeJSON( model.MenuImage ) %>,
            "tagsAsString" : <%= safeJSON( model.TagsAsString ) %>,
            "url" : <%= safeJSON( model.Url ) %>

          }<% If Not model.Equals(_cogCmsNewVanModel.ModelsWithinRange.Last) Then %>,<% End If %>
          <% Next %>
         ],
          "banners" : [
          <% For Each banner In _cogCmsNewVanModel.Banners %>
              {
                  "bannerHeadline" : <%= safeJSON(banner.BannerHeadline) %>,
                  "bannerSubheading" : <%= safeJSON(banner.BannerSubheading) %>,
                  "bannerText" : <%= safeJSON(banner.BannerText) %>,
                  "buttonValue" : <%= safeJSON(banner.ButtonValue) %>,
                  "image" : <%= safeJSON(banner.Image) %>,
                  "imageAltText" : <%= safeJSON(banner.ImageAltText) %>,
                  "largeImage" : <%= safeJSON(banner.LargeImage) %>,
                  "openLinkInANewTab" : <%= safeJSON(banner.OpenLinkInANewTab) %>,
                  "smallImage" : <%= safeJSON(banner.SmallImage) %>,
                  "tagsAsString" : <%= safeJSON(banner.TagsAsString) %>,
                  "url" : <%= safeJSON(banner.Url) %>,
                  "video" : <%= safeJSON(banner.Video) %>
              }<% If Not banner.Equals(_cogCmsNewVanModel.Banners.Last) Then %>,<% End If %>
          <% Next %>
        ],
        "capNewVanConfig" : {
          "bodyStyle" : <%= safeJSON( _cogCmsNewVanModel.CapNewVanConfig.BodyStyle ) %>,
          "fuelType" : <%= safeJSON( _cogCmsNewVanModel.CapNewVanConfig.FuelType ) %>,
          "longModel" : <%= safeJSON( _cogCmsNewVanModel.CapNewVanConfig.LongModel ) %>,
          "longVersion" : <%= safeJSON( _cogCmsNewVanModel.CapNewVanConfig.LongVersion ) %>,
          "make" : <%= safeJSON( _cogCmsNewVanModel.CapNewVanConfig.Make ) %>,
          "model" : <%= safeJSON( _cogCmsNewVanModel.CapNewVanConfig.Model ) %>,
          "transmission" : <%= safeJSON( _cogCmsNewVanModel.CapNewVanConfig.Transmission ) %>
          },
          "gallery" : [
          <% For Each image In _cogCmsNewVanModel.Gallery %>
          <%= safeJSON( image ) %><% If Not image.Equals(_cogCmsNewVanModel.Gallery.Last) Then %>,<% End If %>
          <% Next %>
          ],
          "manufacturer" :   {

            "manufacturerBody" : <%= safeJSON( prepareGrid( _cogCmsNewVanModel.Manufacturer.ManufacturerBody ) ) %>,
            "manufacturerLogo" : <%= safeJSON( _cogCmsNewVanModel.Manufacturer.ManufacturerLogo ) %>,
            "manufacturerTitle" : <%= safeJSON( _cogCmsNewVanModel.Manufacturer.ManufacturerTitle ) %>,
            "models" : [
              <% For Each model In _cogCmsNewVanModel.Manufacturer.Models %>
              {
                "isComingSoon" : <%= safeJSON(model.IsComingSoon ) %>,
                "listImage" : <%= safeJSON(model.ListImage ) %>,
                "listPrice" : <%= safeJSON(model.ListPrice ) %>,
                "listSynopsis" : <%= safeJSON(model.ListSynopsis ) %>,
                "listTitle" : <%= safeJSON(model.ListTitle ) %>,
                "menuImage" : <%= safeJSON(model.MenuImage ) %>,
                "tagsAsString" : <%= safeJSON(model.TagsAsString ) %>,
                "url" : <%= safeJSON(model.Url ) %>
              }<% If Not model.Equals(_cogCmsNewVanModel.Manufacturer.Models.Last) Then %>,<% End If %>
              <% Next %>
              ]
            },

              <% If _cogCmsNewVanModel.IsRangePage = False Then %>

              "modelForList" : {

                "isComingSoon" : <%= safeJSON( _cogCmsNewVanModel.ModelForList.IsComingSoon ) %>,
                "listImage" : <%= safeJSON( _cogCmsNewVanModel.ModelForList.ListImage ) %>,
                "listPrice" : <%= safeJSON( _cogCmsNewVanModel.ModelForList.ListPrice ) %>,
                "listSynopsis" : <%= safeJSON( _cogCmsNewVanModel.ModelForList.ListSynopsis ) %>,
                "listTitle" : <%= safeJSON( _cogCmsNewVanModel.ModelForList.ListTitle ) %>,
                "menuImage" : <%= safeJSON( _cogCmsNewVanModel.ModelForList.MenuImage ) %>,
                "tagsAsString" : <%= safeJSON( _cogCmsNewVanModel.ModelForList.TagsAsString ) %>,
                "url" : <%= safeJSON( _cogCmsNewVanModel.ModelForList.Url ) %>

              },

              <% End If %>

              "offers" : [

              <% For Each offer In _cogCmsNewVanModel.Offers %>

              {
                "dateCreated" : <%= safeJSON( offer.DateCreated ) %>,
                "dateUpdated" : <%= safeJSON( offer.DateUpdated ) %>,
                "id" : <%= safeJSON( offer.Id ) %>,
                "isFullPrice" : <%= safeJSON( offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON( offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON( offer.IsPlusVat ) %>,
                "listImage" : <%= safeJSON( offer.ListImage ) %>,
                "listTitle" : <%= safeJSON( offer.ListTitle ) %>,
                "price" : <%= safeJSON( offer.Price ) %>,
                "saving" : <%= safeJSON( offer.Saving ) %>,
                "synopsis" : <%= safeJSON( offer.Synopsis ) %>,
                "tagsAsString" : <%= safeJSON( offer.TagsAsString ) %>,
                "url" : <%= safeJSON( offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewVanModel.Offers.Last) Then %>,<% End If %>
              <% Next %>

              ],


              "offers2" : [

              <% For Each offer In _cogCmsNewVanModel.Offers2 %>

              {
                "dateCreated" : <%= safeJSON( offer.DateCreated ) %>,
                "dateUpdated" : <%= safeJSON( offer.DateUpdated ) %>,
                "id" : <%= safeJSON( offer.Id ) %>,
                "isFullPrice" : <%= safeJSON( offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON( offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON( offer.IsPlusVat ) %>,
                "listImage" : <%= safeJSON( offer.ListImage ) %>,
                "listTitle" : <%= safeJSON( offer.ListTitle ) %>,
                "price" : <%= safeJSON( offer.Price ) %>,
                "saving" : <%= safeJSON( offer.Saving ) %>,
                "synopsis" : <%= safeJSON( offer.Synopsis ) %>,
                "tagsAsString" : <%= safeJSON( offer.TagsAsString ) %>,
                "url" : <%= safeJSON( offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewVanModel.Offers2.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers3" : [

              <% For Each offer In _cogCmsNewVanModel.Offers3 %>

              {
                "dateCreated" : <%= safeJSON( offer.DateCreated ) %>,
                "dateUpdated" : <%= safeJSON( offer.DateUpdated ) %>,
                "id" : <%= safeJSON( offer.Id ) %>,
                "isFullPrice" : <%= safeJSON( offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON( offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON( offer.IsPlusVat ) %>,
                "listImage" : <%= safeJSON( offer.ListImage ) %>,
                "listTitle" : <%= safeJSON( offer.ListTitle ) %>,
                "price" : <%= safeJSON( offer.Price ) %>,
                "saving" : <%= safeJSON( offer.Saving ) %>,
                "synopsis" : <%= safeJSON( offer.Synopsis ) %>,
                "tagsAsString" : <%= safeJSON( offer.TagsAsString ) %>,
                "url" : <%= safeJSON( offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewVanModel.Offers3.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers4" : [

              <% For Each offer In _cogCmsNewVanModel.Offers4 %>

              {
                "dateCreated" : <%= safeJSON( offer.DateCreated ) %>,
                "dateUpdated" : <%= safeJSON( offer.DateUpdated ) %>,
                "id" : <%= safeJSON( offer.Id ) %>,
                "isFullPrice" : <%= safeJSON( offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON( offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON( offer.IsPlusVat ) %>,
                "listImage" : <%= safeJSON( offer.ListImage ) %>,
                "listTitle" : <%= safeJSON( offer.ListTitle ) %>,
                "price" : <%= safeJSON( offer.Price ) %>,
                "saving" : <%= safeJSON( offer.Saving ) %>,
                "synopsis" : <%= safeJSON( offer.Synopsis ) %>,
                "tagsAsString" : <%= safeJSON( offer.TagsAsString ) %>,
                "url" : <%= safeJSON( offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewVanModel.Offers4.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "offers5" : [

              <% For Each offer In _cogCmsNewVanModel.Offers5 %>

              {
                "dateCreated" : <%= safeJSON( offer.DateCreated ) %>,
                "dateUpdated" : <%= safeJSON( offer.DateUpdated ) %>,
                "id" : <%= safeJSON( offer.Id ) %>,
                "isFullPrice" : <%= safeJSON( offer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON( offer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON( offer.IsPlusVat ) %>,
                "listImage" : <%= safeJSON( offer.ListImage ) %>,
                "listTitle" : <%= safeJSON( offer.ListTitle ) %>,
                "price" : <%= safeJSON( offer.Price ) %>,
                "saving" : <%= safeJSON( offer.Saving ) %>,
                "synopsis" : <%= safeJSON( offer.Synopsis ) %>,
                "tagsAsString" : <%= safeJSON( offer.TagsAsString ) %>,
                "url" : <%= safeJSON( offer.Url ) %>
              }

              <% If Not offer.Equals(_cogCmsNewVanModel.Offers5.Last) Then %>,<% End If %>
              <% Next %>

              ],

              "offersInline" : [

              <% For Each inlineOffer In _cogCmsNewVanModel.OffersInline %>

              {
                "body" : <%= safeJSON( prepareGrid( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= safeJSON( inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= safeJSON( inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= safeJSON(financeDetail.Label ) %> : <%= safeJSON(financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= safeJSON( inlineOffer.Image ) %>,
                "isFullPrice" : <%= safeJSON( inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON( inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON( inlineOffer.IsPlusVat ) %>,
                "price" : <%= safeJSON( inlineOffer.Price ) %>,
                "saving" : <%= safeJSON( inlineOffer.Saving ) %>,
                "tagsAsString" : <%= safeJSON( inlineOffer.TagsAsString ) %>,
                "terms" : <%= safeJSON( inlineOffer.Terms ) %>,
                "title" : <%= safeJSON( inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewVanModel.OffersInline.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline2" : [

              <% For Each inlineOffer In _cogCmsNewVanModel.OffersInline2 %>

              {
                "body" : <%= safeJSON( prepareGrid( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= safeJSON( inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= safeJSON( inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= safeJSON(financeDetail.Label ) %> : <%= safeJSON(financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= safeJSON( inlineOffer.Image ) %>,
                "isFullPrice" : <%= safeJSON( inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON( inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON( inlineOffer.IsPlusVat ) %>,
                "price" : <%= safeJSON( inlineOffer.Price ) %>,
                "saving" : <%= safeJSON( inlineOffer.Saving ) %>,
                "tagsAsString" : <%= safeJSON( inlineOffer.TagsAsString ) %>,
                "terms" : <%= safeJSON( inlineOffer.Terms ) %>,
                "title" : <%= safeJSON( inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewVanModel.OffersInline2.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline3" : [

              <% For Each inlineOffer In _cogCmsNewVanModel.OffersInline3 %>

              {
                "body" : <%= safeJSON( prepareGrid( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= safeJSON( inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= safeJSON( inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= safeJSON(financeDetail.Label ) %> : <%= safeJSON(financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= safeJSON( inlineOffer.Image ) %>,
                "isFullPrice" : <%= safeJSON( inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON( inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON( inlineOffer.IsPlusVat ) %>,
                "price" : <%= safeJSON( inlineOffer.Price ) %>,
                "saving" : <%= safeJSON( inlineOffer.Saving ) %>,
                "tagsAsString" : <%= safeJSON( inlineOffer.TagsAsString ) %>,
                "terms" : <%= safeJSON( inlineOffer.Terms ) %>,
                "title" : <%= safeJSON( inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewVanModel.OffersInline3.Last) Then %>,<% End If %>

              <% Next %>

              ],


              "offersInline4" : [

              <% For Each inlineOffer In _cogCmsNewVanModel.OffersInline4 %>

              {
                "body" : <%= safeJSON( prepareGrid( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= safeJSON( inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= safeJSON( inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= safeJSON(financeDetail.Label ) %> : <%= safeJSON(financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= safeJSON( inlineOffer.Image ) %>,
                "isFullPrice" : <%= safeJSON( inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON( inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON( inlineOffer.IsPlusVat ) %>,
                "price" : <%= safeJSON( inlineOffer.Price ) %>,
                "saving" : <%= safeJSON( inlineOffer.Saving ) %>,
                "tagsAsString" : <%= safeJSON( inlineOffer.TagsAsString ) %>,
                "terms" : <%= safeJSON( inlineOffer.Terms ) %>,
                "title" : <%= safeJSON( inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewVanModel.OffersInline4.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersInline5" : [

              <% For Each inlineOffer In _cogCmsNewVanModel.OffersInline5 %>

              {
                "body" : <%= safeJSON( prepareGrid( inlineOffer.Body ) ) %>,
                "callToActionText" : <%= safeJSON( inlineOffer.CallToActionText ) %>,
                "callToActionUrl" : <%= safeJSON( inlineOffer.CallToActionUrl ) %>,
                "financeDetails" : [
                <% For Each financeDetail In inlineOffer.FinanceDetails %>
                  {
                    <%= safeJSON(financeDetail.Label ) %> : <%= safeJSON(financeDetail.Value ) %>
                  }<% If Not financeDetail.Equals(inlineOffer.FinanceDetails.Last) Then %>,<% End If %>
                <% Next %>
                ],
                "image" : <%= safeJSON( inlineOffer.Image ) %>,
                "isFullPrice" : <%= safeJSON( inlineOffer.IsFullPrice ) %>,
                "isMonthlyPrice" : <%= safeJSON( inlineOffer.IsMonthlyPrice ) %>,
                "isPlusVat" : <%= safeJSON( inlineOffer.IsPlusVat ) %>,
                "price" : <%= safeJSON( inlineOffer.Price ) %>,
                "saving" : <%= safeJSON( inlineOffer.Saving ) %>,
                "tagsAsString" : <%= safeJSON( inlineOffer.TagsAsString ) %>,
                "terms" : <%= safeJSON( inlineOffer.Terms ) %>,
                "title" : <%= safeJSON( inlineOffer.Title ) %>
              }<% If Not inlineOffer.Equals(_cogCmsNewVanModel.OffersInline5.Last) Then %>,<% End If %>

              <% Next %>

              ],

              "offersTitle1" : <%= safeJSON( _cogCmsNewVanModel.OffersTitle1 ) %>,
              "offersTitle2" : <%= safeJSON( _cogCmsNewVanModel.OffersTitle2 ) %>,
              "offersTitle3" : <%= safeJSON( _cogCmsNewVanModel.OffersTitle3 ) %>,
              "offersTitle4" : <%= safeJSON( _cogCmsNewVanModel.OffersTitle4 ) %>,
              "offersTitle5" : <%= safeJSON( _cogCmsNewVanModel.OffersTitle5 ) %>,
              "specification" : [

              <% For Each specItem In _cogCmsNewVanModel.Specification %>
              "<%= specItem.replace("""", "'") %>"<% If Not specItem.Equals(_cogCmsNewVanModel.Specification.Last) Then %>,<% End If %>
              <% Next %>

              ],
              "technicalData" : [
              <% For Each dataPoint In _cogCmsNewVanModel.TechnicalData %>
                {
                  <%= safeJSON(dataPoint.Label ) %> : <%= safeJSON(dataPoint.Value ) %>
                }<% If Not dataPoint.Equals(_cogCmsNewVanModel.TechnicalData.Last) Then %>,<% End If %>
              <% Next %>
              ]

        }
    </script>
    <% End If %>
</form>