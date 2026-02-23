Imports COG

Partial Public Class servicebooking3
    Inherits System.Web.UI.Page

    Dim hf As New CogHelperFunctions

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Session("ServiceBookingRegNo") = Nothing Then

            Response.Redirect("default.aspx")

        Else

            If Not Page.IsPostBack Then

                lbAddresses.Attributes.Add("onclick", "txtAddress1.value = (this.options[this.selectedIndex].value);")

                lblRegNo.Text = Session("ServiceBookingRegNo")
                lblCar.Text = Session("ServiceBookingCarDescription")
                lblMileage.Text = Session("ServiceBookingMileage")
                lblService.Text = Session("ServiceBookingServiceDescription")
				lblExtras.Text = Session("ServiceBookingExtras")
                lblComments.Text = Session("ServiceBookingComments")
                lblLocation.Text = Session("ServiceBookingLocation")
                lblDate.Text = Session("ServiceBookingDate")
                lblTotalPrice.Text = "£" & Session("ServiceBookingTotalPrice")
                lblOnlinePrice.Text = "£" & Session("ServiceBookingOnlinePrice")
                
            End If

        End If

    End Sub

    Private Sub btnPostCodeLookup_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnPostCodeLookup.Click

        Dim lookup As New PostCode.Lookup

        Dim address As PostCode.Address

        Try

            address = lookup.getAddress("1059", "50arirus", txtPostCode.Text)

            If "" & address.Town <> "" Then
                PopulateAddress(address)
                trAddressResults.Visible = True
            End If

        Catch ex As Exception
            Response.Write(Err.Description)
        End Try

    End Sub

    Private Sub PopulateAddress(ByRef address As PostCode.Address)

        Dim arrPremiseData() As String
        Dim arrPremise() As String
        Dim i As Integer

        lbAddresses.Items.Clear()

        arrPremiseData = Split(address.PremiseData, ";")

        For i = 0 To UBound(arrPremiseData)

            If arrPremiseData(i) <> "" Then

                arrPremise = Split(arrPremiseData(i), "|", 3) ' Splits up premise into company name, building details and number

                If arrPremise(0) <> "" Then
                    arrPremise(0) = arrPremise(0) & ", "
                End If
                If arrPremise(1) <> "" Then
                    arrPremise(1) = Replace(arrPremise(1), "/", ", ") & ", "
                End If
                If arrPremise(2) <> "" Then
                    arrPremise(2) = arrPremise(2) & " "
                End If

                lbAddresses.Items.Add(arrPremise(0) & arrPremise(1) & arrPremise(2) & address.Address1) 'Add row to list box

            End If

        Next

        txtAddress2.Text = "" & address.Address2
        txtAddress3.Text = "" & address.Address3
        txtAddress4.Text = "" & address.Address4
        txtCounty.Text = "" & address.County
        txtTown.Text = "" & address.Town

    End Sub

    Private Sub btnEmailDetails_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnEmailDetails.Click
        Session("Title") = ddlTitle.SelectedItem.Text
        Session("Forename") = txtForename.Text
        Session("Surname") = txtSurname.Text
        Session("Postcode") = txtPostCode.Text
        Session("Address1") = txtAddress1.Text
        Session("Address2") = txtAddress2.Text
        Session("Address3") = txtAddress3.Text
        Session("Address4") = txtAddress4.Text
        Session("Town") = txtTown.Text
        Session("County") = txtCounty.Text
        Session("Email") = txtEmail.Text
        Session("Telephone") = txtTelephone.Text
        'Go to next page
        Response.Redirect("thankyou.aspx")

    End Sub

    Private Sub btnPayOnline_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnPayOnline.Click

        'Pay online post
        'https://select-test.wp3.rbsworldpay.com/wcc/purchase?testMode=100&instId=237487&cartId=1&amount=1&currency=GBP&address=4 Any St, Somewhere&postcode=AB10 5AB&country=GB&tel=0123456789&email=demo@uk.worldpay.com

        Dim strRBSURL As String
        Dim testMode As String = "0"    'Set to 100 to test
        Dim instId As String = "###"
        Dim cartId As String = "1"
        Dim amount As String = Session("ServiceBookingOnlinePrice")
        Dim currency As String = "GBP"
        Dim name As String = ddlTitle.SelectedValue & " " & txtForename.Text & " " & txtSurname.Text
        Dim address As String = lbAddresses.SelectedValue
        Dim postcode As String = txtPostCode.Text
        Dim country As String = "GB"
        Dim tel As String = txtTelephone.Text
        Dim email As String = txtEmail.Text

        'strRBSURL = "https://select-test.wp3.rbsworldpay.com/wcc/purchase"  Use for testing
        strRBSURL = "https://secure.wp3.rbsworldpay.com/wcc/purchase"
        strRBSURL = strRBSURL & "?testMode=" & testMode
        strRBSURL = strRBSURL & "&instId=" & instId
        strRBSURL = strRBSURL & "&cartId=" & cartId
        strRBSURL = strRBSURL & "&amount=" & amount
        strRBSURL = strRBSURL & "&name=" & name
        strRBSURL = strRBSURL & "&currency=" & currency
        strRBSURL = strRBSURL & "&address=" & address
        strRBSURL = strRBSURL & "&postcode=" & postcode
        strRBSURL = strRBSURL & "&country=" & country
        strRBSURL = strRBSURL & "&tel=" & tel
        strRBSURL = strRBSURL & "&email=" & email

        Response.Redirect(strRBSURL)

        'Go to next page
        'Response.Redirect("ServiceBooking4.aspx?PayOnline=1")

    End Sub


End Class
