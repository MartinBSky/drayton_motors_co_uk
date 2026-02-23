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
                Mileage.Text = Session("Mileage")
            End If
        End If



    End Sub

    Protected Sub btnRegNoLookup_Click(ByVal sender As Object, ByVal e As EventArgs) Handles DaNext.Click
        Session("Mileage") = Mileage.Text
        Response.Redirect("valuation3.aspx")
    End Sub


    Protected Sub DaPrev_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles DaPrev.Click
        Response.Redirect("default.aspx")
    End Sub

End Class