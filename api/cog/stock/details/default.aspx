<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<!doctype html>
<html lang="en" class="no-js">
<head runat="server">
    <title>Stock Details</title>
</head>
<form id="form1" runat="server">
  <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
  <COG:COGShowData_V1 ID="COGShowData_V1" runat="server" PageType="UsedCarPage" DynamicPageTitle="False" UseViewCount="True" ShowWebzation="False" ShowCodeWeaver="False" CarNotFoundPage="/car-not-found/" CarNotFoundPageAppendUsedCarQueryString="True" />
  <asp:Literal ID="Acceleration0To60" runat="server" visible="false" />
  <asp:Literal ID="Aspiration" runat="server" visible="false" />
  <asp:Literal ID="Auto_ID" runat="server" visible="false" />
  <asp:Literal ID="AvailableFromDate" runat="server" visible="false" />
  <asp:Literal ID="AvailableToDate" runat="server" visible="false" />
  <asp:Literal ID="AxleConfiguration" runat="server" visible="false" />
  <asp:Literal ID="Axles" runat="server" visible="false" />
  <asp:Literal ID="BatteryCapacity" runat="server" visible="false" />
  <asp:Literal ID="BatteryCapacityUsable" runat="server" visible="false" />
  <asp:Literal ID="BatteryChargeSpeed" runat="server" visible="false" />
  <asp:Literal ID="BatteryChargeTime" runat="server" visible="false" />
  <asp:Literal ID="BatteryChargeTimeQuick" runat="server" visible="false" />
  <asp:Literal ID="BatteryChargeTimeRapid" runat="server" visible="false" />
  <asp:Literal ID="BatteryChargeTimeSuper" runat="server" visible="false" />
  <asp:Literal ID="BatteryOwnership" runat="server" visible="false" />
  <asp:Literal ID="BatteryRange" runat="server" visible="false" />
  <asp:Literal ID="BatteryStateOfHealth" runat="server" visible="false" />
  <asp:Literal ID="BedroomLayout" runat="server" visible="false" />
  <asp:Literal ID="Berth" runat="server" visible="false" />
  <asp:Literal ID="BHP" runat="server" visible="false" />
  <asp:Literal ID="BodyCategory" runat="server" visible="false" />
  <asp:Literal ID="BodySubCategory" runat="server" visible="false" />
  <asp:Literal ID="BodyType" runat="server" visible="false" />
  <asp:Literal ID="Bore" runat="server" visible="false" />
  <asp:Literal ID="CabType" runat="server" visible="false" />
  <asp:Literal ID="CapCode" runat="server" visible="false" />
  <asp:Literal ID="CapCodeLong" runat="server" visible="false" />
  <asp:Literal ID="ChassisMake" runat="server" visible="false" />
  <asp:Literal ID="City" runat="server" visible="false" />
  <asp:Literal ID="Co2" runat="server" visible="false" />
  <asp:Literal ID="WLTPCo2" runat="server" visible="false" />
  <asp:Literal ID="CogCastID" runat="server" visible="false" />
  <asp:Literal ID="CogCastReservedBy" runat="server" visible="false" />
  <asp:Literal ID="CogCastReservedTill" runat="server" visible="false" />
  <asp:Literal ID="Colour" runat="server" visible="false" />
  <asp:Literal ID="ColourGroup" runat="server" visible="false" />
  <asp:Literal ID="Cylinders" runat="server" visible="false" />
  <asp:Literal ID="DataSource" runat="server" visible="false" />
  <asp:Literal ID="DateAdded" runat="server" visible="false" />
  <asp:Literal ID="DaysInStock" runat="server" visible="false" />
  <asp:Literal ID="DealerID" runat="server" visible="false" />
  <asp:Literal ID="DealerStockId" runat="server" visible="false" />
  <asp:Literal ID="DefleetedAA" runat="server" visible="false" />
  <asp:Literal ID="DeletedDate" runat="server" visible="false" />
  <asp:Literal ID="DeliveryMileage" runat="server" visible="false" />
  <asp:Literal ID="DiscountPrice" runat="server" visible="false" />
  <asp:Literal ID="Distance" runat="server" visible="false" />
  <asp:Literal ID="Doors" runat="server" visible="false" />
  <asp:Literal ID="DriveAxle" runat="server" visible="false" />
  <asp:Literal ID="DriveType" runat="server" visible="false" />
  <asp:Literal ID="EditedInAdmin" runat="server" visible="false" />
  <asp:Literal ID="EmissionsClass" runat="server" visible="false" />
  <asp:Literal ID="Enabled" runat="server" visible="false" />
  <asp:Literal ID="EndLayout" runat="server" visible="false" />
  <asp:Literal ID="EngineLocation" runat="server" visible="false" />
  <asp:Literal ID="EngineSize" runat="server" visible="false" />
  <asp:Literal ID="EngineSizeLtr" runat="server" visible="false" />
  <asp:Literal ID="EuroEmissions" runat="server" visible="false" />
  <asp:Literal ID="ExBusinessUse" runat="server" visible="false" />
  <asp:Literal ID="ExMotability" runat="server" visible="false" />
  <asp:Literal ID="ExportToAutoTrader" runat="server" visible="false" />
  <asp:Literal ID="ExportToMotors" runat="server" visible="false" />
  <asp:Literal ID="ExportToNetworkQ" runat="server" visible="false" />
  <asp:Literal ID="FinanceFiguresLastUpdated" runat="server" visible="false" />
  <asp:Literal ID="FinanceLowRegularPayment" runat="server" visible="false" />
  <asp:Literal ID="FinanceOffer1" runat="server" visible="false" />
  <asp:Literal ID="FinanceOffer2" runat="server" visible="false" />
  <asp:Literal ID="FinanceOffer3" runat="server" visible="false" />
  <asp:Literal ID="FordVariant" runat="server" visible="false" />
  <asp:Literal ID="ForwardGears" runat="server" visible="false" />
  <asp:Literal ID="FranchiseApproved" runat="server" visible="false" />
  <asp:Literal ID="FuelDelivery" runat="server" visible="false" />
  <asp:Literal ID="FuelType" runat="server" visible="false" />
  <asp:Literal ID="FullServiceHistory" runat="server" visible="false" />
  <asp:Literal ID="GlassCode" runat="server" visible="false" />
  <asp:Literal ID="GrossWeight" runat="server" visible="false" />
  <asp:Literal ID="HasCAPData" runat="server" visible="false" />
  <asp:Literal ID="HasExtendedData" runat="server" visible="false" />
  <asp:Literal ID="HasFinance" runat="server" visible="false" />
  <asp:Literal ID="HasGlassData" runat="server" visible="false" />
  <asp:Literal ID="HasOffer" runat="server" visible="false" />
  <asp:Literal ID="HeightMM" runat="server" visible="false" />
  <asp:Literal ID="HPRate" runat="server" visible="false" />
  <asp:Literal ID="Images" runat="server" visible="false" />
  <asp:Literal ID="InsuranceGroup" runat="server" visible="false" />
  <asp:Literal ID="InteriorColour" runat="server" visible="false" />
  <asp:Literal ID="InteriorTrim" runat="server" visible="false" />
  <asp:Literal ID="IsCommercial" runat="server" visible="false" />
  <asp:Literal ID="IsDemo" runat="server" visible="false" />
  <asp:Literal ID="IsExDemoCar" runat="server" visible="false" />
  <asp:Literal ID="IsFleet" runat="server" visible="false" />
  <asp:Literal ID="IsNewCar" runat="server" visible="false" />
  <asp:Literal ID="IsReserved" runat="server" visible="false" />
  <asp:Literal ID="IsSold" runat="server" visible="false" />
  <asp:Literal ID="IsVan" runat="server" visible="false" />
  <asp:Literal ID="iVendiFacilityType" runat="server" visible="false" />
  <asp:Literal ID="iVendiLowestRegularDeposit" runat="server" visible="false" />
  <asp:Literal ID="iVendiLowestRegularPaymentDeposit" runat="server" visible="false" />
  <asp:Literal ID="iVendiProductName" runat="server" visible="false" />
  <asp:Literal ID="KerbWeight" runat="server" visible="false" />
  <asp:Literal ID="Keyword" runat="server" visible="false" />
  <asp:Literal ID="LastModifiedDate" runat="server" visible="false" />
  <asp:Literal ID="Latitude" runat="server" visible="false" />
  <asp:Literal ID="LengthMM" runat="server" visible="false" />
  <asp:Literal ID="LoadVolume" runat="server" visible="false" />
  <asp:Literal ID="Longitude" runat="server" visible="false" />
  <asp:Literal ID="LPCommission" runat="server" visible="false" />
  <asp:Literal ID="LuggageCapacityMax" runat="server" visible="false" />
  <asp:Literal ID="LuggageCapacityMin" runat="server" visible="false" />
  <asp:Literal ID="ManagersSpecial" runat="server" visible="false" />
  <asp:Literal ID="Manufacturer" runat="server" visible="false" />
  <asp:Literal ID="MarketSegment" runat="server" visible="false" />
  <asp:Literal ID="MaxSpeedMPH" runat="server" visible="false" />
  <asp:Literal ID="Mileage" runat="server" visible="false" />
  <asp:Literal ID="Model" runat="server" visible="false" />
  <asp:Literal ID="ModelRangeCode" runat="server" visible="false" />
  <asp:Literal ID="ModelVariantDescription" runat="server" visible="false" />
  <asp:Literal ID="MOTExpiryDate" runat="server" visible="false" />
  <asp:Literal ID="MPG" runat="server" visible="false" />
  <asp:Literal ID="UrbanMPG" runat="server" visible="false" />
  <asp:Literal ID="ExtraUrbanMPG" runat="server" visible="false" />
  <asp:Literal ID="WLTPMPGCombined" runat="server" visible="false" />
  <asp:Literal ID="WLTPMPGExtraHigh" runat="server" visible="false" />
  <asp:Literal ID="WLTPMPGHigh" runat="server" visible="false" />
  <asp:Literal ID="WLTPMPGMedium" runat="server" visible="false" />
  <asp:Literal ID="WLTPMPGLow" runat="server" visible="false" />
  <asp:Literal ID="WLTPECMileskWhCombined" runat="server" visible="false" />
  <asp:Literal ID="NCAPRating" runat="server" visible="false" />
  <asp:Literal ID="NessFinance" runat="server" visible="false" />
  <asp:Literal ID="Notes" runat="server" visible="false" />
  <asp:Literal ID="OfferBodyText" runat="server" visible="false" />
  <asp:Literal ID="OfferDateRangeText" runat="server" visible="false" />
  <asp:Literal ID="OfferID" runat="server" visible="false" />
  <asp:Literal ID="OfferTitleText" runat="server" visible="false" />
  <asp:Literal ID="Options" runat="server" visible="false" />
  <asp:Literal ID="OrigStockID" runat="server" visible="false" />
  <asp:Literal ID="PaintType" runat="server" visible="false" />
  <asp:Literal ID="Payload" runat="server" visible="false" />
  <asp:Literal ID="PCPCommission" runat="server" visible="false" />
  <asp:Literal ID="POA" runat="server" visible="false" />
  <asp:Literal ID="PreviousOwners" runat="server" visible="false" />
  <asp:Literal ID="PreviousUsage" runat="server" visible="false" />
  <asp:Literal ID="Price" runat="server" visible="false" />
  <asp:Literal ID="PromotedFeatures" runat="server" visible="false" />
  <asp:Literal ID="RecordDate" runat="server" visible="false" />
  <asp:Literal ID="RegDate" runat="server" visible="false" />
  <asp:Literal ID="RegNumber" runat="server" visible="false" />
  <asp:Literal ID="RegPlate" runat="server" visible="false" />
  <asp:Literal ID="RegYear" runat="server" visible="false" />
  <asp:Literal ID="ReservationSource" runat="server" visible="false" />
  <asp:Literal ID="ReservedDate" runat="server" visible="false" />
  <asp:Literal ID="RPM" runat="server" visible="false" />
  <asp:Literal ID="Seats" runat="server" visible="false" />
  <asp:Literal ID="SoldSource" runat="server" visible="false" />
  <asp:Literal ID="StandInValue" runat="server" visible="false" />
  <asp:Literal ID="Stock_ID" runat="server" visible="false" />
  <asp:Literal ID="Stroke" runat="server" visible="false" />
  <asp:Literal ID="TaxBand" runat="server" visible="false" />
  <asp:Literal ID="TaxCost" runat="server" visible="false" />
  <asp:Literal ID="Torque" runat="server" visible="false" />
  <asp:Literal ID="TradePrice" runat="server" visible="false" />
  <asp:Literal ID="Transmission" runat="server" visible="false" />
  <asp:Literal ID="Trim" runat="server" visible="false" />
  <asp:Literal ID="ULEZCompliant" runat="server" visible="false" />
  <asp:Literal ID="UsedCarDetailsPageLink" runat="server" visible="false" />
  <asp:Literal ID="ValvesPerCylinder" runat="server" visible="false" />
  <asp:Literal ID="VariantCode" runat="server" visible="false" />
  <asp:Literal ID="VAT" runat="server" visible="false" />
  <asp:Literal ID="VehicleAge" runat="server" visible="false" />
  <asp:Literal ID="VehicleType" runat="server" visible="false" />
  <asp:Literal ID="Version" runat="server" visible="false" />
  <asp:Literal ID="VideoShareLink" runat="server" visible="false" />
  <asp:Literal ID="VideoURL" runat="server" visible="false" />
  <asp:Literal ID="ViewCount" runat="server" visible="false" />
  <asp:Literal ID="VIN" runat="server" visible="false" />
  <asp:Literal ID="WidthMM" runat="server" visible="false" />



  <script runat="server" src="/inc/modules/template-logic/safe-json.vb"></script>

<script bsk-data-response="details" type="application/json">
    {
        "identifiers": {
            "stockID": <%=safeJSON( Stock_ID.Text)%>,
            "dealerID": <%=safeJSON( DealerID.Text)%>,
            "auto_ID": <%=safeJSON( Auto_ID.Text)%>,
            "origStockID": <%=safeJSON( OrigStockID.Text)%>,
            "cogCastID": <%=safeJSON( CogCastID.Text)%>,
            "dealerStockId": <%=safeJSON( DealerStockId.Text)%>,
            "vin": <%=safeJSON( VIN.Text)%>,
            "capCode": <%=safeJSON( CapCode.Text)%>,
            "capCodeLong": <%=safeJSON( CapCodeLong.Text)%>,
            "glassCode": <%=safeJSON( GlassCode.Text)%>
        },
        "vehicle": {
            "manufacturer": <%=safeJSON( Manufacturer.Text)%>,
            "model": <%=safeJSON( Model.Text)%>,
            "version": <%=safeJSON( Version.Text)%>,
            "trim": <%=safeJSON( Trim.Text)%>,
            "variant": <%=safeJSON( FordVariant.Text)%>,
            "variantCode": <%=safeJSON( VariantCode.Text)%>,
            "modelRangeCode": <%=safeJSON( ModelRangeCode.Text)%>,
            "modelVariantDescription": <%=safeJSON( ModelVariantDescription.Text)%>
        },
        "pricing": {
            "price": <%=safeJSON( Price.Text)%>,
            "discountPrice": <%=safeJSON( DiscountPrice.Text)%>,
            "tradePrice": <%=safeJSON( TradePrice.Text)%>,
            "standInValue": <%=safeJSON( StandInValue.Text)%>,
            "poa": <%=safeJSON( POA.Text)%>,
            "vat": <%=safeJSON( VAT.Text)%>
        },
        "finance": {
            "hasFinance": <%=safeJSON( HasFinance.Text)%>,
            "financeLowRegularPayment": <%=safeJSON( FinanceLowRegularPayment.Text)%>,
            "financeOffer1": <%=safeJSON( FinanceOffer1.Text)%>,
            "financeOffer2": <%=safeJSON( FinanceOffer2.Text)%>,
            "financeOffer3": <%=safeJSON( FinanceOffer3.Text)%>,
            "nessFinance": <%=safeJSON( NessFinance.Text)%>,
            "financeFiguresLastUpdated": <%=safeJSON( FinanceFiguresLastUpdated.Text)%>,
            "hpRate": <%=safeJSON( HPRate.Text)%>,
            "lpCommission": <%=safeJSON( LPCommission.Text)%>,
            "pcpCommission": <%=safeJSON( PCPCommission.Text)%>,
            "iVendiFacilityType": <%=safeJSON( iVendiFacilityType.Text)%>,
            "iVendiLowestRegularDeposit": <%=safeJSON( iVendiLowestRegularDeposit.Text)%>,
            "iVendiLowestRegularPaymentDeposit": <%=safeJSON( iVendiLowestRegularPaymentDeposit.Text)%>,
            "iVendiProductName": <%=safeJSON( iVendiProductName.Text)%>
        },
        "registration": {
            "regNumber": <%=safeJSON( RegNumber.Text)%>,
            "regPlate": <%=safeJSON( RegPlate.Text)%>,
            "regYear": <%=safeJSON( RegYear.Text)%>,
            "regDate": <%=safeJSON( RegDate.Text)%>
        },
        "body": {
            "bodyType": <%=safeJSON( BodyType.Text)%>,
            "bodyCategory": <%=safeJSON( BodyCategory.Text)%>,
            "bodySubCategory": <%=safeJSON( BodySubCategory.Text)%>,
            "doors": <%=safeJSON( Doors.Text)%>,
            "seats": <%=safeJSON( Seats.Text)%>,
            "colour": <%=safeJSON( Colour.Text)%>,
            "colourGroup": <%=safeJSON( ColourGroup.Text)%>,
            "interiorColour": <%=safeJSON( InteriorColour.Text)%>,
            "interiorTrim": <%=safeJSON( InteriorTrim.Text)%>,
            "paintType": <%=safeJSON( PaintType.Text)%>,
            "heightMM": <%=safeJSON( HeightMM.Text)%>,
            "widthMM": <%=safeJSON( WidthMM.Text)%>,
            "lengthMM": <%=safeJSON( LengthMM.Text)%>
        },
        "engine": {
            "engineSize": <%=safeJSON( EngineSize.Text)%>,
            "engineSizeLtr": <%=safeJSON( EngineSizeLtr.Text)%>,
            "engineLocation": <%=safeJSON( EngineLocation.Text)%>,
            "fuelType": <%=safeJSON( FuelType.Text)%>,
            "fuelDelivery": <%=safeJSON( FuelDelivery.Text)%>,
            "transmission": <%=safeJSON( Transmission.Text)%>,
            "cylinders": <%=safeJSON( Cylinders.Text)%>,
            "valvesPerCylinder": <%=safeJSON( ValvesPerCylinder.Text)%>,
            "aspiration": <%=safeJSON( Aspiration.Text)%>,
            "driveType": <%=safeJSON( DriveType.Text)%>,
            "driveAxle": <%=safeJSON( DriveAxle.Text)%>,
            "forwardGears": <%=safeJSON( ForwardGears.Text)%>,
            "bhp": <%=safeJSON( BHP.Text)%>,
            "bore": <%=safeJSON( Bore.Text)%>,
            "stroke": <%=safeJSON( Stroke.Text)%>,
            "torque": <%=safeJSON( Torque.Text)%>,
            "rpm": <%=safeJSON( RPM.Text)%>
        },
        "performance": {
            "acceleration0To60": <%=safeJSON( Acceleration0To60.Text)%>,
            "maxSpeedMPH": <%=safeJSON( MaxSpeedMPH.Text)%>,
            "mpg": <%=safeJSON( MPG.Text)%>,
            "urbanMPG": <%=safeJSON( UrbanMPG.Text)%>,
            "extraUrbanMPG": <%=safeJSON( ExtraUrbanMPG.Text)%>,
            "wltpMPGCombined": <%=safeJSON( WLTPMPGCombined.Text)%>,
            "wltpMPGExtraHigh": <%=safeJSON( WLTPMPGExtraHigh.Text)%>,
            "wltpMPGHigh": <%=safeJSON( WLTPMPGHigh.Text)%>,
            "wltpMPGMedium": <%=safeJSON( WLTPMPGMedium.Text)%>,
            "wltpMPGLow": <%=safeJSON( WLTPMPGLow.Text)%>,
            "wltpECMileskWhCombined": <%=safeJSON( WLTPECMileskWhCombined.Text)%>,
            "co2": <%=safeJSON( Co2.Text)%>,
            "wltpCo2": <%=safeJSON( WLTPCo2.Text)%>,
            "taxBand": <%=safeJSON( TaxBand.Text)%>,
            "taxCost": <%=safeJSON( TaxCost.Text)%>,
            "euroEmissions": <%=safeJSON( EuroEmissions.Text)%>,
            "ncapRating": <%=safeJSON( NCAPRating.Text)%>,
            "ulezCompliant": <%=safeJSON( ULEZCompliant.Text)%>
        },
        "electric": {
            "batteryCapacity": <%=safeJSON( BatteryCapacity.Text)%>,
            "batteryCapacityUsable": <%=safeJSON( BatteryCapacityUsable.Text)%>,
            "batteryChargeSpeed": <%=safeJSON( BatteryChargeSpeed.Text)%>,
            "batteryChargeTime": <%=safeJSON( BatteryChargeTime.Text)%>,
            "batteryChargeTimeQuick": <%=safeJSON( BatteryChargeTimeQuick.Text)%>,
            "batteryChargeTimeRapid": <%=safeJSON( BatteryChargeTimeRapid.Text)%>,
            "batteryChargeTimeSuper": <%=safeJSON( BatteryChargeTimeSuper.Text)%>,
            "batteryOwnership": <%=safeJSON( BatteryOwnership.Text)%>,
            "batteryRange": <%=safeJSON( BatteryRange.Text)%>,
            "batteryStateOfHealth": <%=safeJSON( BatteryStateOfHealth.Text)%>
        },
        "commercial": {
            "isCommercial": <%=safeJSON( IsCommercial.Text)%>,
            "isVan": <%=safeJSON( IsVan.Text)%>,
            "grossWeight": <%=safeJSON( GrossWeight.Text)%>,
            "kerbWeight": <%=safeJSON( KerbWeight.Text)%>,
            "payload": <%=safeJSON( Payload.Text)%>,
            "loadVolume": <%=safeJSON( LoadVolume.Text)%>,
            "cabType": <%=safeJSON( CabType.Text)%>,
            "axleConfiguration": <%=safeJSON( AxleConfiguration.Text)%>,
            "axles": <%=safeJSON( Axles.Text)%>,
            "chassisMake": <%=safeJSON( ChassisMake.Text)%>,
            "emissionsClass": <%=safeJSON( EmissionsClass.Text)%>
        },
        "leisure": {
            "bedroomLayout": <%=safeJSON( BedroomLayout.Text)%>,
            "berth": <%=safeJSON( Berth.Text)%>,
            "endLayout": <%=safeJSON( EndLayout.Text)%>
        },
        "features": {
            "options": <%=safeJSON( Options.Text)%>,
            "luggageCapacityMax": <%=safeJSON( LuggageCapacityMax.Text)%>,
            "luggageCapacityMin": <%=safeJSON( LuggageCapacityMin.Text)%>,
            "promotedFeatures": <%=safeJSON( PromotedFeatures.Text)%>,
            "insuranceGroup": <%=safeJSON( InsuranceGroup.Text)%>
        },
        "history": {
            "mileage": <%=safeJSON( Mileage.Text)%>,
            "deliveryMileage": <%=safeJSON( DeliveryMileage.Text)%>,
            "previousOwners": <%=safeJSON( PreviousOwners.Text)%>,
            "vehicleAge": <%=safeJSON( VehicleAge.Text)%>,
            "daysInStock": <%=safeJSON( DaysInStock.Text)%>,
            "dateAdded": <%=safeJSON( DateAdded.Text)%>,
            "lastModifiedDate": <%=safeJSON( LastModifiedDate.Text)%>,
            "recordDate": <%=safeJSON( RecordDate.Text)%>,
            "deletedDate": <%=safeJSON( DeletedDate.Text)%>,
            "fullServiceHistory": <%=safeJSON( FullServiceHistory.Text)%>,
            "motExpiryDate": <%=safeJSON( MOTExpiryDate.Text)%>,
            "previousUsage": <%=safeJSON( PreviousUsage.Text)%>,
            "exBusinessUse": <%=safeJSON( ExBusinessUse.Text)%>,
            "exMotability": <%=safeJSON( ExMotability.Text)%>,
            "defleetedAA": <%=safeJSON( DefleetedAA.Text)%>
        },
        "media": {
            "images": <%=safeJSON( Images.Text)%>,
            "videoURL": <%=safeJSON( VideoURL.Text)%>,
            "videoShareLink": <%=safeJSON( VideoShareLink.Text)%>
        },
        "location": {
            "city": <%=safeJSON( City.Text)%>,
            "latitude": <%=safeJSON( Latitude.Text)%>,
            "longitude": <%=safeJSON( Longitude.Text)%>,
            "distance": <%=safeJSON( Distance.Text)%>
        },
        "status": {
            "isReserved": <%=safeJSON( IsReserved.Text)%>,
            "isExDemoCar": <%=safeJSON( IsExDemoCar.Text)%>,
            "isDemo": <%=safeJSON( IsDemo.Text)%>,
            "isNewCar": <%=safeJSON( IsNewCar.Text)%>,
            "isFleet": <%=safeJSON( IsFleet.Text)%>,
            "isSold": <%=safeJSON( IsSold.Text)%>,
            "managersSpecial": <%=safeJSON( ManagersSpecial.Text)%>,
            "franchiseApproved": <%=safeJSON( FranchiseApproved.Text)%>,
            "availableFromDate": <%=safeJSON( AvailableFromDate.Text)%>,
            "availableToDate": <%=safeJSON( AvailableToDate.Text)%>,
            "reservedDate": <%=safeJSON( ReservedDate.Text)%>,
            "reservationSource": <%=safeJSON( ReservationSource.Text)%>,
            "soldSource": <%=safeJSON( SoldSource.Text)%>,
            "cogCastReservedBy": <%=safeJSON( CogCastReservedBy.Text)%>,
            "cogCastReservedTill": <%=safeJSON( CogCastReservedTill.Text)%>,
            "enabled": <%=safeJSON( Enabled.Text)%>,
            "viewCount": <%=safeJSON( ViewCount.Text)%>
        },
        "offers": {
            "hasOffer": <%=safeJSON( HasOffer.Text)%>,
            "offerID": <%=safeJSON( OfferID.Text)%>,
            "offerTitleText": <%=safeJSON( OfferTitleText.Text)%>,
            "offerBodyText": <%=safeJSON( OfferBodyText.Text)%>,
            "offerDateRangeText": <%=safeJSON( OfferDateRangeText.Text)%>
        },
        "meta": {
            "keyword": <%=safeJSON( Keyword.Text)%>,
            "notes": <%=safeJSON( Notes.Text)%>,
            "dataSource": <%=safeJSON( DataSource.Text)%>,
            "vehicleType": <%=safeJSON( VehicleType.Text)%>,
            "editedInAdmin": <%=safeJSON( EditedInAdmin.Text)%>,
            "marketSegment": <%=safeJSON( MarketSegment.Text)%>,
            "hasCapData": <%=safeJSON( HasCAPData.Text)%>,
            "hasGlassData": <%=safeJSON( HasGlassData.Text)%>,
            "hasExtendedData": <%=safeJSON( HasExtendedData.Text)%>,
            "exportToAutoTrader": <%=safeJSON( ExportToAutoTrader.Text)%>,
            "exportToMotors": <%=safeJSON( ExportToMotors.Text)%>,
            "exportToNetworkQ": <%=safeJSON( ExportToNetworkQ.Text)%>,
            "usedCarDetailsPageLink": <%=safeJSON( UsedCarDetailsPageLink.Text)%>
        }
    }
 </script>


</form>
</html>
