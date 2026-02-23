Imports CarWeb
Imports System.Data
Imports System.Xml
Imports COG

Partial Class ServiceBooking
    Inherits System.Web.UI.Page

	Dim hf As New CogHelperFunctions
	
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

		If Not Page.IsPostBack Then
			If Request.QueryString("Interested") <> Nothing Then  
          		txtInterested.Text = Request.Querystring("Interested").ToString() 
    		End If

            If Not Request("Registration") Is Nothing Then
                txtRegNo.Text = Request("Registration")
            End If

            If Not Request("Mileage") Is Nothing Then
                txtMileage.Text = Request("Mileage")
            End If
            
			'TEMP load defaults to skip validation
			'txtRegNo.Text = "PJ59BXY"
			'txtMake.Text = "VAUXHALL"
			'txtModel.Text = "CORSA"
			'txtYear.Text = "2009"
			'txtFuel.Text = "PETROL"
			'txtMileage.Text = "15000"
			'txtSurname.Text = "Saunders"
			'txtPostCode.Text = "CV62BX"
			'txtAddress1.Text = "27 Duncroft Ave"
			'txtTelephone.Text = "0987654321"
			'txtEmail.Text = "###"
			
			PopulateDealerDropDown()
			
		End If
		
		lbAddresses.Attributes.Add("onclick", "txtAddress1.value = (this.options[this.selectedIndex].value);")
		
    End Sub

	Protected Sub btnRegNoLookup_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnRegNoLookup.Click

        'CarWeb VRM lookup
	Dim clientName As String = Request.ServerVariables("HTTP_HOST")
        Try
            Dim reg As String = Replace(Trim(txtRegNo.Text), " ", "")
            Dim cw As CarweBVRRWebService = New CarweBVRRWebService
			Dim result As System.Xml.XmlNode
            If clientName.ToUpper.Contains("LOCALHOST") Or clientName.ToUpper.Contains(".DEV.COGPLATFORM") Then
                result = cw.strB2BGetVehicleByVRM(ConfigurationManager.AppSettings.Item("CarWeb_UserName").ToString, ConfigurationManager.AppSettings.Item("CarWeb_Password").ToString, clientName, "Value My Car", ConfigurationManager.AppSettings.Item("CarWeb_1Key").ToString, reg, ConfigurationManager.AppSettings.Item("CarWeb_VersionDev").ToString)
            Else
                result = cw.strB2BGetVehicleByVRM(ConfigurationManager.AppSettings.Item("CarWeb_UserName").ToString, ConfigurationManager.AppSettings.Item("CarWeb_Password").ToString, clientName, "Value My Car", ConfigurationManager.AppSettings.Item("CarWeb_1Key").ToString, reg, ConfigurationManager.AppSettings.Item("CarWeb_Version").ToString)
            End If
            Dim ds As DataSet = New DataSet

            result = result.Item("DataArea")
            If result.InnerXml.Contains("DVLA_Make") Then
                result = result.Item("Vehicles")
                result = result.Item("Vehicle")
                Dim Node As XmlNode = result
                If Not Node Is Nothing And Node.InnerXml.Length > 0 Then
                    Dim reader As XmlTextReader = New XmlTextReader(Node.OuterXml, XmlNodeType.Element, Nothing)
                    ds.ReadXml(reader)
                End If
            End If

            If ds.Tables.Count > 0 Then

                txtMake.Text = ds.Tables(0).Rows(0)("Combined_Make").ToString
                txtModel.Text = ds.Tables(0).Rows(0)("ModelRangeDescription").ToString
                txtYear.Text = ds.Tables(0).Rows(0)("DVLAYearOfManufacture").ToString
                txtFuel.Text = ds.Tables(0).Rows(0)("FuelType").ToString

                lblRegNotFound.Visible = False

            Else
                lblRegNotFound.Visible = True
            End If

        Catch ex As Exception
            Response.Write(ex.InnerException)
        End Try

    End Sub
	
	Private Sub btnPostCodeLookup_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnPostCodeLookup.Click

        Dim lookup As New PostCode.Lookup

        Dim address As PostCode.Address

        Try

            address = lookup.getAddress("1059", "50arirus", txtPostCode.Text)

            If "" & address.Town <> "" Then
                populateform(address)
            End If

        Catch ex As Exception
            Response.Write(Err.Description)
        End Try

    End Sub

    Private Sub populateform(ByRef address As PostCode.Address)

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
        txtCounty.Text = "" & address.County
        txtTown.Text = "" & address.Town

    End Sub
	
	Private Sub PopulateDealerDropDown()

        Dim db As New COGDealerDataBase
        Dim SO As New COGDealerSelectObject
        SO.DealershipName = True
        SO.Dealerships_ID = True
        Dim WO As New COGDealerWhereObject
        WO.Dealerships_ID = "IN (" & hf.COGGetDealerIDs & ")"
        WO.DealershipName = "<> 'Body Shop'"

        Dim OO As New COGDealerOrderByObject
        OO.DealershipName = 1

        Dim results As COGDealerResults = db.COGDealerSearch(SO, WO, OO, Nothing, 0, False, 0, False, True)





        ddlDealers.DataSource = results.Dealers
        ddlDealers.DataTextField = "DealershipName"
        ddlDealers.DataValueField = "Dealerships_ID"
        ddlDealers.DataBind()

        ddlDealers.Items.Insert(0, New ListItem("Please Select...", "0"))

    End Sub


	
    Protected Sub btnSubmit_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnSubmit.Click

		SendEmail()

        Dim queryString As New StringBuilder

        queryString.Append("?Enquiry_Type=Valuation")

        If (Not ddlDealers.SelectedItem Is Nothing) Then
            queryString.Append("&Dealership=" & ddlDealers.SelectedItem.Text)
        End If

        If (txtMake.Text <> "") Then
            queryString.Append("&currentMake=" & txtMake.Text)
        End If

        If (txtModel.Text <> "") Then
            queryString.Append("&currentModel=" & txtModel.Text)
        End If

        If (txtFuel.Text <> "") Then
            queryString.Append("&currentFuel=" & txtFuel.Text)
        End If

        If (txtRegNo.Text <> "") Then
            queryString.Append("&currentReg=" & txtRegNo.Text)
        End If

        Response.Redirect("/thankyou.aspx" & queryString.ToString())
        'pnlStep1.Visible = False
        'pnlThankYou.Visible = True

    End Sub

	
	

	
	

	Private Sub SendEmail()
		Dim strDealerEmailBody As New StringBuilder
        Dim strClientEmailBody As New StringBuilder

        With strDealerEmailBody

            '.Append("<p>Thank you for your valuation with ###. Below is confirmation of all your details, one of our team will be in touch with you as soon as possible.</p>")

			.Append("<p><strong>About Your Car</strong></p>")
            .Append("<table width=""700px"">")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your registration:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtRegNo.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Vehicle make:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtMake.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Vehicle model:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtModel.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Vehicle year:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtYear.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Vehicle fuel type:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtFuel.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Vehicle mileage:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtMileage.Text & "</td>")
            .Append("</tr>")
            .Append("</table><br />")
			
			
			.Append("<p><strong>Interested in</strong></p>")
            .Append("<table width=""700px"">")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Vehicle information:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtInterested.Text & "</td>")
            .Append("</tr>")
			.Append("</table><br />")
			
			
            .Append("<p><strong>About You</strong></p>")
            .Append("<table width=""700px"">")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your title:</td>")
            .Append("<td width=""280"" valign=""top"">" & ddlTitle.SelectedItem.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your forename:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtForename.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your surname:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtSurname.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your postcode:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtPostCode.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your address line 1:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtAddress1.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your address line 2:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtAddress2.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your town:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtTown.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your county:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtCounty.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your telephone number:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtTelephone.Text & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your email address:</td>")
            .Append("<td width=""280"" valign=""top"">" & txtEmail.Text & "</td>")
            .Append("</tr>")
			.Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Your prefered branch:</td>")
			.Append("<td width=""280"" valign=""top"">" & ddlDealers.SelectedItem.Text & "</td>")
            .Append("</tr>")
            .Append("</table><br />")

            .Append("<p><strong>Your Contact Consent</strong></p>")
            .Append("<table width=""700px"">")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Contact via Letter?:</td>")
            .Append("<td width=""280"" valign=""top"">" & GetCheckboxValue(chkPost.Checked) & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Contact via SMS?:</td>")
            .Append("<td width=""280"" valign=""top"">" & GetCheckboxValue(chkText.Checked) & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Contact via Phone?:</td>")
            .Append("<td width=""280"" valign=""top"">" & GetCheckboxValue(chkPhone.Checked) & "</td>")
            .Append("</tr>")
            .Append("<tr>")
            .Append("<td width=""230"" valign=""top"">Contact via Email?:</td>")
            .Append("<td width=""280"" valign=""top"">" & GetCheckboxValue(chkEmail.Checked) & "</td>")
            .Append("</tr>")
            .Append("</table><br />")

        End With
		
		 With strClientEmailBody

            .Append("<p>Thank you for your valuation with Hawkins. Below is confirmation of all your details, one of our team will be in touch with you as soon as possible.</p>")
			.Append(strDealerEmailBody)

        End With

        Dim db As New COGWebsiteDataBase
        Dim SO As New COGWebsiteSelectObject
        SO.WebsiteEmailCustomerSubject = True
        SO.WebsiteEmailDealershipSubject = True
        SO.WebsiteEmailFromAddress = True

        Dim WO As New COGWebsiteWhereObject
        WO.WebSites_ID = "IN (" & hf.COGGetWebsiteID & ")"

        Dim results As COGWebsiteResults = db.COGWebsiteSearch(SO, WO, Nothing, Nothing, 0, False, 0, False, False)
        Dim WebDetails As COGWebsiteObject = results.Websites.First

        Dim ClientAddress As String() = {txtEmail.Text}
        Dim FromAddress As String = txtEmail.Text   'WebDetails.WebsiteEmailFromAddress

        SendToBlueskyLMS()

        hf.COGSendEmail(FromAddress, hf.COGGetEmailAddress(ddlDealers.SelectedValue, "Valuation"), "Valuation Enquiry", strDealerEmailBody.ToString)
        'hf.COGSendEmail(FromAddress, {"###@blueskyinteractive.co.uk"}, "Valuation", strEmailBody.ToString)
        hf.COGSendEmail(FromAddress, ClientAddress, "Valuation", strClientEmailBody.ToString)


    End Sub
	
	Private Function GetCheckboxValue(ByVal p_bCheckboxChecked As Boolean) As String
	
		If p_bCheckboxChecked = True Then
			Return "Yes"
		Else
			Return "No"
		End If
	
	End Function
	
	Private Function GetTextBoxValue(ByVal p_sTextBoxValue As String) As String
	
		If p_sTextBoxValue = "" Then
			Return "None"
		Else
			Return p_sTextBoxValue
		End If
	
	End Function

    Private Sub SendToBlueskyLMS()

        Dim CogLMSLead As New COGLeadObject
        Dim CogLMSDb As New COGLeadDataBase

        CogLMSLead.WebsiteID = hf.COGGetWebsiteID(True)
        CogLMSLead.DealerID = ddlDealers.SelectedValue
        CogLMSLead.EnquiryType = "Valuation"

        CogLMSLead.ContactTitle = ddlTitle.SelectedItem.Text
        CogLMSLead.ContactName = txtForename.Text
        CogLMSLead.ContactSurname = txtSurname.Text
        CogLMSLead.ContactEmail = txtEmail.Text
        CogLMSLead.ContactTelephone1 = txtTelephone.Text
        CogLMSLead.EnquiryText = String.Format("Valuation Request - Reg: {0}, Vehicle: {1} {2}, Year: {3}, Fuel Type: {4}, Mileage: {5} Vehicle Interested In: {6}", txtRegNo.Text, txtMake.Text, txtModel.Text, txtYear.Text, txtFuel.Text, txtMileage.Text, txtInterested.Text)

        CogLMSLead.ContactOptIn = String.Format("Letter: {0} | SMS: {1} | Phone: {2} | Email: {3}",
                                                GetCheckboxValue(chkPost.Checked), GetCheckboxValue(chkText.Checked),
                                                GetCheckboxValue(chkPhone.Checked), GetCheckboxValue(chkEmail.Checked))

        CogLMSLead.LeadSource = "Website"
        CogLMSLead.LeadDateTime = DateTime.Now
        CogLMSLead.URLReferral = Request.Url.Scheme & Uri.SchemeDelimiter & Request.Url.Host & Request.RawUrl

        CogLMSDb.COGInsertLeadObject(CogLMSLead)
    End Sub

End Class
