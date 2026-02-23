<script>
  window.bsk = {
    pageType: 'default'
  }
</script>
<!--[if lt IE 9]>
<script>
  document.createElement('figure');
  document.createElement('details');
  document.createElement('figcaption');
  document.createElement('main');
  document.createElement('header');
  document.createElement('nav');
  document.createElement('section');
  document.createElement('article');
  document.createElement('aside');
  document.createElement('footer');
</script>
<![endif]-->
<COG:WebsiteInfoLiteral runat="server"
    ID="Website_Name"
    DataField="WebsiteName"
    Visible="false" />
<COG:WebsiteInfoLiteral runat="server"
    ID="Website_Url"
    DataField="WebsiteURL"
    Visible="false" />
<!--#include file="/inc/tracking/schema/schema-general.aspx" -->
<%
  'Cookie Compliance Literals'
%>
<COG:CookiePreferencesLiteral runat="server"
    ID="CookiePreferencesExpiryDays"
    DataField="CookiePreferencesExpiryDays"
    Visible="false" />
<COG:CookiePreferencesLiteral runat="server"
    ID="CollectVisitorsCookieConsent"
    DataField="CollectVisitorsCookieConsent"
    Visible="false" />
<COG:CookiePreferencesLiteral runat="server"
    ID="CookieNoticeText"
    DataField="CookieNoticeText"
    Visible="false" />
<COG:CookiePreferencesLiteral runat="server"
    ID="EssentialCookieText"
    DataField="EssentialCookieText"
    Visible="false" />
<COG:CookiePreferencesLiteral runat="server"
    ID="NonEssentialCookieText"
    DataField="NonEssentialCookieText"
    Visible="false" />
<COG:CookiePreferencesLiteral runat="server"
    ID="AllowVisitorsToDisableNonEssentialCookies"
    DataField="AllowVisitorsToDisableNonEssentialCookies"
    Visible="false" />
<COG:CookiePreferencesLiteral runat="server"
    ID="NonEssentialCookiesDisabledByDefault"
    DataField="NonEssentialCookiesDisabledByDefault"
    Visible="false" />
<COG:CookiePreferencesLiteral runat="server"
    ID="NonEssentialCookies"
    DataField="NonEssentialCookies"
    Visible="false" />
<COG:CookiePreferencesLiteral runat="server"
    ID="TrackAnonymousVisitors"
    DataField="TrackAnonymousVisitors"
    Visible="false" />
<COG:CookiePreferencesLiteral runat="server"
    ID="PermanentCookieNotice"
    DataField="PermanentCookieNotice"
    Visible="false" />
<script>
  // set cookie prefences
  var CookiePreferencesExpiryDays = <%=CookiePreferencesExpiryDays.Text%>; // expiry days
</script>
<%
'Create a session property and assign it the brand name when on brand pages, and assign empty string if on group'
'For this script to work you must add all franchises to the siteFranchises array below e.g {"mercedes-benz", "fiat", "mg"}'

'create array of franchises'
Dim siteFranchises() As String = {"mercedes-benz","mazda"}

Dim isFranchisePage As Boolean = False
Session("brand") = ""
Dim regex As Regex = New Regex("/(.*?/)")
Dim matchRawUrl As Match = regex.Match(Request.RawUrl)


'loop through each franchise and if it is found set isFranchisePage to True'
For Each franchise As String In siteFranchises
    If LCase(matchRawUrl.Groups(1).Value).Contains(franchise) Then
        isFranchisePage = True
        Exit For
    End If
Next

If isFranchisePage <> False Then
Session("brand") = If( Len(matchRawUrl.Groups(1).Value) > 1, matchRawUrl.Groups(1).Value.replace("/", ""), "")
End If
Session("siteFranchises") = siteFranchises
%>
<script runat="server">
  Function include(ByVal franchise As String, ByVal relPath As String) As String
      Dim includePath As String = String.Format("/{0}/{1}", franchise, relPath).replace("//", "/")
      Response.WriteFile(includePath)
  End Function
</script>
<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->
<!--#include file="/inc/modules/template-logic/modify-and-render-cms-grid.aspx" -->