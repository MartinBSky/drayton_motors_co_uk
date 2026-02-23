<%
' Component Type: COGTemplates/CarRepeat '
' Component Name: Default '
' Component URL: https://documentation.dev.cogplatform.co.uk/docs/1.0/components/cogtemplates/carrepeat/default/ '
%>

<asp:Literal ID="Stock_ID" runat="server" visible="false" />
<asp:Literal ID="DealerID" runat="server" visible="false" />
<asp:Literal ID="DiscountPrice" runat="server" visible="false" />
<asp:Literal ID="Price" runat="server" visible="false" />
<asp:Literal ID="Saving" runat="server" visible="false" />
<asp:Literal ID="Manufacturer" runat="server" visible="false" />
<asp:Literal ID="Model" runat="server" visible="false" />
<asp:Literal ID="Version" runat="server" visible="false" />
<asp:Literal ID="Colour" runat="server" visible="false" />
<asp:Literal ID="Mileage" runat="server" visible="false" />
<asp:Literal ID="FuelType" runat="server" visible="false" />
<asp:Literal ID="RegYear" runat="server" visible="false" />
<asp:Literal ID="RegNumber" runat="server" visible="false" />
<asp:Literal ID="RegPlate" runat="server" visible="false" />
<asp:Literal ID="Transmission" runat="server" visible="false" />
<asp:Literal ID="BodyType" runat="server" visible="false" />
<asp:Literal ID="Doors" runat="server" visible="false" />
<asp:Literal ID="Seats" runat="server" visible="false" />
<asp:Literal ID="Images_2" runat="server" visible="false" />
<asp:Literal ID="COGUsedURL" runat="server" visible="false" />
<asp:Literal ID="Options" runat="server" visible="false" />
<asp:Literal ID="MPG" runat="server" visible="false" />
<asp:Literal ID="TaxCost" runat="server" visible="false" />
<asp:Literal ID="CO2" runat="server" visible="false" />
<asp:Literal runat="server" ID="IsReserved" Visible="false"/>
<asp:Literal runat="server" ID="IsExDemoCar" Visible="false"/>
<asp:Literal runat="server" ID="ManagersSpecial" Visible="false"/>
<asp:Literal runat="server" ID="FranchiseApproved" Visible="false"/>
<asp:Literal runat="server" ID="IsVan" Visible="false"/>
<asp:Literal runat="server" ID="VAT" Visible="false"/>
<asp:Literal runat="server" ID="VideoURL" Visible="false"/>
<asp:Image ID="Images" runat="server" Width="300" Visible="false" />
<%
    Dim ImageThumb = ""
    If Images.ImageUrl.Contains("noimage") Then
        ' Do nothing as no image found '
    Else
        Dim imageUri As New Uri(Images.ImageUrl)
        Dim imageUrl = imageUri.Query
        Dim newquery = HttpUtility.ParseQueryString(imageUrl)
        newquery.Set("quality", "85")
        ImageThumb = imageUri.OriginalString.Substring(0, imageUri.OriginalString.IndexOf("?")) + "?" + newquery.ToString
    End If
%>
<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->
<!--#include file="/inc/modules/petite/shortlist-plus/props-object.aspx" -->
<% Dim hf As New CogHelperFunctions %>
<% Dim hasVideo = If(VideoURL.Text <> "~", "true", "false") %>

<script bsk-data-response="list" type="application/json">
    {
        "identifiers": {
            "stockID": <%=hf.ToJson(Stock_ID.Text)%>,
            "dealerID": <%=hf.ToJson(DealerID.Text)%>,
            "manufacturer": <%=hf.ToJson(Manufacturer.Text)%>,
            "model": <%=hf.ToJson(Model.Text)%>,
            "version": <%=hf.ToJson(Version.Text)%>,
            "url": <%=hf.ToJson(dynamicPath(Session("brand"), COGUsedURL.Text))%>
        },
        "pricing": {
            "price": <%=hf.ToJson(Price.Text)%>,
            "monthly": <%=hf.ToJson(250)%>,
            "discountPrice": <%=hf.ToJson(DiscountPrice.Text)%>,
            "saving": <%=hf.ToJson(Saving.Text)%>
        },
        "registration": {
            "regYear": <%=hf.ToJson(RegYear.Text)%>,
            "regNumber": <%=hf.ToJson(RegNumber.Text)%>,
            "regPlate": <%=hf.ToJson(RegPlate.Text)%>
        },
        "body": {
            "colour": <%=hf.ToJson(Colour.Text)%>,
            "bodyType": <%=hf.ToJson(BodyType.Text)%>,
            "doors": <%=hf.ToJson(Doors.Text)%>,
            "seats": <%=hf.ToJson(Seats.Text)%>
        },
        "features": {
            "mpg": <%=hf.ToJson(MPG.Text)%>,
            "taxCost": <%=hf.ToJson(TaxCost.Text)%>,
            "co2": <%=hf.ToJson(CO2.Text)%>,
            "options": <%=hf.ToJson(Options.Text)%>,
            "mileage": <%=hf.ToJson(Mileage.Text)%>,
            "fuelType": <%=hf.ToJson(FuelType.Text)%>,
            "transmission": <%=hf.ToJson(Transmission.Text)%>
        },
        "images": {
            "imgSrc": <%= hf.ToJson(ImageThumb) %>,
            "thumb": <%= hf.ToJson(ImageThumb) %>,
            "all": <%=hf.ToJson(Images_2.Text)%>,
            "count": <%=hf.ToJson(Images_2.Text.Split(",").Count)%>
        },
        "video" : {
            "hasVideo": <%=hf.ToJson(hasVideo, False)%>
        },
        "status": {
            "isReserved": <%=hf.ToJson(IsReserved.Text)%>,
            "isExDemoCar": <%=hf.ToJson(IsExDemoCar.Text)%>,
            "managersSpecial": <%=hf.ToJson(ManagersSpecial.Text)%>,
            "franchiseApproved": <%=hf.ToJson(FranchiseApproved.Text)%>,
            "isVan": <%=hf.ToJson(IsVan.Text)%>
        }
    }
</script>
