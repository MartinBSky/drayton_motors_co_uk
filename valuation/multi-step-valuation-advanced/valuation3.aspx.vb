Imports CarWeb
Imports System.Xml
Imports System.Data

Partial Public Class valuation3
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
                Condition.Text = Session("Condition")
                DamageList.Text = Session("Damage")
            End If

            If DamageList.Text <> "" Then
                Reset.Visible = True
            End If
        End If


    End Sub



    Protected Sub DamageArea_SelectedIndexChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles DamageArea.SelectedIndexChanged

	if damagearea.selectedindex=0 then
		theimage.imageurl="https://bluesky.sirv.com/Global/Assets/Images/dynamic-forms/default.gif"
	else
		theimage.imageurl="https://bluesky.sirv.com/Global/Assets/Images/dynamic-forms/" & replace(damagearea.selectedvalue," ","-") & ".gif"
'f.cogalert(page,theimage.imageurl)
	end if

    End Sub





    Protected Sub btnRegNoLookup_Click(ByVal sender As Object, ByVal e As EventArgs) Handles DaNext.Click

        Session("Condition") = Condition.Text

        Dim filepost As Boolean = True
        Dim fileType As Boolean = True


        If image1.HasFile And image1.PostedFile.ContentLength > 3145728 Then
            filepost = False
        End If
        If image2.HasFile And image2.PostedFile.ContentLength > 3145728 Then
            filepost = False
        End If
        If image3.HasFile And image3.PostedFile.ContentLength > 3145728 Then
            filepost = False
        End If
        If image4.HasFile And image4.PostedFile.ContentLength > 3145728 Then
            filepost = False
        End If
        If image5.HasFile And image5.PostedFile.ContentLength > 3145728 Then
            filepost = False
        End If
        If image6.HasFile And image6.PostedFile.ContentLength > 3145728 Then
            filepost = False
        End If


        If filepost Then
            If image1.HasFile Then
                Session("Image1") = image1.PostedFile.InputStream
                Session("Image1name") = image1.FileName
            End If
            If image2.HasFile Then
                Session("Image2") = image2.PostedFile.InputStream
                Session("Image2name") = image2.FileName
            End If
            If image3.HasFile Then
                Session("Image3") = image3.PostedFile.InputStream
                Session("Image3name") = image3.FileName
            End If
            If image4.HasFile Then
                Session("Image4") = image4.PostedFile.InputStream
                Session("Image4name") = image4.FileName
            End If
            If image5.HasFile Then
                Session("Image5") = image5.PostedFile.InputStream
                Session("Image5name") = image5.FileName
            End If
            If image6.HasFile Then
                Session("Image6") = image6.PostedFile.InputStream
                Session("Image6name") = image6.FileName
            End If

            Session("Damage") = DamageList.Text

            Response.Redirect("valuation4.aspx")
        Else
            f.COGAlert(Page, "File size was too large!")
        End If

    End Sub

   Protected Sub DaPrev_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles DaPrev.Click
        Response.Redirect("default.aspx")
    End Sub

    Protected Sub AddDamage_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles AddDamage.Click
        
		If DamageArea.SelectedIndex <> 0 And DamageType.SelectedIndex <> 0 Then

            DamageList.Text = DamageList.Text & "<li>" & DamageType.SelectedValue & " - " & DamageArea.SelectedValue & "</li>"

			DamageArea.SelectedIndex = 0
			DamageType.SelectedIndex = 0
        End If

        If DamageList.Text <> "" Then
            Reset.Visible = True
        End If

    End Sub

    Protected Sub Reset_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles Reset.Click
        DamageList.Text = ""
        Reset.Visible = False
    End Sub
End Class