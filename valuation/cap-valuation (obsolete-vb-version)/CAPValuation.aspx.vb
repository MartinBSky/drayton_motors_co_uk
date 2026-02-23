'DESCRIPTION:   
'#Step 1#
'-Enter reg
'-Check reg is in Cog database, if so, dont return valuation
'-Do CarWeb Lookup to obtain CapID
'-Check Manufacturer is enabled in admin and get any price adjustment
'#Step 2#
'-Load image from Cap image library (using Bluesky Cap subscriber ID and password)
'-Enter mileage and personal details
'-Get Cap valuations (clean, average, below avg)
'-Apply price adjustment set in admin, if any
'-Send email to client & dealership
'#Step 3#
'-Display valuations
'
'#Error/No valuation scenarios#
'1. Dont process vehicles in COG database
'2. Invalid reg (entered wrong or not found by CarWeb)
'3. No CapID (returned from CarWeb)
'4. Manufacturer disabled in admin
'5. No valuation data (in Cap database)

Imports COG

Partial Class CAPValuation : Inherits System.Web.UI.Page

    Dim hf As New CogHelperFunctions

    'For CAP library images
    Private Const g_strCAPSubscriberID As String = "143854"
    Private Const g_strCAPSubscriberPassword As String = "BlueS854"

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

        If Not Page.IsPostBack Then
            'Clear adjustment settings
            Session("CAPValuationAdjustmentValue") = Nothing
            Session("CAPValuationAdjustmentType") = Nothing
            Session("CAPValuationAdjustmentAboveBelow") = Nothing

            Session("UsedValueClean") = Nothing
            Session("UsedValueAverage") = Nothing
            Session("UsedValueBelow") = Nothing
            Session("UsedValueMileage") = Nothing
        End If

    End Sub

    Protected Sub btnCarWebLookup_Click(sender As Object, e As EventArgs) Handles btnCarWebLookup.Click

        Dim db As New COGCarDataBase
        Dim wo As New COGCarWhereObject
        Dim ro As COGCarResults

        wo.RegNumber = "='" & txtReg.Text & "'"

        ro = db.COGCarSearch(Nothing, wo, Nothing, Nothing, Nothing, False, Nothing, True, False)

        If ro.TotalRows > 0 Then    '1. Dont process vehicles in COG database
            lblRegNotFound.Text = "Unfortunately we cannot provide an instant valuation for your vehicle at this time"
            lblRegNotFound.Visible = True
        Else
            Dim cw As New COGCarWebService
            Dim cwSO As New COGCarWebSelectObject
            Dim cwRO As COGCarWebReturnObject

            cwSO.RegPlate = txtReg.Text
            cwSO.BillingReference = Request.ServerVariables("HTTP_HOST")
            cwSO.BillingDescription = "CAP Valuations"
            cwSO.ReturnCAPData = True

            cwRO = cw.GetByRegPlate(cwSO)

            If Not cwRO.Success Then   '2. Invalid reg/reg not found (CarWeb)
                lblRegNotFound.Text = "Registration not found"
                lblRegNotFound.Visible = True
            Else
                If cwRO.CAPCode = "" Then   '3. No CapID returned (CarWeb)
                    lblRegNotFound.Text = "Unfortunately we cannot provide an instant valuation for your vehicle at this time"
                    lblRegNotFound.Visible = True
                Else

                    'Check Manufacturer is enabled in admin and get any price adjustment
                    Dim cv As New COGCAPValuationsService
                    Dim objCAPValuationMakeAdjustment As New COGCAPValuationMakeAdjustmentObject

                    objCAPValuationMakeAdjustment = cv.GetSingleMakeAdjustment(hf.COGGetWebsiteID, cwRO.CAPCode)

                    If objCAPValuationMakeAdjustment.Enabled Then

                        If objCAPValuationMakeAdjustment.AdjustmentValue <> 0 Then
                            Session("CAPValuationAdjustmentValue") = objCAPValuationMakeAdjustment.AdjustmentValue
                            Session("CAPValuationAdjustmentType") = objCAPValuationMakeAdjustment.AdjustmentType
                            Session("CAPValuationAdjustmentAboveBelow") = objCAPValuationMakeAdjustment.AdjustmentAboveBelow
                        End If

                    Else    '4. Manufacturer disabled in admin
                        lblRegNotFound.Text = "Unfortunately we cannot provide an instant valuation for your vehicle at this time"
                        lblRegNotFound.Visible = True
                        Exit Sub
                    End If

                    lblRegNotFound.Visible = False

                    Try
                        imgCAPImage.ImageUrl = String.Format("http://images.capnetwork.co.uk/VehicleImage.aspx?SUBID={0}&HASHCODE={1}&DB=CAR&CAPID={2}&DATE=&WIDTH=340&HEIGHT=255&IMAGETEXT=&VIEWPOINT=", g_strCAPSubscriberID, GenerateMD5Hash(g_strCAPSubscriberID & g_strCAPSubscriberPassword & "CAR" & cwRO.CAPCode), cwRO.CAPCode)
                        Session("image") = imgCAPImage.ImageUrl
                    Catch ex As Exception
                        imgCAPImage.Visible = False
                    End Try

                    Session("CWCAPCode") = cwRO.CAPCode
                    Session("CWRegYear") = cwRO.RegYear
					Session("CWRegDate") = cwRO.RegDate.ToString("yyyy-MM-dd")

                    lblVehicle.Text = String.Format("{0} {1} {2} {3} {4}", cwRO.Manufacturer, cwRO.Model, cwRO.Version, cwRO.BodyType, cwRO.FuelType)

                    Try
                        PopulateDealerDropDown()
                    Catch ex As Exception
                    End Try

                    Step1.Visible = False
                    Step2.Visible = True
                End If

            End If

        End If

    End Sub

    Protected Sub btnWrongVehicle_Click(sender As Object, e As EventArgs) Handles btnWrongVehicle.Click
        Step1.Visible = True
        Step2.Visible = False
    End Sub

    Protected Sub btnCAPValuation_Click(sender As Object, e As EventArgs) Handles btnCAPValuation.Click

        If Page.IsValid Then
            Dim cv As New COGCAPValuationsService
            Dim cvSO As New COGCAPValuationSelectObject
            Dim cvRO As COGCAPValuationReturnObject

            cvSO.CAPID = Session("CWCAPCode")
            cvSO.Year = Session("CWRegYear")
			cvSO.RegDate = Session("CWRegDate")
            cvSO.Mileage = txtMileage.Text

            Try
                cvRO = cv.GetCAPValuations(cvSO)

                If Not cvRO.Success Then    '5. No valuation data
                    lblValuationError.Visible = True
                Else
                    'Apply price adjustment set in admin, if any
                    If Session("CAPValuationAdjustmentValue") Is Nothing Then
                        Session("UsedValueClean") = cvRO.UsedValueClean
                        Session("UsedValueAverage") = cvRO.UsedValueAverage
                        Session("UsedValueBelow") = cvRO.UsedValueBelow
                    Else
                        If Session("CAPValuationAdjustmentType") = "%" Then
                            If Session("CAPValuationAdjustmentAboveBelow") = "A" Then 'Add %
                                Session("UsedValueClean") = Math.Round(cvRO.UsedValueClean * ((100 + Session("CAPValuationAdjustmentValue")) / 100))
                                Session("UsedValueAverage") = Math.Round(cvRO.UsedValueAverage * ((100 + Session("CAPValuationAdjustmentValue")) / 100))
                                Session("UsedValueBelow") = Math.Round(cvRO.UsedValueBelow * ((100 + Session("CAPValuationAdjustmentValue")) / 100))
                            Else 'Subtract %
                                Session("UsedValueClean") = Math.Round(cvRO.UsedValueClean * ((100 - Session("CAPValuationAdjustmentValue")) / 100))
                                Session("UsedValueAverage") = Math.Round(cvRO.UsedValueAverage * ((100 - Session("CAPValuationAdjustmentValue")) / 100))
                                Session("UsedValueBelow") = Math.Round(cvRO.UsedValueBelow * ((100 - Session("CAPValuationAdjustmentValue")) / 100))
                            End If
                        Else '£
                            If Session("CAPValuationAdjustmentAboveBelow") = "A" Then 'Add £
                                Session("UsedValueClean") = Math.Round(cvRO.UsedValueClean + CInt(Session("CAPValuationAdjustmentValue")))
                                Session("UsedValueAverage") = Math.Round(cvRO.UsedValueAverage + CInt(Session("CAPValuationAdjustmentValue")))
                                Session("UsedValueBelow") = Math.Round(cvRO.UsedValueBelow + CInt(Session("CAPValuationAdjustmentValue")))
                            Else 'Subtract £
                                Session("UsedValueClean") = Math.Round(cvRO.UsedValueClean - CInt(Session("CAPValuationAdjustmentValue")))
                                Session("UsedValueAverage") = Math.Round(cvRO.UsedValueAverage - CInt(Session("CAPValuationAdjustmentValue")))
                                Session("UsedValueBelow") = Math.Round(cvRO.UsedValueBelow - CInt(Session("CAPValuationAdjustmentValue")))
                            End If
                        End If
                    End If

                    Session("UsedValueMileage") = cvRO.UsedValueMileage.ToString.Trim & ",000"

                    Session("Reg") = txtReg.Text
                    Session("Vehicle") = lblVehicle.Text
                    Session("Mileage") = txtMileage.Text

                    Session("Title") = ddlTitle.SelectedValue
                    Session("FirstName") = txtFirstName.Text
                    Session("LastName") = txtLastName.Text
                    Session("Telephone") = txtTelephone.Text
                    Session("Email") = txtEmail.Text
                    Session("Dealership") = ddlDealership.SelectedItem.Text
                    Session("DealerID") = ddlDealership.SelectedValue
                    Session("OptOutPhone") = chkOptOutPhone.Checked
                    Session("OptOutEmail") = chkOptOutEmail.Checked
                    Session("OptOutPost") = chkOptOutPost.Checked
                    Response.Redirect("/valuation/thankyou.aspx")
                End If

            Catch ex As Exception
                lblValuationError.Visible = True
            End Try
        End If
    End Sub

    Private Sub PopulateDealerDropDown()

        Dim db As New COGDealerDataBase
        Dim SO As New COGDealerSelectObject
        SO.DealershipName = True
        SO.Dealerships_ID = True
        Dim WO As New COGDealerWhereObject
        WO.Dealerships_ID = "IN (" & hf.COGGetDealerIDs & ")"

        Dim OO As New COGDealerOrderByObject
        OO.DealershipName = 1

        Dim results As COGDealerResults = db.COGDealerSearch(SO, WO, OO, Nothing, 0, False, 0, False, True)
        ddlDealership.DataSource = results.Dealers
        ddlDealership.DataTextField = "DealershipName"
        ddlDealership.DataValueField = "Dealerships_ID"
        ddlDealership.DataBind()

        ddlDealership.Items.Insert(0, New ListItem("Please Select...", "0"))

    End Sub

    'Used for CAP library image
    'p_str must be in the format CAPSubscriberID & CAPSubscriberPassword & "CAR" & CAPCode
    Public Shared Function GenerateMD5Hash(ByVal p_str As String) As String

        Dim serviceMD5Crypto As New System.Security.Cryptography.MD5CryptoServiceProvider
        Dim strOutput As String = ""

        Dim byteHash() As Byte = serviceMD5Crypto.ComputeHash(System.Text.Encoding.UTF8.GetBytes(p_str))

        serviceMD5Crypto.Clear()

        For i As Integer = 0 To byteHash.Length - 1
            strOutput &= byteHash(i).ToString("x").PadLeft(2, "0")
        Next

        Return UCase(strOutput)

    End Function
End Class
