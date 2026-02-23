Imports CarWeb
Imports System.Xml
Imports System.Data

Partial Public Class servicebooking
    Inherits System.Web.UI.Page
	
	'CarWeb VRM lookup
    Protected Sub btnRegNoLookup_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnRegNoLookup.Click
		Dim clientName As String = Request.ServerVariables("HTTP_HOST")
		Session("ServiceBookingCalculatedServicePrice") = Nothing
		Session("ServiceBookingCalculatedServiceDescription") = Nothing
		Session("ServiceBookingRegNo") = Nothing

		Try
			'MsgBox(clientName)
			Dim reg As String = Replace(Trim(txtRegNo.Text), " ", "")
			Dim cw As CarweBVRRWebService = New CarweBVRRWebService
			Dim result As System.Xml.XmlNode
			If clientName.ToUpper.Contains("LOCALHOST") Or clientName.ToUpper.Contains(".DEV.COGPLATFORM") Then
                result = cw.strB2BGetVehicleByVRM(ConfigurationManager.AppSettings.Item("CarWeb_UserName").ToString, ConfigurationManager.AppSettings.Item("CarWeb_Password").ToString, clientName, "ServiceBooking", ConfigurationManager.AppSettings.Item("CarWeb_1Key").ToString, reg, ConfigurationManager.AppSettings.Item("CarWeb_VersionDev").ToString)
            Else
                result = cw.strB2BGetVehicleByVRM(ConfigurationManager.AppSettings.Item("CarWeb_UserName").ToString, ConfigurationManager.AppSettings.Item("CarWeb_Password").ToString, clientName, "ServiceBooking", ConfigurationManager.AppSettings.Item("CarWeb_1Key").ToString, reg, ConfigurationManager.AppSettings.Item("CarWeb_Version").ToString)
            End If
			Dim ds As DataSet = New DataSet

			result = result.Item("DataArea")
			If result.InnerXml.Contains("DVLA_Make") Then
				result = result.Item("Vehicles")
				result = result.Item("Vehicle")
				Dim Node As XmlNode = result
				If Not Node Is Nothing And Node.InnerXml.Length > 0 Then
					Dim reader As XmlTextReader = New XmlTextReader(Node.OuterXml, XmlNodeType.Element, Nothing)
					ds.ReadXml(reader)
				End If
			End If

			If ds.Tables.Count > 0 Then

				Session("ServiceBookingRegNo") = txtRegNo.Text
				Session("ServiceBookingMake") = ds.Tables(0).Rows(0)("Combined_Make").ToString
				Session("ServiceBookingModel") = ds.Tables(0).Rows(0)("ModelRangeDescription").ToString
				Session("ServiceBookingYear") = ds.Tables(0).Rows(0)("DVLAYearOfManufacture").ToString
                Session("ServiceBookingFuelType") = ds.Tables(0).Rows(0)("FuelType").ToString
                Session("EngineCapacity") = ds.Tables(0).Rows(0)("EngineCapacity").ToString
				ViewState("EngineCapacity") = ds.Tables(0).Rows(0)("EngineCapacity").ToString

				If ds.Tables(0).Rows(0)("DateFirstRegistered").ToString <> "" Then
					Session("ServiceBookingRegDate") = CType(ds.Tables(0).Rows(0)("DateFirstRegistered"), Date)
				Else
					Session("ServiceBookingRegDate") = CType(ds.Tables(0).Rows(0)("DateOfFirstRegistrationUK"), Date)
				End If

				lblReturnedCar.Text = Session("ServiceBookingYear") & " " & Session("ServiceBookingMake") & " " & Session("ServiceBookingModel")

                divNotFindMake.Visible = False
                divContinue.Visible = True


            Else
                lblReturnedCar.Text = "Car not found"
                divNotFindMake.Visible = True
                divContinue.Visible = False
            End If

			divResults.Visible = True

		Catch ex As Exception
			Response.Write(ex.InnerException)
		End Try

    End Sub

    Protected Sub btnContinue_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnContinue.Click

        Session("ServiceBookingCarDescription") = lblReturnedCar.Text
        Session("ServiceBookingMileage") = txtMileage.Text

        'Go to next page
        Response.Redirect("ServiceBooking2.aspx")

    End Sub

End Class
