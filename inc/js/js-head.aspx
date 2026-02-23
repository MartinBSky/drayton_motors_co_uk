<script>
  console.log('js-head.aspx');
  window.bsk = {
    pageType: 'default'
  }
</script>
<script>
  partytown = {
    forward: ['dataLayer.push']
  };
</script>
<script>
  /* Partytown 0.8.1 - MIT builder.io */
!function(t,e,n,i,o,r,a,s,d,c,l,p){function u(){p||(p=1,"/"==(a=(r.lib||"/~partytown/")+(r.debug?"debug/":""))[0]&&(d=e.querySelectorAll('script[type="text/partytown"]'),i!=t?i.dispatchEvent(new CustomEvent("pt1",{detail:t})):(s=setTimeout(f,1e4),e.addEventListener("pt0",w),o?h(1):n.serviceWorker?n.serviceWorker.register(a+(r.swPath||"partytown-sw.js"),{scope:a}).then((function(t){t.active?h():t.installing&&t.installing.addEventListener("statechange",(function(t){"activated"==t.target.state&&h()}))}),console.error):f())))}function h(t){c=e.createElement(t?"script":"iframe"),t||(c.style.display="block",c.style.width="0",c.style.height="0",c.style.border="0",c.style.visibility="hidden",c.setAttribute("aria-hidden",!0)),c.src=a+"partytown-"+(t?"atomics.js?v=0.8.1":"sandbox-sw.html?"+Date.now()),e.querySelector(r.sandboxParent||"body").appendChild(c)}function f(n,o){for(w(),i==t&&(r.forward||[]).map((function(e){delete t[e.split(".")[0]]})),n=0;n<d.length;n++)(o=e.createElement("script")).innerHTML=d[n].innerHTML,o.nonce=r.nonce,e.head.appendChild(o);c&&c.parentNode.removeChild(c)}function w(){clearTimeout(s)}r=t.partytown||{},i==t&&(r.forward||[]).map((function(e){l=t,e.split(".").map((function(e,n,i){l=l[i[n]]=n+1<i.length?"push"==i[n+1]?[]:l[i[n]]||{}:function(){(t._ptf=t._ptf||[]).push(i,arguments)}}))})),"complete"==e.readyState?u():(t.addEventListener("DOMContentLoaded",u),t.addEventListener("load",u))}(window,document,navigator,top,window.crossOriginIsolated);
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

<COG:WebsiteInfoLiteral runat="server" ID="Website_Name" DataField="WebsiteName" Visible="false" />
<COG:WebsiteInfoLiteral runat="server" ID="Website_Url" DataField="WebsiteURL" Visible="false" />

<!--#include file="/inc/tracking/schema/schema-general.aspx" -->

<%
  'Cookie Compliance Literals'
%>
<COG:CookiePreferencesLiteral runat="server" ID="CookiePreferencesExpiryDays" DataField="CookiePreferencesExpiryDays" Visible="false"/>
<COG:CookiePreferencesLiteral runat="server" ID="CollectVisitorsCookieConsent" DataField="CollectVisitorsCookieConsent" Visible="false"/>
<COG:CookiePreferencesLiteral runat="server" ID="CookieNoticeText" DataField="CookieNoticeText" Visible="false"/>
<COG:CookiePreferencesLiteral runat="server" ID="EssentialCookieText" DataField="EssentialCookieText" Visible="false"/>
<COG:CookiePreferencesLiteral runat="server" ID="NonEssentialCookieText" DataField="NonEssentialCookieText" Visible="false"/>
<COG:CookiePreferencesLiteral runat="server" ID="AllowVisitorsToDisableNonEssentialCookies" DataField="AllowVisitorsToDisableNonEssentialCookies" Visible="false"/>
<COG:CookiePreferencesLiteral runat="server" ID="NonEssentialCookiesDisabledByDefault" DataField="NonEssentialCookiesDisabledByDefault" Visible="false"/>
<COG:CookiePreferencesLiteral runat="server" ID="NonEssentialCookies" DataField="NonEssentialCookies" Visible="false"/>
<COG:CookiePreferencesLiteral runat="server" ID="TrackAnonymousVisitors" DataField="TrackAnonymousVisitors" Visible="false"/>
<COG:CookiePreferencesLiteral runat="server" ID="PermanentCookieNotice" DataField="PermanentCookieNotice" Visible="false"/>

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
%>

<script runat="server">
  Function include(ByVal franchise As String, ByVal relPath As String) As String
      Dim includePath As String = String.Format("/{0}/{1}", franchise, relPath).replace("//", "/")
      Response.WriteFile(includePath)
  End Function
</script>

<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->