Imports COG
Partial Public Class servicebooking2
    Inherits System.Web.UI.Page
    Dim hf As New CogHelperFunctions

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Session("ServiceBookingRegNo") = Nothing Then
            Response.Redirect("default.aspx")
        Else
            lblRegNo.Text = Session("ServiceBookingRegNo")
            lblCar.Text = Session("ServiceBookingCarDescription")
            lblMileage.Text = Session("ServiceBookingMileage")

            If Session("ServiceBookingCalculatedServicePrice") = Nothing Then
                divCalculatedService.Visible = False
                divStandardService.Visible = True
                divBrakeOptions.Visible = True
            Else
                lblCalculatedService.Text = Session("ServiceBookingCalculatedServiceDescription") & " - £" & Session("ServiceBookingCalculatedServicePrice")
                divCalculatedService.Visible = True
                divStandardService.Visible = False
                divBrakeOptions.Visible = False
            End If

            If Not Page.IsPostBack Then
                PopulateDealerDropDown()
            End If

        End If

    End Sub

    Protected Sub rblStandardService_SelectedIndexChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles rblStandardService.SelectedIndexChanged

        If rblStandardService.SelectedValue = "0" Then
            chkAddMOT.Enabled = False
            chkAddMOT.Checked = False
        Else
            chkAddMOT.Enabled = True
        End If

    End Sub

    Protected Sub btnContinue_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnContinue.Click

        Try

            If Validate() Then

                Dim douTotalPrice As Double = 0

                Session("ServiceBookingDate") = txtDate.Text
                Session("ServiceBookingServiceDescription") = "None"
                Session("ServiceBookingExtras") = ""

                'Vauxhall Calculated Service
                If divCalculatedService.Visible = True Then
                    If chkCalculatedService.Checked Then
                        douTotalPrice += CDbl(Session("ServiceBookingCalculatedServicePrice"))
                        Session("ServiceBookingServiceDescription") = Session("ServiceBookingCalculatedServiceDescription")
                    End If
                End If

                'Any Make Standard Service
                If divStandardService.Visible = True Then
                    If rblStandardService.SelectedValue <> "0" Then
                        'douTotalPrice += CDbl(Replace(rblStandardService.SelectedValue, "£", "&pound;", ""))
                        douTotalPrice += CDbl(ReplacePoundSigns(rblStandardService.SelectedValue))
                        Session("ServiceBookingServiceDescription") = rblStandardService.SelectedItem.Text

                        If chkAddMOT.Checked = True Then
                            'douTotalPrice += CDbl(Replace(lblAddMOTPrice.Text, "£", ""))
                            douTotalPrice += CDbl(ReplacePoundSigns(lblAddMOTPrice.Text))
                            Session("ServiceBookingServiceDescription") = Session("ServiceBookingServiceDescription") & " with discounted MOT - " & chkAddMOT.Text
                        End If
                    End If
                End If

                If divBrakeOptions.Visible = True Then

                    If chkBrakePads.Checked Then
                        'douTotalPrice += CDbl(Replace(chkBrakePads.Text, "£", ""))
                        douTotalPrice += CDbl(ReplacePoundSigns(chkBrakePads.Text))

                        If Session("ServiceBookingExtras") = "" Then
                            Session("ServiceBookingExtras") = "Brake pads"
                        Else
                            Session("ServiceBookingExtras") += ", Brake pads"
                        End If
                    End If

                    If chkBrakePadsDiscs.Checked Then
                        'douTotalPrice += CDbl(Replace(chkBrakePadsDiscs.Text, "£", ""))
                        douTotalPrice += CDbl(ReplacePoundSigns(chkBrakePadsDiscs.Text))

                        If Session("ServiceBookingExtras") = "" Then
                            Session("ServiceBookingExtras") = "Brake disc and pads"
                        Else
                            Session("ServiceBookingExtras") += ", Brake disc and pads"
                        End If
                    End If

                    If chkCamBelt.Checked Then
                        'douTotalPrice += CDbl(Replace(chkCamBelt.Text, "£", ""))
                        douTotalPrice += CDbl(ReplacePoundSigns(chkCamBelt.Text))

                        If Session("ServiceBookingExtras") = "" Then
                            Session("ServiceBookingExtras") = "Cam belt"
                        Else
                            Session("ServiceBookingExtras") += ", Cam belt"
                        End If
                    End If

                    If chkShockAbsorb.Checked Then
                        'douTotalPrice += CDbl(Replace(chkShockAbsorb.Text, "£", ""))
                        douTotalPrice += CDbl(ReplacePoundSigns(chkShockAbsorb.Text))

                        If Session("ServiceBookingExtras") = "" Then
                            Session("ServiceBookingExtras") = "Shock absorbers"
                        Else
                            Session("ServiceBookingExtras") += ", Shock absorbers"
                        End If
                    End If

                    If chkClutch.Checked Then
                        'douTotalPrice += CDbl(Replace(chkClutch.Text, "£", ""))
                        douTotalPrice += CDbl(ReplacePoundSigns(chkClutch.Text))

                        If Session("ServiceBookingExtras") = "" Then
                            Session("ServiceBookingExtras") = "Clutch"
                        Else
                            Session("ServiceBookingExtras") += ", Clutch"
                        End If
                    End If

                End If


                If chkMOT.Checked Then
                    'douTotalPrice += CDbl(Replace(chkMOT.Text, "£", ""))
                    douTotalPrice += CDbl(ReplacePoundSigns(chkMOT.Text))

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "MOT only when booked online"
                    Else
                        Session("ServiceBookingExtras") += ", MOT only when booked online"
                    End If
                End If

                If chkMiniValet.Checked Then
                    'douTotalPrice += CDbl(Replace(chkMiniValet.Text, "£", ""))
                    douTotalPrice += CDbl(ReplacePoundSigns(chkMiniValet.Text))

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "Mini Valet"
                    Else
                        Session("ServiceBookingExtras") += ", Mini Valet"
                    End If
                End If

                If chkCleanAndValet.Checked Then
                    'douTotalPrice += CDbl(Replace(chkCleanAndValet.Text, "£", ""))
                    douTotalPrice += CDbl(ReplacePoundSigns(chkCleanAndValet.Text))

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "Clean and Valet"
                    Else
                        Session("ServiceBookingExtras") += ", Clean and Valet"
                    End If
                End If

                If chkFullCleanAndValet.Checked Then
                    'douTotalPrice += CDbl(Replace(chkFullCleanAndValet.Text, "£", ""))
                    douTotalPrice += CDbl(ReplacePoundSigns(chkFullCleanAndValet.Text))

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "Full clean and Valet"
                    Else
                        Session("ServiceBookingExtras") += ", Full clean and Valet"
                    End If
                End If

                If chkHealthCheck.Checked Then
                    'douTotalPrice += CDbl(Replace(chkHealthCheck.Text, "£", ""))
                    douTotalPrice += CDbl(ReplacePoundSigns(chkHealthCheck.Text))

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "Free Vehicle Health Check when booked online"
                    Else
                        Session("ServiceBookingExtras") += ", Free Vehicle Health Check when booked online"
                    End If
                End If

                If chkAirConditionngPurge.Checked Then
                    'douTotalPrice += CDbl(Replace(chkAirConditionngPurge.Text, "£", ""))
                    douTotalPrice += CDbl(ReplacePoundSigns(chkAirConditionngPurge.Text))

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "Air Conditioning Purge"
                    Else
                        Session("ServiceBookingExtras") += ", Air Conditioning Purge"
                    End If
                End If

                If chkAirConditionngReGas.Checked Then
                    'douTotalPrice += CDbl(Replace(chkAirConditionngReGas.Text, "£", ""))
                    douTotalPrice += CDbl(ReplacePoundSigns(chkAirConditionngReGas.Text))

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "Air Conditioning Re-Gas"
                    Else
                        Session("ServiceBookingExtras") += ", Air Conditioning Re-Gas"
                    End If
                End If

                If chkAirConditioningFullService.Checked Then
                    'douTotalPrice += CDbl(Replace(chkAirConditioningFullService.Text, "£", ""))
                    douTotalPrice += CDbl(ReplacePoundSigns(chkAirConditioningFullService.Text))

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "Air Conditioning Full Service"
                    Else
                        Session("ServiceBookingExtras") += ", Air Conditioning Full Service"
                    End If
                End If

                If chkDieselParticulateFilterService.Checked Then
                    'douTotalPrice += CDbl(Replace(chkDieselParticulateFilterService.Text, "£", ""))
                    douTotalPrice += CDbl(ReplacePoundSigns(chkDieselParticulateFilterService.Text))

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "Diesel Particulate Filter Service"
                    Else
                        Session("ServiceBookingExtras") += ", Diesel Particulate Filter Service"
                    End If
                End If

                If chkDiagnostics.Checked Then
                    'douTotalPrice += CDbl(Replace(chkDiagnostics.Text, "£", ""))
                    douTotalPrice += CDbl(ReplacePoundSigns(chkDiagnostics.Text))

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "Diagnostics"
                    Else
                        Session("ServiceBookingExtras") += ", Diagnostics"
                    End If
                End If

                If chkCollection.Checked Then

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "Free collection and delivery"
                    Else
                        Session("ServiceBookingExtras") += ", Free collection and delivery"
                    End If
                End If

                If chkCourtesyCar.Checked Then

                    If Session("ServiceBookingExtras") = "" Then
                        Session("ServiceBookingExtras") = "Courtesy car"
                    Else
                        Session("ServiceBookingExtras") += ", Courtesy car"
                    End If
                End If

                If Session("ServiceBookingExtras") = "" Then
                    Session("ServiceBookingExtras") = "None"
                End If

                Session("ServiceBookingComments") = txtComments.Text
                Session("ServiceBookingTotalPrice") = Format(douTotalPrice, "##.00")
                Session("ServiceBookingOnlinePrice") = Format(douTotalPrice - ((douTotalPrice / 100) * 5), "##.00")
				Session("ServiceBookingLocation") = ddlLocation.SelectedItem.Text
                Session("ServiceBookingLocationID") = ddlLocation.SelectedValue

                'Go to next page
                Response.Redirect("ServiceBooking3.aspx")

            End If

        Catch ex As Exception
        End Try

    End Sub

    Function Validate() As Boolean

        Dim booValid As Boolean = True
        Dim strErrorText As String = ""
        'Dim intServicesChecked As Integer = 0

        'If chkCalculatedService.Checked Then
        '	intServicesChecked += 1
        'End If
        'If chkServiceOption2.Checked Then
        '	intServicesChecked += 1
        'End If

        'If intServicesChecked > 1 Then
        '	booValid = False
        '    strErrorText = "* Please only choose one service"
        '    GoTo Finish
        'End If

        'check service date is after today
        If CType(txtDate.Text, Date) < Today Then
            booValid = False
            strErrorText = "* Please choose a future date"
            GoTo Finish
        End If

        'check service date is not a sunday
        If CType(txtDate.Text, Date).DayOfWeek = DayOfWeek.Sunday Then
            booValid = False
            strErrorText = "* Please choose a date Mon-Sat"
            GoTo Finish
        End If

        'check service date is not on a weekend if collection and delivery is selected
        If (chkCollection.Checked And (CType(txtDate.Text, Date).DayOfWeek = DayOfWeek.Saturday Or CType(txtDate.Text, Date).DayOfWeek = DayOfWeek.Sunday)) Then
            booValid = False
            strErrorText = "* Free collection and delivery is only available Mon-Fri"
            GoTo Finish
        End If

        'check service date is at least 4 working days away if collection and delivery is selected
        If (chkCollection.Checked And DateDiff(DateInterval.Day, Now, CDate(txtDate.Text)) < 4) Then
            booValid = False
            strErrorText = "* We require at least 4 days notice for the Free collection and delivery service"
            GoTo Finish
        End If

        'check service date is at least 7 working days away if courtesy car is selected
        If (chkCourtesyCar.Checked And DateDiff(DateInterval.Day, Now, CDate(txtDate.Text)) < 7) Then
            booValid = False
            strErrorText = "* We require at least 7 days notice for our courtesy car service"
            GoTo Finish
        End If


Finish:

        If booValid = False Then
            lblInvalid.Text = strErrorText
            lblInvalid.Visible = True
        End If

        Return booValid

    End Function

    Protected Sub chkAddMOT_CheckedChanged(sender As Object, e As System.EventArgs) Handles chkAddMOT.CheckedChanged
        If chkAddMOT.Checked = True Then
            chkMOT.Checked = False
            chkMOT.Enabled = False
        Else
            chkMOT.Enabled = True
        End If
    End Sub

    Protected Sub chkCollection_CheckedChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles chkCollection.CheckedChanged
        If chkCollection.Checked = True Then
            chkCourtesyCar.Checked = False
            chkCourtesyCar.Enabled = False
        Else
            chkCourtesyCar.Enabled = True
        End If
    End Sub

    Protected Sub chkCourtesyCar_CheckedChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles chkCourtesyCar.CheckedChanged
        If chkCourtesyCar.Checked = True Then
            chkCollection.Checked = False
            chkCollection.Enabled = False
        Else
            chkCollection.Enabled = True

        End If
    End Sub

    Function ReplacePoundSigns(ByVal Value As String) As String
        Value = Replace(Value, "£", "")
        Value = Replace(Value, "&pound;", "")

        Return Value
    End Function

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
        ddlLocation.DataSource = results.Dealers
        ddlLocation.DataTextField = "DealershipName"
        ddlLocation.DataValueField = "Dealerships_ID"
        ddlLocation.DataBind()

        ddlLocation.Items.Insert(0, New ListItem("Please Select...", "0"))

    End Sub
End Class
