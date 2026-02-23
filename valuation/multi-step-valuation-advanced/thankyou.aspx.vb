Imports System.IO
Imports System.Net.Mail
Imports COG

Partial Public Class thankyou : Inherits System.Web.UI.Page

    Dim hf As New CogHelperFunctions
    Dim DealerID As Integer = 0

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Session("RegPlate") Is Nothing Then
            Response.Redirect("default.aspx?reset=true")
        ElseIf Session("RegPlate") = "" Then
            Response.Redirect("default.aspx?reset=true")
        End If

        If Not Page.IsPostBack Then
            CarDetails.Text = String.Format("{0}, {1} {2} {3} {4}, {5}, {6}", Session("RegPlate"), Session("Year"), Session("Make"), Session("Model"), Session("Version"), Session("Colour"), Session("Transmission"))

            CarMake.Text = Session("Make")
            CarModel.Text = Session("Model")
            CarFuelType.Text = Session("FuelField")
            CarReg.Text = Session("RegPlate")
            Dealership.Text = Session("dealership")

            Dim EmailToCustomerBody As String = String.Empty
            Using sr As StreamReader = New StreamReader(Server.MapPath("ToCustomer.html"))
                EmailToCustomerBody = sr.ReadToEnd
                sr.Dispose()
            End Using

            Dim EmailToDealershipBody As String = String.Empty
            Using sr As StreamReader = New StreamReader(Server.MapPath("ToDealer.html"))
                EmailToDealershipBody = sr.ReadToEnd
                sr.Dispose()
            End Using

            Dim db As New COGWebsiteDataBase
            Dim SO As New COGWebsiteSelectObject
            SO.WebsiteEmailFromAddress = True

            Dim WO As New COGWebsiteWhereObject
            WO.WebSites_ID = "in (" & hf.COGGetWebsiteID & ")"

            Dim results As COGWebsiteResults = db.COGWebsiteSearch(SO, WO, Nothing, Nothing, 0, False, 0, False, True)
            Dim WebDetails As COGWebsiteObject = results.Websites.First

            Dim FromAddress As String = WebDetails.WebsiteEmailFromAddress

            Dim att As New List(Of Attachment)

            Dim imageCount As Int16 = 0

            If Not Session("Image1") Is Nothing Then
                att.Add(New Attachment(CType(Session("Image1"), Stream), Session("Image1name").ToString))
                imageCount = imageCount + 1
            End If
            If Not Session("Image2") Is Nothing Then
                att.Add(New Attachment(CType(Session("Image2"), Stream), Session("Image2name").ToString))
                imageCount = imageCount + 1
            End If
            If Not Session("Image3") Is Nothing Then
                att.Add(New Attachment(CType(Session("Image3"), Stream), Session("Image3name").ToString))
                imageCount = imageCount + 1
            End If
            If Not Session("Image4") Is Nothing Then
                att.Add(New Attachment(CType(Session("Image4"), Stream), Session("Image4name").ToString))
                imageCount = imageCount + 1
            End If
            If Not Session("Image5") Is Nothing Then
                att.Add(New Attachment(CType(Session("Image5"), Stream), Session("Image5name").ToString))
                imageCount = imageCount + 1
            End If
            If Not Session("Image6") Is Nothing Then
                att.Add(New Attachment(CType(Session("Image6"), Stream), Session("Image6name").ToString))
                imageCount = imageCount + 1
            End If

            EmailToDealershipBody = Replace(EmailToDealershipBody, "{RegPlate}", Session("RegPlate"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Make}", Session("Make"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Model}", Session("Model"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Version}", Session("Version"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Fuel}", Session("Fuel"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Year}", Session("Year"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Engine}", Session("Engine"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Doors}", Session("Doors"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Colour}", Session("Colour"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Transmission}", Session("Transmission"), , , CompareMethod.Text)
			EmailToDealershipBody = Replace(EmailToDealershipBody, "{PreviousPage}", Session("PreviousPage"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{MOT}", Session("MOT"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Mileage}", Session("Mileage"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Owners}", Session("Owners"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{ServiceHistory}", Session("ServiceHistory"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Finance}", Session("Finance"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Options}", Session("Options"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Condition}", Session("Condition"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Damage}", Session("Damage"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{title}", Session("title"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{firstname}", Session("firstname"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{lastname}", Session("lastname"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{email}", Session("email"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Daytime}", Session("Daytime"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Evening}", Session("Evening"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{OptInPost}", Session("OptInPost"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{OptInText}", Session("OptInText"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{OptInPhone}", Session("OptInPhone"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{OptInEmail}", Session("OptInEmail"), , , CompareMethod.Text)
            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Postcode}", Session("Postcode"), , , CompareMethod.Text)

            If Session("emailChk") Then
                EmailToDealershipBody = Replace(EmailToDealershipBody, "{Preferred}", "Email", , , CompareMethod.Text)
            Else
                EmailToDealershipBody = Replace(EmailToDealershipBody, "{Preferred}", "Phone", , , CompareMethod.Text)
            End If

            EmailToDealershipBody = Replace(EmailToDealershipBody, "{Images}", imageCount, , , CompareMethod.Text)

            EmailToCustomerBody = Replace(EmailToCustomerBody, "{RegPlate}", Session("RegPlate"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Make}", Session("Make"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Model}", Session("Model"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Version}", Session("Version"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Fuel}", Session("Fuel"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Year}", Session("Year"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Engine}", Session("Engine"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Doors}", Session("Doors"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Colour}", Session("Colour"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Transmission}", Session("Transmission"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{PreviousPage}", Session("PreviousPage"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{MOT}", Session("MOT"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Mileage}", Session("Mileage"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Owners}", Session("Owners"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{ServiceHistory}", Session("ServiceHistory"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Finance}", Session("Finance"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Options}", Session("Options"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Condition}", Session("Condition"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Damage}", Session("Damage"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{title}", Session("title"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{firstname}", Session("firstname"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{lastname}", Session("lastname"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{email}", Session("email"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Daytime}", Session("Daytime"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Evening}", Session("Evening"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{OptInPost}", Session("OptInPost"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{OptInText}", Session("OptInText"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{OptInPhone}", Session("OptInPhone"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{OptInEmail}", Session("OptInEmail"), , , CompareMethod.Text)
            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Postcode}", Session("Postcode"), , , CompareMethod.Text)

            If Session("emailChk") Then
                EmailToCustomerBody = Replace(EmailToCustomerBody, "{Preferred}", "Email", , , CompareMethod.Text)
            Else
                EmailToCustomerBody = Replace(EmailToCustomerBody, "{Preferred}", "Phone", , , CompareMethod.Text)
            End If

            EmailToCustomerBody = Replace(EmailToCustomerBody, "{Images}", imageCount, , , CompareMethod.Text)

            If Not Session("dealerid") = "-1" And Not Session("dealerid") = Nothing Then
                DealerID = Session("dealerid")
            End If

			'Send Dealer Email (Dealer Enquiry Type "Valuation Request")
            hf.COGSendEmail(FromAddress, hf.COGGetEmailAddress(DealerID, "Valuation Request", ""), "Valuation Request", EmailToDealershipBody, False, att)
            'Send Customer Email
            hf.COGSendEmail(FromAddress, New String() {Session("email")}, "Valuation Request", EmailToCustomerBody, False)

            SendToBlueskyLMS(EmailToDealershipBody)

            Session.Abandon()
        End If

    End Sub

    Private Sub SendToBlueskyLMS(ByVal p_sEnquiryText As String)

        Dim CogLMSLead As New COGLeadObject
        Dim CogLMSDb As New COGLeadDataBase

        CogLMSLead.WebsiteID = hf.COGGetWebsiteID
        CogLMSLead.DealerID = DealerID
        CogLMSLead.EnquiryType = "Valuation"

        CogLMSLead.ContactTitle = Session("title")
        CogLMSLead.ContactName = Session("firstname")
        CogLMSLead.ContactSurname = Session("lastname")
        CogLMSLead.ContactEmail = Session("email")
        CogLMSLead.ContactTelephone1 = Session("Daytime")
        CogLMSLead.ContactTelephone2 = Session("Evening")

        CogLMSLead.EnquiryText = p_sEnquiryText

        CogLMSLead.ContactOptIn = String.Format("Letter: {0} | SMS: {1} | Phone: {2} | Email: {3}",
                                                GetCheckboxValue(Session("OptInPost")), GetCheckboxValue(Session("OptInText")),
                                                GetCheckboxValue(Session("OptInPhone")), GetCheckboxValue(Session("OptInEmail")))

        CogLMSLead.LeadSource = "Website"
        CogLMSLead.LeadDateTime = DateTime.Now
        CogLMSLead.URLReferral = Request.Url.Scheme & Uri.SchemeDelimiter & Request.Url.Host & Request.RawUrl

        CogLMSDb.COGInsertLeadObject(CogLMSLead)

    End Sub

    Private Function GetCheckboxValue(ByVal p_bCheckboxChecked As Boolean) As String
        If p_bCheckboxChecked Then
            Return "Yes"
        Else
            Return "No"
        End If
    End Function

End Class