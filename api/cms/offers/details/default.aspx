<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<head runat="server">
    <title>Offer Details</title>
</head>
<form id="form1"
    runat="server">
    <asp:scriptmanager id="ScriptManager1"
        runat="server"></asp:scriptmanager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <%
    Dim qString As String = Request.QueryString("page_url")
    Dim _cogCmsOffer As CogCmsOffer = CmsOffersService.GetOffer(qString)
    %>
    <%  If String.IsNullOrEmpty(qString) Then %>
    <script bsk-data-response="details"
        type="application/json">
        {}
    </script>
    <% Else %>
    <script bsk-data-response="details"
        type="application/json">
        {
            "id": <%= safeJSON( _cogCmsOffer.Id) %>,
            "title": <%= safeJSON( _cogCmsOffer.Title) %>,
            "dateCreated": <%= safeJSON( _cogCmsOffer.DateCreated) %>,
            "dateUpdated": <%= safeJSON( _cogCmsOffer.DateUpdated) %>,
            "grid": <%= safeJSON( prepareGrid( _cogCmsOffer.Grid ) ) %>,
            "price": <%= safeJSON( _cogCmsOffer.Price) %>,
            "saving": <%= safeJSON( _cogCmsOffer.Saving) %>,
            "terms": <%= safeJSON( _cogCmsOffer.Terms) %>,
            "template": <%= safeJSON( _cogCmsOffer.Template) %>,
            "isFullPrice": <%= safeJSON( _cogCmsOffer.IsFullPrice) %>,
            "isMonthlyPrice": <%= safeJSON( _cogCmsOffer.IsMonthlyPrice) %>,
            "isPlusVat": <%= safeJSON( _cogCmsOffer.IsPlusVat) %>,
            "hasDataPointFields": <%= safeJSON( _cogCmsOffer.HasDataPointFields) %>,
            "tagsAsString": <%= safeJSON( _cogCmsOffer.TagsAsString) %>,
            "dataPointFields": {
                "bodyType": <%= safeJSON( _cogCmsOffer.DataPointFields.BodyType) %>,
                "capId": <%= safeJSON( _cogCmsOffer.DataPointFields.CapId) %>,
                "cashPrice": <%= safeJSON( _cogCmsOffer.DataPointFields.CashPrice) %>,
                "category": <%= safeJSON( _cogCmsOffer.DataPointFields.Category) %>,
                "colour": <%= safeJSON( _cogCmsOffer.DataPointFields.Colour) %>,
                "depositPercentage": <%= safeJSON( _cogCmsOffer.DataPointFields.DepositPercentage) %>,
                "financeType": <%= safeJSON( _cogCmsOffer.DataPointFields.FinanceType) %>,
                "fuelType": <%= safeJSON( _cogCmsOffer.DataPointFields.FuelType) %>,
                "keyOffer": <%= safeJSON( _cogCmsOffer.DataPointFields.KeyOffer) %>,
                "locationId": <%= safeJSON( _cogCmsOffer.DataPointFields.LocationId) %>,
                "manufacturer": <%= safeJSON( _cogCmsOffer.DataPointFields.Manufacturer) %>,
                "mileage": <%= safeJSON( _cogCmsOffer.DataPointFields.Mileage) %>,
                "model": <%= safeJSON( _cogCmsOffer.DataPointFields.Model) %>,
                "monthlyPrice": <%= safeJSON( _cogCmsOffer.DataPointFields.MonthlyPrice) %>,
                "priority": <%= safeJSON( _cogCmsOffer.DataPointFields.Priority) %>,
                "showStock": <%= safeJSON( _cogCmsOffer.DataPointFields.ShowStock) %>,
                "similarManufacturers": <%= safeJSON(  String.Join(",", _cogCmsOffer.DataPointFields.SimilarManufacturers)) %>,
                "similarModels": <%= safeJSON(  String.Join(",", _cogCmsOffer.DataPointFields.SimilarModels) ) %>,
                "status": <%= safeJSON( _cogCmsOffer.DataPointFields.Status) %>,
                "term": <%= safeJSON( _cogCmsOffer.DataPointFields.Term) %>,
                "transmission": <%= safeJSON( _cogCmsOffer.DataPointFields.Tranmission) %>,
                "vehicleType": <%= safeJSON( _cogCmsOffer.DataPointFields.VehicleType) %>
            },
            "seoInformation": {
                "canonicalLink": <%= safeJSON( _cogCmsOffer.SeoInformation.CanonicalLink) %>,
                "metaDescription": <%= safeJSON( _cogCmsOffer.SeoInformation.MetaDescription) %>,
                "metaTitle": <%= safeJSON( _cogCmsOffer.SeoInformation.MetaTitle) %>
            }
        }
     </script>
    <% End If %>
</form>