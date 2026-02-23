Imports COG
Imports System.Xml
Imports System.IO
Partial Class valuation_thankyou : Inherits System.Web.UI.Page
	Private att As New List(Of System.Net.Mail.Attachment)
    Dim hf As New CogHelperFunctions

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then

            If Session("Reg") = "" Then
                Response.Redirect("default.aspx")
            End If

            Try
                imgCAPImage2.ImageUrl = Session("image")
            Catch ex As Exception
                imgCAPImage2.Visible = False
            End Try

			lblClean.Text = Session("UsedValueClean")
			lblAverage.Text = Session("UsedValueAverage")
			lblBelow.Text = Session("UsedValueBelow")

            SendToBlueskyLMS()

            SendEmail()           

        End If

    End Sub

    Private Sub SendEmail()

        Dim EmailToCustomerBody As String
        Dim EmailToCustomerStream As New System.IO.StreamReader(Server.MapPath("/valuation/ToCustomer.htm"))
        EmailToCustomerBody = EmailToCustomerStream.ReadToEnd
        EmailToCustomerStream.Dispose()

        Dim EmailToDealerBody As String
        Dim EmailToDealerStream As New System.IO.StreamReader(Server.MapPath("/valuation/ToDealer.htm"))
        EmailToDealerBody = EmailToDealerStream.ReadToEnd
        EmailToDealerStream.Dispose()

        Dim db As New COGWebsiteDataBase
        Dim SO As New COGWebsiteSelectObject
        SO.WebsiteEmailFromAddress = True

        Dim WO As New COGWebsiteWhereObject
        WO.WebSites_ID = "in (" & hf.COGGetWebsiteID & ")"

        Dim results As COGWebsiteResults = db.COGWebsiteSearch(SO, WO, Nothing, Nothing, 0, False, 0, False, True)
        Dim WebDetails As COGWebsiteObject = results.Websites.First

        Dim FromAddress As String = WebDetails.WebsiteEmailFromAddress

        'Dealership
        EmailToDealerBody = Replace(EmailToDealerBody, "{Reg}", Session("Reg"), , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{Vehicle}", Session("Vehicle"), , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{Mileage}", Session("Mileage"), , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{Title}", Session("Title"), , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{FirstName}", Session("FirstName"), , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{LastName}", Session("LastName"), , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{Telephone}", Session("Telephone"), , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{Email}", Session("Email"), , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{Dealership}", Session("Dealership"), , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{ValuationClean}", lblClean.Text, , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{ValuationAverage}", lblAverage.Text, , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{ValuationBelow}", lblBelow.Text, , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{OptOutPhone}", Session("OptOutPhone"), , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{OptOutEmail}", Session("OptOutEmail"), , , CompareMethod.Text)
        EmailToDealerBody = Replace(EmailToDealerBody, "{OptOutPost}", Session("OptOutPost"), , , CompareMethod.Text)

        'Customer
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{Reg}", Session("Reg"), , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{Vehicle}", Session("Vehicle"), , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{Mileage}", Session("Mileage"), , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{Title}", Session("Title"), , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{FirstName}", Session("FirstName"), , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{LastName}", Session("LastName"), , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{Telephone}", Session("Telephone"), , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{Email}", Session("Email"), , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{Dealership}", Session("Dealership"), , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{ValuationClean}", lblClean.Text, , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{ValuationAverage}", lblAverage.Text, , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{ValuationBelow}", lblBelow.Text, , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{OptOutPhone}", Session("OptOutPhone"), , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{OptOutEmail}", Session("OptOutEmail"), , , CompareMethod.Text)
        EmailToCustomerBody = Replace(EmailToCustomerBody, "{OptOutPost}", Session("OptOutPost"), , , CompareMethod.Text)
		
        'Send Dealer Email (Dealer Enquiry Type "Valuation Request")
        hf.COGSendEmail(FromAddress, hf.COGGetEmailAddress(Session("DealerID"), "Valuation Request", ""), "Valuation Request", EmailToDealerBody, False, att)
        'Send Customer Email
        hf.COGSendEmail(FromAddress, New String() {Session("Email")}, "Your Used Car Valuation", EmailToCustomerBody, False)

    End Sub

    Private Sub SendToBlueskyLMS()

        Dim CogLMSLead As New COGLeadObject
        Dim CogLMSDb As New COGLeadDataBase

        CogLMSLead.WebsiteID = hf.COGGetWebsiteID
        CogLMSLead.DealerID = Session("DealerID")
        CogLMSLead.EnquiryType = "CAP Valuation"

        CogLMSLead.ContactTitle = Session("Title")
        CogLMSLead.ContactName = Session("FirstName")
        CogLMSLead.ContactSurname = Session("LastName")
        CogLMSLead.ContactEmail = Session("Email")
        CogLMSLead.ContactTelephone1 = Session("Telephone")

        CogLMSLead.EnquiryText = String.Format("Valuation Request - Registration: {0}, Vehicle: {1}, Mileage: {2}, Clean: £{3}, Average: £{4}, Below: £{5}", Session("Reg"), Session("Vehicle"), Session("Mileage"), lblClean.Text, lblAverage.Text, lblBelow.Text)

        CogLMSLead.LeadSource = "Website"
        CogLMSLead.LeadDateTime = DateTime.Now
        CogLMSLead.URLReferral = Request.Url.Scheme & Uri.SchemeDelimiter & Request.Url.Host & Request.RawUrl

        CogLMSDb.COGInsertLeadObject(CogLMSLead)

    End Sub
	
End Class

