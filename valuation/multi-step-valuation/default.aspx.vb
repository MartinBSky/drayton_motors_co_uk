Imports CarWeb
Imports System.Xml
Imports System.Data

Partial Public Class _default
    Inherits System.Web.UI.Page

    Dim f As New CogHelperFunctions

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Request("reset") <> "" Then
            Session.Abandon()
            Response.Redirect("default.aspx")
        End If

        If Not Page.IsPostBack Then
            tr1.Visible = False
            tr2.Visible = False
            tr3.Visible = False
            tr4.Visible = False
            tr5.Visible = False
            tr6.Visible = False
            tr7.Visible = False
            tr8.Visible = False
            tr9.Visible = False
			
			If Not (Request.UrlReferrer Is Nothing) Then  
				Session("PreviousPage") = Page.Request.UrlReferrer.ToString 
			End If
			
			If Not Request("Registration") Is Nothing Then
                Regno.Text = Request("Registration")
				'Bypass step 1 if user has entered a registration and come from another page
				btnRegNoLookup_Click(Sender, e)
            End If
			
			If Not Request("Mileage") Is Nothing Then
                Session("Mileage") = Request("Mileage")
            End If
		
        End If


        If Not Session("RegPlate") Is Nothing AndAlso Session("RegPlate") <> "" Then
            Regno.Text = Session("RegPlate")
            Make.Text = Session("Make")
            Model.Text = Session("Model")
            Version.Text = Session("Version")
            FuelField.Text = Session("Fuel")
            ManYear.Text = Session("Year")
            Engine.Text = Session("Engine")
            Doors.Text = Session("Doors")
            Colour.Text = Session("Colour")
            Transmission.Text = Session("Transmission")
            tr1.Visible = True
            tr2.Visible = True
            tr3.Visible = True
            tr4.Visible = True
            tr5.Visible = True
            tr6.Visible = True
            tr7.Visible = True
            tr8.Visible = True
            tr9.Visible = True
            DaNext.Style.Clear()
            DaPrev.Style.Clear()
        End If

    End Sub

    Protected Sub btnRegNoLookup_Click(ByVal sender As Object, ByVal e As EventArgs) Handles DaLookUp.Click
	Dim clientName As String = Request.ServerVariables("HTTP_HOST")        'CarWeb VRM lookup

        Try
            Regno.Text = Replace(Trim(Regno.Text), " ", "").ToUpper
            Dim reg As String = Regno.Text
            Dim cw As CarweBVRRWebService = New CarweBVRRWebService
			Dim result As System.Xml.XmlNode
            If clientName.ToUpper.Contains("LOCALHOST") Or clientName.ToUpper.Contains(".DEV.COGPLATFORM") Then
                result = cw.strB2BGetVehicleByVRM(ConfigurationManager.AppSettings.Item("CarWeb_UserName").ToString, ConfigurationManager.AppSettings.Item("CarWeb_Password").ToString, clientName, "ValuationForm", ConfigurationManager.AppSettings.Item("CarWeb_1Key").ToString, reg, ConfigurationManager.AppSettings.Item("CarWeb_VersionDev").ToString)
            Else
                result = cw.strB2BGetVehicleByVRM(ConfigurationManager.AppSettings.Item("CarWeb_UserName").ToString, ConfigurationManager.AppSettings.Item("CarWeb_Password").ToString, clientName, "ValuationForm", ConfigurationManager.AppSettings.Item("CarWeb_1Key").ToString, reg, ConfigurationManager.AppSettings.Item("CarWeb_Version").ToString)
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

                Make.Text = ds.Tables(0).Rows(0)("DVLA_Make").ToString
                Model.Text = ds.Tables(0).Rows(0)("ModelRangeDescription").ToString
                Version.Text = ds.Tables(0).Rows(0)("ModelVariantDescription").ToString
                FuelField.Text = ds.Tables(0).Rows(0)("FuelType").ToString
                ManYear.Text = ds.Tables(0).Rows(0)("DVLAYearOfManufacture").ToString
                Engine.Text = ds.Tables(0).Rows(0)("CW_EngineCapacity").ToString
                Doors.Text = ds.Tables(0).Rows(0)("NumberOfDoors").ToString
                Colour.Text = ds.Tables(0).Rows(0)("ColourCurrent").ToString
                Transmission.Text = ds.Tables(0).Rows(0)("Combined_Transmission").ToString


                Start.Visible = False
                FoundCar.Visible = True
                NotFoundCar.Visible = False



            Else

                Make.Text = ""
                Model.Text = ""
                Version.Text = ""
                FuelField.Text = ""
                ManYear.Text = ""
                Engine.Text = ""
                Doors.Text = ""
                Colour.Text = ""
                Transmission.Text = ""

                Start.Visible = False
                FoundCar.Visible = False
                NotFoundCar.Visible = True

            End If


        Catch ex As Exception
            Start.Visible = False
            FoundCar.Visible = False
            NotFoundCar.Visible = True
        End Try

        tr1.Visible = True
        tr2.Visible = True
        tr3.Visible = True
        tr4.Visible = True
        tr5.Visible = True
        tr6.Visible = True
        tr7.Visible = True
        tr8.Visible = True
        tr9.Visible = True


        If IsNumeric(Engine.Text) Then
            If Engine.Text > 999 Then
                Engine.Text = FormatNumber(Engine.Text, 0) & " cc"
            End If
        End If

        DaNext.Style.Clear()
        DaPrev.Style.Clear()

    End Sub

    Protected Sub btnNext_Click(ByVal sender As Object, ByVal e As EventArgs) Handles DaNext.Click
	Dim clientName As String = Request.ServerVariables("HTTP_HOST")
        If tr1.Visible = True Then



            Session("RegPlate") = Regno.Text
            Session("Make") = Make.Text
            Session("Model") = Model.Text
            Session("Version") = Version.Text
            Session("Fuel") = FuelField.Text
            Session("Year") = ManYear.Text

            If IsNumeric(Engine.Text) Then
                If Engine.Text > 999 Then
                    Engine.Text = FormatNumber(Engine.Text, 0) & " cc"
                End If
            End If


            Session("Engine") = Engine.Text


            If IsNumeric(Doors.Text) Then
                Doors.Text = FormatNumber(Doors.Text, 0) & "dr"
            End If
            Session("Doors") = Doors.Text


            Session("Colour") = Colour.Text
            Session("Transmission") = Transmission.Text

            Response.Redirect("valuation2.aspx")

        End If


    End Sub


    Protected Sub DaPrev_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles DaPrev.Click
        Session.Abandon()
        Response.Redirect("default.aspx")
    End Sub

End Class