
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

<!-- jQuery CDN -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<!-- jQuery local fallback -->
<script>window.jQuery || document.write('<script src="/vendor/jquery/jquery-3.3.1.min.js"><\/script>')</script>

<!-- jQuery Migrate - for plugins using older versions of jQuery -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery-migrate/3.0.1/jquery-migrate.min.js"></script>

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