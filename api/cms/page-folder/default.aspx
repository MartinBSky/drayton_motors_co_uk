<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>



<form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <%

    Dim hf As New CogHelperFunctions
    Dim qString As String = Request.QueryString("page_folder")
    Dim _cogCmsPageFolder As CogCmsPageFolderModel = CmsPagesService.GetPageFolder(qString)
    Dim encodedString As String = HttpUtility.HtmlEncode(_cogCmsPageFolder.Grid)

    %>

    <script bsk-data-response="details" type="application/json">
        {
            "title": <%= hf.ToJson (_cogCmsPageFolder.Title) %>,
            "grid" : <%= hf.ToJson(Trim(encodedString.replace("""", "&quot;"))) %>,
            "image": <%= hf.ToJson (_cogCmsPageFolder.Image) %>,
            "listImage" : <%= hf.ToJson (_cogCmsPageFolder.ListImage) %>,
            "template" : <%= hf.ToJson (_cogCmsPageFolder.Template) %>,
            "subPages" : [
            <% For Each subPage As CogCmsPageModelForList In _cogCmsPageFolder.SubPages %>
                {
                    "title" : <%= hf.ToJson (subPage.Title) %>,
                    "url" : <%= hf.ToJson (subPage.Url) %>,
                    "synopsis" : <%= hf.ToJson (subPage.Synopsis) %>,
                    "image" : <%= hf.ToJson (subPage.Image) %>
                }   <% If Not subPage.Equals(_cogCmsPageFolder.SubPages.Last) Then %>,<% End If %>
            <% Next %>
            ],
            "cogCmsSeoDto" : {
                "canonicalLink" : <%= hf.ToJson (_cogCmsPageFolder.SeoInformation.CanonicalLink) %>,
                "metaDescription" : <%= hf.ToJson (_cogCmsPageFolder.SeoInformation.MetaDescription) %>,
                "metaTitle" : <%= hf.ToJson (_cogCmsPageFolder.SeoInformation.MetaTitle) %>
            }
        }

    </script>

</form>