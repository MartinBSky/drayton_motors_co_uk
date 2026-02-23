Imports COG
Partial Public Class servicebooking4 : Inherits System.Web.UI.Page
    Dim f As New CogHelperFunctions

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

            Dim emailtoclientbody As String
            Dim EmailToClientStream As New System.IO.StreamReader(Server.MapPath("ToCustomer.htm"))
            emailtoclientbody = EmailToClientStream.ReadToEnd
            EmailToClientStream.Dispose()

            Dim EmailToDealershipBody As String
            Dim EmailToDealershipStream As New System.IO.StreamReader(Server.MapPath("ToDealer.htm"))
            EmailToDealershipBody = EmailToDealershipStream.ReadToEnd
            EmailToDealershipStream.Dispose()

            Dim db As New COGWebsiteDataBase
            Dim SO As New COGWebsiteSelectObject
            SO.WebsiteEmailCustomerSubject = True
            SO.WebsiteEmailDealershipSubject = True
            SO.WebsiteEmailFromAddress = True

            Dim WO As New COGWebsiteWhereObject
            WO.WebSites_ID = "in (" & f.COGGetWebsiteID & ")"

            Dim results As COGWebsiteResults = db.COGWebsiteSearch(SO, WO, Nothing, Nothing, 0, False, 0, False, True)
            Dim WebDetails As COGWebsiteObject = results.Websites.First

            Dim FromAddress As String = WebDetails.WebsiteEmailFromAddress
            'Dealer
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Dealership}", Session("ServiceBookingLocation"), , , CompareMethod.Text) 'KA 29/01/2013
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{RegPlate}", Session("ServiceBookingRegNo"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Make}", Session("ServiceBookingMake"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Model}", Session("ServiceBookingModel"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Fuel}", Session("ServiceBookingFuelType"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Year}", Session("ServiceBookingYear"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Engine}", Session("EngineCapacity"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Date}", Session("ServiceBookingDate"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Description}", Session("ServiceBookingServiceDescription"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Extras}", Session("ServiceBookingExtras"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Mileage}", Session("ServiceBookingMileage"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{TotalPrice}", Session("ServiceBookingTotalPrice"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{OnlinePrice}", Session("ServiceBookingOnlinePrice"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Title}", Session("Title"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Forename}", Session("Forename"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Surname}", Session("Surname"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Postcode}", Session("Postcode"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Address1}", Session("Address1"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Address2}", Session("Address2"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Address3}", Session("Address3"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Address4}", Session("Address4"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Town}", Session("Town"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{County}", Session("County"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Email}", Session("Email"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Telephone}", Session("Telephone"), , , CompareMethod.Text)

            'Client
            EmailToClientBody = Replace(EmailToClientBody, "{Dealership}", Session("ServiceBookingLocation"), , , CompareMethod.Text) 'KA 29/01/2013
            emailtoclientbody = Replace(emailtoclientbody, "{RegPlate}", Session("ServiceBookingRegNo"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Make}", Session("ServiceBookingMake"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Model}", Session("ServiceBookingModel"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Fuel}", Session("ServiceBookingFuelType"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Year}", Session("ServiceBookingYear"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Engine}", Session("EngineCapacity"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Date}", Session("ServiceBookingDate"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Description}", Session("ServiceBookingServiceDescription"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Extras}", Session("ServiceBookingExtras"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Mileage}", Session("ServiceBookingMileage"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{TotalPrice}", Session("ServiceBookingTotalPrice"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{OnlinePrice}", Session("ServiceBookingOnlinePrice"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Title}", Session("Title"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Forename}", Session("Forename"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Surname}", Session("Surname"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Postcode}", Session("Postcode"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Address1}", Session("Address1"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Address2}", Session("Address2"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Address3}", Session("Address3"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Address4}", Session("Address4"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Town}", Session("Town"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{County}", Session("County"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Email}", Session("Email"), , , CompareMethod.Text)
            emailtoclientbody = Replace(emailtoclientbody, "{Telephone}", Session("Telephone"), , , CompareMethod.Text)

            Dim DealerID As Integer = 0
            If Not Session("ServiceBookingLocationID") = "-1" And Not Session("ServiceBookingLocationID") = Nothing Then
                DealerID = Session("ServiceBookingLocationID")
            End If

			'Send dealer email
			Dim booEmailSuccessDealer As Boolean = f.COGSendEmail(FromAddress, f.COGGetEmailAddress(DealerID, "Service Booking", ""), "Online Service Booking", EmailToDealershipBody, False, att)
            'Send customer email
            Dim booEmailSuccessCustomer As Boolean = f.COGSendEmail(FromAddress, New String() {Session("email")}, "Online Service Booking", emailtoclientbody, False)

            Session.Abandon()
        End If

    End Sub

End Class
