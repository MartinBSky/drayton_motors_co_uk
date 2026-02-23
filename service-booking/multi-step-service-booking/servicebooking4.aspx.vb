Partial Public Class servicebooking4
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Not Page.IsPostBack Then

            lblRegNo.Text = Session("ServiceBookingRegNo")
            lblCar.Text = Session("ServiceBookingCarDescription")
            lblMileage.Text = Session("ServiceBookingMileage")
            lblService.Text = Session("ServiceBookingServiceDescription")
            lblExtras.Text = Session("ServiceBookingExtras")
            lblComments.Text = Session("ServiceBookingComments")
            lblLocation.Text = Session("ServiceBookingLocation")
            lblDate.Text = Session("ServiceBookingDate")
            lblTotalPrice.Text = "£" & Session("ServiceBookingTotalPrice")

        End If

    End Sub

End Class
