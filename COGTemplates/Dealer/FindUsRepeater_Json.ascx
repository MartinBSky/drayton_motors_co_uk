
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
<%
  ' Sanitise Dealer Name for URL '
  Dim urlName As String = DealershipName.Text.ToLower()
  urlName = Regex.Replace(urlName, "[^a-z0-9\s-]", "")
  urlName = Regex.Replace(urlName, "\s+", " ").Trim()
  urlName = urlName.Substring(0, If(urlName.Length <= 45, urlName.Length, 45)).Trim()
  urlName = Regex.Replace(urlName, "\s", "-")
  urlName = urlName

  'Round Distance to one decimal place'
  Dim miles As Double = Distance.Text
  miles = Math.Round(miles,1)
%>
<script runat="server"
    src="/inc/modules/template-logic/safe-json.vb"></script>
<script runat="server"
    src="/inc/modules/template-logic/prepare-grid.vb"></script>
<script bsk-data-response="list"
    type="application/json">
   {
       "dealer": {
           "auto_id": <%= safeJSON( Auto_ID.Text )%>,
           "name": <%= safeJSON( DealershipName.Text )%>,
           "id": <%= safeJSON( Dealerships_ID.Text )%>,
           "manufacturers": <%= safeJSON( DealershipManufacturers.Text )%>,
           "manufacturerDealerId": <%= safeJSON( ManufacturerDealerID.Text )%>,
           "sellsCommercials": <%= safeJSON( SellsCommercials.Text )%>,
           "dateAdded": <%= safeJSON( DateAdded.Text )%>,
           "orderBy": <%= safeJSON( DealershipOrderBy.Text )%>,
           "webSiteId": <%= safeJSON( WebSiteID.Text )%>
       },
       "contact": {
           "phone": <%= safeJSON( DealershipPhone.Text )%>,
           "fax": <%= safeJSON( DealershipFax.Text )%>,
           "email": <%= safeJSON( DealershipEmail.Text )%>
       },
       "location": {
           "address1": <%= safeJSON( DealershipAddress1.Text )%>,
           "address2": <%= safeJSON( DealershipAddress2.Text )%>,
           "address3": <%= safeJSON( DealershipAddress3.Text )%>,
           "town": <%= safeJSON( DealershipTown.Text )%>,
           "county": <%= safeJSON( DealershipCounty.Text )%>,
           "postcode": <%= safeJSON( DealershipPostcode.Text )%>,
           "latitude": <%= safeJSON( Latitude.Text )%>,
           "longitude": <%= safeJSON( Longitude.Text )%>,
           "distance": <%= safeJSON( Distance.Text )%>
       },
       "maps": {
           "googleMapEmbed": <%= safeJSON( GoogleMapEmbed.Text )%>,
           "googleMapLink": <%= safeJSON( GoogleMapLink.Text )%>,
           "googleStreetViewEmbed": <%= safeJSON( GoogleStreetViewEmbed.Text )%>
       },
       "seo": {
           "metaDescription": <%= safeJSON( MetaDescription.Text )%>,
           "seoTitle": <%= safeJSON( SEOTitle.Text )%>
       },
       "finance": {
           "codeWeaversDealerSite": <%= safeJSON( CodeWeaversDealerSite.Text )%>,
           "codeWeaversDeposit": <%= safeJSON( CodeWeaversDeposit.Text )%>,
           "iVendiDeposit": <%= safeJSON( iVendiDeposit.Text )%>,
           "iVendiQuoteeUID": <%= safeJSON( iVendiQuoteeUID.Text )%>
       },
       "pinnacle": {
           "guid": <%= safeJSON( PinnacleGUID.Text )%>,
           "referenceId": <%= safeJSON( PinnacleReferenceID.Text )%>
       },
       "content": {
           "html1": <%= safeJSON( GenericHTML1.Text )%>,
           "html2": <%= safeJSON( GenericHTML2.Text )%>,
           "html3": <%= safeJSON( GenericHTML3.Text )%>,
           "html4": <%= safeJSON( GenericHTML4.Text )%>,
           "html5": <%= safeJSON( GenericHTML5.Text )%>,
           "html6": <%= safeJSON( GenericHTML6.Text )%>,
           "html7": <%= safeJSON( GenericHTML7.Text )%>,
           "html8": <%= safeJSON( GenericHTML8.Text )%>,
           "html9": <%= safeJSON( GenericHTML9.Text )%>,
           "html10": <%= safeJSON( GenericHTML10.Text )%>,
           "html11": <%= safeJSON( GenericHTML11.Text )%>,
           "html12": <%= safeJSON( GenericHTML12.Text )%>,
           "html13": <%= safeJSON( GenericHTML13.Text )%>,
           "html14": <%= safeJSON( GenericHTML14.Text )%>,
           "html15": <%= safeJSON( GenericHTML15.Text )%>
       }
   }
</script>