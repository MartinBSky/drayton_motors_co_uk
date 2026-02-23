<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
    <title>Used Vehicle Details JSON</title>
</head>
<form id="form1" runat="server">


    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <COG:COGShowData_V1 ID="COGShowData_V1" runat="server" PageType="UsedCarPage" DynamicPageTitle="False" UseViewCount="True" ShowWebzation="False" ShowCodeWeaver="False" CarNotFoundPage="/car-not-found/" CarNotFoundPageAppendUsedCarQueryString="True" />
    <asp:Literal runat="server" ID="Stock_ID" visible="false" />
    <asp:Literal runat="server" ID="Auto_ID" visible="false" />
    <asp:Literal runat="server" ID="RegNumber" visible="false" />
    <asp:Literal runat="server" ID="RegYear" visible="false" />
    <asp:Literal runat="server" ID="RegPlate" visible="false" />
    <asp:Literal runat="server" ID="Manufacturer" visible="false" />
    <asp:Literal runat="server" ID="Model" visible="false" />
    <asp:Literal runat="server" ID="Version" visible="false" />
    <asp:Literal runat="server" ID="Doors" visible="false" />
    <asp:Literal runat="server" ID="BodyType" visible="false" />
    <asp:Literal runat="server" ID="DiscountPrice" visible="false" />
    <asp:Literal runat="server" ID="Price" visible="false" />
    <asp:Literal runat="server" ID="DealerID" visible="false" />
    <asp:Literal runat="server" ID="DealershipName" visible="false" />
    <asp:Literal runat="server" ID="Colour" visible="false" />
    <asp:Literal runat="server" ID="Mileage" visible="false" />
    <asp:Literal runat="server" ID="FuelType" visible="false" />
    <asp:Literal runat="server" ID="Transmission" visible="false" />
    <asp:Literal runat="server" ID="Options" visible="false" />
    <asp:Literal runat="server" ID="Notes" visible="false" />
    <asp:Literal runat="server" ID="CO2" visible="false" />
    <asp:Literal runat="server" ID="MPG" visible="false" />
    <asp:Literal runat="server" ID="TaxCost" visible="false" />
    <asp:Literal runat="server" ID="Vat" visible="false" />
    <asp:Literal runat="server" ID="IsNewCar" visible="false" />
    <asp:Literal runat="server" ID="POA" Visible="false" />
    <asp:Literal runat="server" ID="DateAdded" Visible="false" />
    <asp:Literal runat="server" ID="LastModifiedDate" Visible="false" />
    <asp:Literal runat="server" ID="DaysInStock" Visible="false" />
    <asp:Literal runat="server" ID="Acceleration0To60" visible="false"/>
    <asp:Literal runat="server" ID="BHP" visible="false"/>
    <asp:Literal runat="server" ID="Torque" visible="false"/>
    <asp:Literal runat="server" ID="MaxSpeedMPH" visible="false"/>
    <asp:Literal runat="server" ID="Aspiration" visible="false"/>
    <asp:Literal runat="server" ID="DriveAxle" visible="false"/>
    <asp:Literal runat="server" ID="EngineSize" visible="false"/>
    <asp:Literal runat="server" ID="UrbanMPG" visible="false"/>
    <asp:Literal runat="server" ID="ExtraUrbanMPG" visible="false"/>
    <asp:Literal runat="server" ID="HeightMM" visible="false"/>
    <asp:Literal runat="server" ID="LengthMM" visible="false"/>
    <asp:Literal runat="server" ID="WidthMM" visible="false"/>
    <asp:Literal runat="server" ID="KerbWeight" visible="false"/>
    <asp:Literal runat="server" ID="GrossWeight" visible="false"/>
    <asp:Literal runat="server" ID="MarketSegment" visible="false"/>
    <asp:Literal runat="server" ID="Bore" visible="false"/>
    <asp:Literal runat="server" ID="Stroke" visible="false"/>
    <asp:Literal runat="server" ID="Cylinders" visible="false"/>
    <asp:Literal runat="server" ID="FuelDelivery" visible="false"/>
    <asp:Literal runat="server" ID="DriveType" visible="false"/>
    <asp:Literal runat="server" ID="EngineLocation" visible="false"/>
    <asp:Literal runat="server" ID="ForwardGears" visible="false"/>
    <asp:Literal runat="server" ID="Seats" visible="false"/>
    <asp:Literal runat="server" ID="ValvesPerCylinder" visible="false"/>
    <asp:Literal runat="server" ID="TaxBand" visible="false"/>
    <asp:Literal runat="server" ID="IsSold" visible="false"/>
    <asp:Literal runat="server" ID="IsReserved" visible="false"/>
    <asp:Literal runat="server" ID="IsExDemoCar" visible="false"/>
    <asp:Literal runat="server" ID="VideoURL" visible="false"/>
    <asp:Literal runat="server" ID="ManagersSpecial"  Visible="false"/>
    <asp:Literal runat="server" ID="FranchiseApproved" Visible="false"/>
    <asp:Literal runat="server" ID="COGUsedURL" Visible="false"/>
    <asp:Literal runat="server" ID="InsuranceGroup" Visible="false"/>
    <asp:Literal runat="server" ID="ColourGroup" Visible="false"/>
    <asp:Image ID="Images" runat="server" Width="300" visible="false" />
    <asp:Literal runat="server" ID="Images_51" Visible="false" />

    <% Dim hf As New CogHelperFunctions %>
    <%
    'Vehicle Image Count'
    Dim imageCount As Integer = Images_51.Text.Split(",").Count
    'Image Count array to be used in gallery loop'
    Dim imagePath As String() = Images_51.Text.Split({","}, StringSplitOptions.RemoveEmptyEntries)
    %>

    <%
    'Page template passed to dataLayer'
    Dim pageTemplate as String = "Group"
    %>

<script bsk-data-response="details" type="application/json">
        {
            "identifiers": {
                "stockID": <%= hf.ToJson(Stock_ID.Text) %>,
                "autoID": <%= hf.ToJson(Auto_ID.Text) %>,
                "dealerID": <%= hf.ToJson(DealerID.Text) %>,
                "manufacturer": <%= hf.ToJson(Manufacturer.Text) %>,
                "model": <%= hf.ToJson(Model.Text) %>,
                "version": <%= hf.ToJson(Version.Text) %>,
                "url": <%= hf.ToJson(dynamicPath(Session("brand"), COGUsedURL.Text)) %>
            },
            "pricing": {
                "price": <%= hf.ToJson(Price.Text) %>,
                "discountPrice": <%= hf.ToJson(DiscountPrice.Text) %>,
                "vatIncluded": <%= hf.ToJson(Vat.Text) %>,
                "poa": <%= hf.ToJson(POA.Text) %>
            },
            "registration": {
                "regYear": <%= hf.ToJson(RegYear.Text) %>,
                "regNumber": <%= hf.ToJson(RegNumber.Text) %>,
                "regPlate": <%= hf.ToJson(RegPlate.Text) %>
            },
            "body": {
                "colour": <%= hf.ToJson(Colour.Text) %>,
                "bodyType": <%= hf.ToJson(BodyType.Text) %>,
                "doors": <%= hf.ToJson(Doors.Text) %>,
                "seats": <%= hf.ToJson(Seats.Text) %>
            },
            "features": {
                "mpg": <%= hf.ToJson(MPG.Text) %>,
                "taxCost": <%= hf.ToJson(TaxCost.Text) %>,
                "co2": <%= hf.ToJson(CO2.Text) %>,
                "options": <%= hf.ToJson(Options.Text) %>,
                "mileage": <%= hf.ToJson(Mileage.Text) %>,
                "fuelType": <%= hf.ToJson(FuelType.Text) %>,
                "transmission": <%= hf.ToJson(Transmission.Text) %>,
                "bhp": <%= hf.ToJson(BHP.Text) %>,
                "acceleration0To60": <%= hf.ToJson(Acceleration0To60.Text) %>,
                "maxSpeedMPH": <%= hf.ToJson(MaxSpeedMPH.Text) %>
            },
            "images": {
                "imgSrc": <%= hf.ToJson(ImageThumb) %>,
                "all": <%= hf.ToJson(Images_51.Text) %>,
                "count": <%= hf.ToJson(Images_51.Text.Split(",").Count) %>
            },
            "video": {
                "hasVideo": <%= hf.ToJson(VideoURL.Text <> "~", False) %>,
                "videoURL": <%= hf.ToJson(VideoURL.Text) %>
            },
            "status": {
                "isReserved": <%= hf.ToJson(IsReserved.Text) %>,
                "isExDemoCar": <%= hf.ToJson(IsExDemoCar.Text) %>,
                "managersSpecial": <%= hf.ToJson(ManagersSpecial.Text) %>,
                "franchiseApproved": <%= hf.ToJson(FranchiseApproved.Text) %>,
                "isVan": <%= hf.ToJson(IsVan.Text) %>,
                "isSold": <%= hf.ToJson(IsSold.Text) %>
            }
        }
    </script>

</form>
</html>
