<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGDealerDetailsLoader.vb" Inherits="COGDealerDetailsLoader" %>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js"><!--<![endif]-->

<head runat="server">
    <title>Dealership Details</title>
</head>
<form id="form1"
    runat="server">
    <asp:ScriptManager ID="ScriptManager1"
        runat="server"></asp:ScriptManager>
    <asp:Literal ID="Auto_ID"
        runat="server"
        visible="false" />
    <asp:Literal ID="CodeWeaversDealerSite"
        runat="server"
        visible="false" />
    <asp:Literal ID="CodeWeaversDeposit"
        runat="server"
        visible="false" />
    <asp:Literal ID="DateAdded"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipAddress1"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipAddress2"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipAddress3"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipCounty"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipEmail"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipFax"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipManufacturers"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipName"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipOrderBy"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipPhone"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipPostcode"
        runat="server"
        visible="false" />
    <asp:Literal ID="Dealerships_ID"
        runat="server"
        visible="false" />
    <asp:Literal ID="DealershipTown"
        runat="server"
        visible="false" />
    <asp:Literal ID="Distance"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML1"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML2"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML3"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML4"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML5"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML6"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML7"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML8"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML9"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML10"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML11"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML12"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML13"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML14"
        runat="server"
        visible="false" />
    <asp:Literal ID="GenericHTML15"
        runat="server"
        visible="false" />
    <asp:Literal ID="GoogleMapEmbed"
        runat="server"
        visible="false" />
    <asp:Literal ID="GoogleMapLink"
        runat="server"
        visible="false" />
    <asp:Literal ID="GoogleStreetViewEmbed"
        runat="server"
        visible="false" />
    <asp:Literal ID="iVendiDeposit"
        runat="server"
        visible="false" />
    <asp:Literal ID="iVendiQuoteeUID"
        runat="server"
        visible="false" />
    <asp:Literal ID="Latitude"
        runat="server"
        visible="false" />
    <asp:Literal ID="Longitude"
        runat="server"
        visible="false" />
    <asp:Literal ID="ManufacturerDealerID"
        runat="server"
        visible="false" />
    <asp:Literal ID="MetaDescription"
        runat="server"
        visible="false" />
    <asp:Literal ID="PinnacleGUID"
        runat="server"
        visible="false" />
    <asp:Literal ID="PinnacleReferenceID"
        runat="server"
        visible="false" />
    <asp:Literal ID="SellsCommercials"
        runat="server"
        visible="false" />
    <asp:Literal ID="SEOTitle"
        runat="server"
        visible="false" />
    <asp:Literal ID="WebSiteID"
        runat="server"
        visible="false" />
    <script runat="server"
        src="/inc/modules/template-logic/safe-json.vb"></script>
    <script runat="server"
        src="/inc/modules/template-logic/prepare-grid.vb"></script>
    <script bsk-data-response="details"
        type="application/json">

            {
                "dealer": {
                    "auto_id": <%=safeJSON( Auto_ID.Text)%>,
                    "name": <%=safeJSON( DealershipName.Text)%>,
                    "id": <%=safeJSON( Dealerships_ID.Text)%>,
                    "manufacturers": <%=safeJSON( DealershipManufacturers.Text)%>,
                    "manufacturerDealerId": <%=safeJSON( ManufacturerDealerID.Text)%>,
                    "sellsCommercials": <%=safeJSON( SellsCommercials.Text)%>,
                    "dateAdded": <%=safeJSON( DateAdded.Text)%>,
                    "orderBy": <%=safeJSON( DealershipOrderBy.Text)%>,
                    "webSiteId": <%=safeJSON( WebSiteID.Text)%>
                },
                "contact": {
                    "phone": <%=safeJSON( DealershipPhone.Text)%>,
                    "fax": <%=safeJSON( DealershipFax.Text)%>,
                    "email": <%=safeJSON( DealershipEmail.Text)%>
                },
                "location": {
                    "address1": <%=safeJSON( DealershipAddress1.Text)%>,
                    "address2": <%=safeJSON( DealershipAddress2.Text)%>,
                    "address3": <%=safeJSON( DealershipAddress3.Text)%>,
                    "town": <%=safeJSON( DealershipTown.Text)%>,
                    "county": <%=safeJSON( DealershipCounty.Text)%>,
                    "postcode": <%=safeJSON( DealershipPostcode.Text)%>,
                    "latitude": <%=safeJSON( Latitude.Text)%>,
                    "longitude": <%=safeJSON( Longitude.Text)%>,
                    "distance": <%=safeJSON( Distance.Text)%>
                },
                "maps": {
                    "googleMapEmbed": <%=safeJSON( GoogleMapEmbed.Text)%>,
                    "googleMapLink": <%=safeJSON( GoogleMapLink.Text)%>,
                    "googleStreetViewEmbed": <%=safeJSON( GoogleStreetViewEmbed.Text)%>
                },
                "seo": {
                    "metaDescription": <%=safeJSON( MetaDescription.Text)%>,
                    "seoTitle": <%=safeJSON( SEOTitle.Text)%>
                },
                "finance": {
                    "codeWeaversDealerSite": <%=safeJSON( CodeWeaversDealerSite.Text)%>,
                    "codeWeaversDeposit": <%=safeJSON( CodeWeaversDeposit.Text)%>,
                    "iVendiDeposit": <%=safeJSON( iVendiDeposit.Text)%>,
                    "iVendiQuoteeUID": <%=safeJSON( iVendiQuoteeUID.Text)%>
                },
                "pinnacle": {
                    "guid": <%=safeJSON( PinnacleGUID.Text)%>,
                    "referenceId": <%=safeJSON( PinnacleReferenceID.Text)%>
                },
                "content": {
                    "html1": <%=safeJSON( prepareGrid( GenericHTML1.Text, False ) )%>,
                    "html2": <%=safeJSON( prepareGrid( GenericHTML2.Text, False ) )%>,
                    "html3": <%=safeJSON( prepareGrid( GenericHTML3.Text, False ) )%>,
                    "html4": <%=safeJSON( prepareGrid( GenericHTML4.Text, False ) )%>,
                    "html5": <%=safeJSON( prepareGrid( GenericHTML5.Text, False ) )%>,
                    "html6": <%=safeJSON( prepareGrid( GenericHTML6.Text, False ) )%>,
                    "html7": <%=safeJSON( prepareGrid( GenericHTML7.Text, False ) )%>,
                    "html8": <%=safeJSON( prepareGrid( GenericHTML8.Text, False ) )%>,
                    "html9": <%=safeJSON( prepareGrid( GenericHTML9.Text, False ) )%>,
                    "html10": <%=safeJSON( prepareGrid( GenericHTML10.Text, False ) )%>,
                    "html11": <%=safeJSON( prepareGrid( GenericHTML11.Text, False ) )%>,
                    "html12": <%=safeJSON( prepareGrid( GenericHTML12.Text, False ) )%>,
                    "html13": <%=safeJSON( prepareGrid( GenericHTML13.Text, False ) )%>,
                    "html14": <%=safeJSON( prepareGrid( GenericHTML14.Text, False ) )%>,
                    "html15": <%=safeJSON( prepareGrid( GenericHTML15.Text, False ) )%>
                }
            }
    </script>
</form>

</html>