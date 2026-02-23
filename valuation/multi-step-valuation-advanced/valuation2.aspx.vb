Imports CarWeb
Imports System.Xml
Imports System.Data

Partial Public Class valuation2
    Inherits System.Web.UI.Page

    Dim f As New CogHelperFunctions

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Session("RegPlate") Is Nothing Then
            Response.Redirect("default.aspx?reset=true")
        End If

        If Not Session("RegPlate") Is Nothing Then
            If Session("RegPlate") = "" Then
                Response.Redirect("default.aspx?reset=true")
            End If
        End If


        If Not Page.IsPostBack Then
            CarDetails.Text = Session("RegPlate") & ", " & Session("Year") & " " & Session("Make") & " " & Session("Model") & " " & Session("Version") & ", " & Session("Colour") & ", " & Session("Transmission")
        End If

        If Not Page.IsPostBack Then
            If Not Session("RegPlate") Is Nothing AndAlso Session("RegPlate") <> "" Then
                MOT.Text = Session("MOT")
                Mileage.Text = Session("Mileage")
                Owners.Text = Session("Owners")
                ServiceHistory.Text = Session("ServiceHistory")
                finance.Text = Session("Finance")
                options.Text = Session("Options")
            End If
        End If



    End Sub

    Protected Sub btnRegNoLookup_Click(ByVal sender As Object, ByVal e As EventArgs) Handles DaNext.Click
        Session("MOT") = MOT.Text
        Session("Mileage") = Mileage.Text
        Session("Owners") = Owners.Text
        Session("ServiceHistory") = ServiceHistory.Text
        Session("Finance") = finance.Text
        Session("Options") = options.Text
        Response.Redirect("valuation3.aspx")
    End Sub


    Protected Sub DaPrev_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles DaPrev.Click
        Response.Redirect("default.aspx")
    End Sub

End Class