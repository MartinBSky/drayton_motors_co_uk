<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
    ReadOnly _cogCmsOffersSection As CogCmsOffersSection = CmsOffersService.GetOffersSection()
  </script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js"><!--<![endif]-->

<head runat="server">
    <title>Offers Summary</title>
</head>
<form id="form1"
    runat="server">
    <asp:ScriptManager ID="ScriptManager1"
        runat="server"></asp:ScriptManager>
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <script bsk-data-response="details"
        type="application/json">
        {
            "title": <%= safeJSON( _cogCmsOffersSection.Title) %>,
            "body": <%= safeJSON( prepareGrid( _cogCmsOffersSection.Body ) ) %>,
            "pageNumber": <%= safeJSON( _cogCmsOffersSection.PageNumber) %>,
            "pagerHtml": <%= safeJSON( prepareGrid( _cogCmsOffersSection.PagerHtml, False ) ) %>,
            "pageSize": <%= safeJSON( _cogCmsOffersSection.PageSize) %>,
            "totalCount": <%= safeJSON( _cogCmsOffersSection.TotalCount) %>,
            "seoInformation": {
                "canonicalLink": <%= safeJSON( _cogCmsOffersSection.SeoInformation.CanonicalLink) %>,
                "metaDescription": <%= safeJSON( _cogCmsOffersSection.SeoInformation.MetaDescription) %>,
                "metaTitle": <%= safeJSON( _cogCmsOffersSection.SeoInformation.MetaTitle) %>
            },
            "offers": [
                <% For Each offer As CogCmsOfferForList In _cogCmsOffersSection.Offers %>
                {
                    "id": <%= safeJSON( offer.Id) %>,
                    "dateCreated": <%= safeJSON( offer.DateCreated) %>,
                    "dateUpdated": <%= safeJSON( offer.DateUpdated) %>,
                    "isFullPrice": <%= safeJSON( offer.IsFullPrice) %>,
                    "isMonthlyPrice": <%= safeJSON( offer.IsMonthlyPrice) %>,
                    "isPlusVat": <%= safeJSON( offer.IsPlusVat) %>,
                    "listImage": <%= safeJSON( offer.ListImage) %>,
                    "listTitle": <%= safeJSON( offer.ListTitle) %>,
                    "price": <%= safeJSON( offer.Price) %>,
                    "saving": <%= safeJSON( offer.Saving) %>,
                    "synopsis": <%= safeJSON( offer.Synopsis) %>,
                    "tagsAsString": <%= safeJSON( offer.TagsAsString) %>,
                    "url": <%= safeJSON( offer.Url) %>
                }<% If Not offer.Equals(_cogCmsOffersSection.Offers.Last) Then %>,<% End If %>
                <% Next %>
            ]
        }
     </script>
</form>

</html>