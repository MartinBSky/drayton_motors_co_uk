<%
' Component Type: COGTemplates/CarRepeat '
' Component Name: Default '
' Component URL: https://documentation.dev.cogplatform.co.uk/docs/1.0/components/cogtemplates/carrepeat/default/ '
%>
<asp:Literal ID="Stock_ID"
    runat="server"
    visible="false" />
<asp:Literal ID="DealerID"
    runat="server"
    visible="false" />
<asp:Literal ID="DiscountPrice"
    runat="server"
    visible="false" />
<asp:Literal ID="Price"
    runat="server"
    visible="false" />
<asp:Literal ID="Saving"
    runat="server"
    visible="false" />
<asp:Literal ID="Manufacturer"
    runat="server"
    visible="false" />
<asp:Literal ID="Model"
    runat="server"
    visible="false" />
<asp:Literal ID="Version"
    runat="server"
    visible="false" />
<asp:Literal ID="Colour"
    runat="server"
    visible="false" />
<asp:Literal ID="Mileage"
    runat="server"
    visible="false" />
<asp:Literal ID="FuelType"
    runat="server"
    visible="false" />
<asp:Literal ID="RegYear"
    runat="server"
    visible="false" />
<asp:Literal ID="RegNumber"
    runat="server"
    visible="false" />
<asp:Literal ID="RegPlate"
    runat="server"
    visible="false" />
<asp:Literal ID="Transmission"
    runat="server"
    visible="false" />
<asp:Literal ID="BodyType"
    runat="server"
    visible="false" />
<asp:Literal ID="Doors"
    runat="server"
    visible="false" />
<asp:Literal ID="Seats"
    runat="server"
    visible="false" />
<asp:Literal ID="Images_2"
    runat="server"
    visible="false" />
<asp:Literal ID="COGUsedURL"
    runat="server"
    visible="false" />
<asp:Literal ID="Options"
    runat="server"
    visible="false" />
<asp:Literal ID="MPG"
    runat="server"
    visible="false" />
<asp:Literal ID="TaxCost"
    runat="server"
    visible="false" />
<asp:Literal ID="CO2"
    runat="server"
    visible="false" />
<asp:Literal runat="server"
    ID="IsReserved"
    Visible="false" />
<asp:Literal runat="server"
    ID="IsExDemoCar"
    Visible="false" />
<asp:Literal runat="server"
    ID="ManagersSpecial"
    Visible="false" />
<asp:Literal runat="server"
    ID="FranchiseApproved"
    Visible="false" />
<asp:Literal runat="server"
    ID="IsSold"
    Visible="false" />
<asp:Literal runat="server"
    ID="IsVan"
    Visible="false" />
<asp:Literal runat="server"
    ID="VAT"
    Visible="false" />
<asp:Literal runat="server"
    ID="VideoURL"
    Visible="false" />
<asp:Image ID="Images"
    runat="server"
    Width="300"
    Visible="false" />
<asp:Image ID="Images_1"
    runat="server"
    Width="300"
    Visible="false" />
<asp:Image ID="Images_3"
    runat="server"
    Width="300"
    Visible="false" />
<asp:Image ID="Images_4"
    runat="server"
    Width="300"
    Visible="false" />
<asp:Image ID="Images_5"
    runat="server"
    Width="300"
    Visible="false" />
<asp:Image ID="Images_6"
    runat="server"
    Width="300"
    Visible="false" />
<%
Dim ImageThumb As String = ""

If Not Images.ImageUrl.Contains("noimage") Then

    Dim imageUri As New Uri(Images.ImageUrl)

   
    Dim queryParams = HttpUtility.ParseQueryString(imageUri.Query)

    
    queryParams.Remove("imgeng")
    queryParams.Set("imgeng", "/w_300/cmpr_75/")

    
    Dim uriBuilder As New UriBuilder(imageUri)
    uriBuilder.Query = queryParams.ToString()

    ImageThumb = uriBuilder.Uri.ToString()

End If
%>
<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->
<!--#include file="/inc/modules/petite/shortlist-plus/props-object.aspx" -->
<!--#include file="/inc/modules/template-logic/dynamic-sash-text.aspx" -->
<bsk-vehicle-card theme="bp"
    id="car_<%=Stock_ID.Text%>">
    <!--#include file="/inc/modules/used-list/vehicle-card-data.aspx" -->
    <bsk-vehicle-card-img-carousel>
        <!--<bsk-vehicle-card-img-count></bsk-vehicle-card-img-count>-->
        <bsk-vehicle-card-sash text="<%= dynamicSashText %>"></bsk-vehicle-card-sash>
    </bsk-vehicle-card-img-carousel>
    <bsk-vehicle-card-body>
        <bsk-shortlist-local-heart data="<%= PropObj %>"
            child-class="text-dark"></bsk-shortlist-local-heart>
        <bsk-vehicle-card-titles></bsk-vehicle-card-titles>
        <bsk-vehicle-card-pricing></bsk-vehicle-card-pricing>
        <bsk-vehicle-card-specs specs="<%= Mileage.Text %> miles | <%= FuelType.Text %> | <%= Transmission.Text %>">
        </bsk-vehicle-card-specs>
        <bsk-vehicle-card-actions></bsk-vehicle-card-actions>
    </bsk-vehicle-card-body>
</bsk-vehicle-card>