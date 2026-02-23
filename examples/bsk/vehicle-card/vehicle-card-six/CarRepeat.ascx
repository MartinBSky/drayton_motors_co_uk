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
<%
    Dim ImageThumb = ""
    If Images.ImageUrl.Contains("noimage") Then
        ' Do nothing as no image found '
    Else
        Dim imageUri As New Uri(Images.ImageUrl)
        Dim imageUrl = imageUri.Query
        Dim newquery = HttpUtility.ParseQueryString(imageUrl)
        newquery.Set("quality", "1")
        ImageThumb = imageUri.OriginalString.Substring(0, imageUri.OriginalString.IndexOf("?")) + "?" + newquery.ToString
    End If
%>
<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->
<!--#include file="/inc/modules/petite/shortlist-plus/props-object.aspx" -->
<bsk-vehicle-card theme="bp"
    id="car_<%=Stock_ID.Text%>">
    <bsk-vehicle-card-img img-src="<%=ImageThumb %>"
        url="<%= dynamicPath(Session("brand"), COGUsedURL.Text) %>"
        regyear="<%=RegYear.Text %>"
        manufacturer="<%=Manufacturer.Text%>"
        model="<%=Model.Text%>"
        version="<%=Version.Text %>"
        price="<%=Price.Text %>"
        stockid="<%=Stock_ID.Text%>"
        index="<%# DataBinder.Eval(Container, "ItemIndex") + 1 %>">
        <bsk-vehicle-card-img-count img-count="<%= Images_2.Text.Split(",").Count %>"
            has-video="<%= If(VideoURL.Text <> "~", "true", "false") %>"></bsk-vehicle-card-img-count>
        <bsk-vehicle-card-sash text="reserved"></bsk-vehicle-card-sash>
    </bsk-vehicle-card-img>
    <bsk-vehicle-card-body>
        <bsk-shortlist-local-heart data="<%= PropObj %>"
            child-class="text-dark"></bsk-shortlist-local-heart>
        <bsk-vehicle-card-titles manufacturer="<%=Manufacturer.Text%>"
            model="<%=Model.Text%>"
            version="<%=Version.Text %>">
        </bsk-vehicle-card-titles>
        <bsk-vehicle-card-pricing is="was-now-save"
            price="<%=Price.Text %>"
            monthly="250"
            was="3000"
            now="4000"
            save="1000">
        </bsk-vehicle-card-pricing>
        <bsk-vehicle-card-specs specs="<%= Mileage.Text %> miles | <%= FuelType.Text %> | <%= Transmission.Text %> | <%=BodyType.Text%>"
            icons="fas fa-tachometer-alt | fas fa-gas-pump | fas fa-cogs | fas fa-cogs">
        </bsk-vehicle-card-specs>
        <bsk-vehicle-card-actions is="stretched"
            url="<%= dynamicPath(Session("brand"), COGUsedURL.Text) %>"
            regyear="<%=RegYear.Text %>"
            manufacturer="<%=Manufacturer.Text%>"
            model="<%=Model.Text%>"
            version="<%=Version.Text %>"
            price="<%=Price.Text %>"
            monthly="250"
            stockid="<%=Stock_ID.Text%>"
            index="<%# DataBinder.Eval(Container, "ItemIndex") + 1 %>">
        </bsk-vehicle-card-actions>
    </bsk-vehicle-card-body>
</bsk-vehicle-card>