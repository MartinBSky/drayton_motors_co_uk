Imports COG

Partial Public Class valuation3 : Inherits System.Web.UI.Page

    Dim hf As New CogHelperFunctions

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Session("RegPlate") Is Nothing Then
            Response.Redirect("default.aspx?reset=true")
        ElseIf Session("RegPlate") = "" Then
            Response.Redirect("default.aspx?reset=true")
        End If

        If Not Page.IsPostBack Then
            DoDealer()
            CarDetails.Text = String.Format("{0}, {1} {2} {3} {4}, {5}, {6}", Session("RegPlate"), Session("Year"), Session("Make"), Session("Model"), Session("Version"), Session("Colour"), Session("Transmission"))

        End If

    End Sub

    Protected Sub btnRegNoLookup_Click(ByVal sender As Object, ByVal e As EventArgs) Handles DaNext.Click
        Session("dealership") = Dealership.SelectedItem.ToString
        Session("dealerid") = Dealership.SelectedValue
        Session("title") = Title.SelectedValue
        Session("firstname") = FirstName.Text
        Session("lastname") = LastName.Text
        Session("email") = EmailAddress.Text
        Session("Daytime") = Daytime.Text
        Session("Evening") = Evening.Text
        Session("OptInPost") = chkPost.Checked
        Session("OptInText") = chkText.Checked
        Session("OptInPhone") = chkPhone.Checked
        Session("OptInEmail") = chkEmail.Checked
        Session("Postcode") = Postcode.Text

        Response.Redirect("thankyou")
    End Sub

    Protected Sub DaPrev_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles DaPrev.Click
        Response.Redirect("valuation2.aspx")
    End Sub

    Sub DoDealer()
        Dim DBField As String = "DealerID"
        Dim DisplayUpperCase As Boolean = False
        Dim DealersToInclude As String = ""
        Dim DealersToExclude As String = ""

        Dim db As New COGDealerDataBase
        Dim SO As New COGDealerSelectObject
        Dim WO As New COGDealerWhereObject
        Dim OO As New COGDealerOrderByObject

        SO.Dealerships_ID = True
        SO.DealershipName = True
        OO.DealershipName = 1

        If DealersToInclude <> "" Then
            WO.Dealerships_ID = "in (" & DealersToInclude & ")"
        ElseIf DealersToExclude <> "" Then
            WO.Dealerships_ID = "in (" & hf.COGGetDealerIDs & ") AND (Dealerships_ID NOT IN (" & DealersToExclude & "))"
        Else
            WO.Dealerships_ID = "in (" & hf.COGGetDealerIDs & ")"
        End If

        Dim results As COGDealerResults = db.COGDealerSearch(SO, WO, OO, Nothing, 0, False, 0, False, True)

        Dealership.DataSource = results.Dealers
        Dealership.DataValueField = "Dealerships_ID"
        Dealership.DataTextField = "DealershipName"
        Dealership.DataBind()

        If DisplayUpperCase Then
            For Each li As ListItem In Dealership.Items
                li.Text = UCase(li.Text)
            Next
        End If

        If Dealership.Items.Count > 1 Then
            Dealership.Items.Insert(0, New ListItem("Please select", "-1"))
        End If

    End Sub

End Class