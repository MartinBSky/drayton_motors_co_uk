<%
  'File that contains website tracking that is required to be positioned in the <head> tag'
%>

<!--#include file="/inc/tracking/datalayer/datalayer-general.aspx" -->

<% If NonEssentialCookies.Active Then %>

<!-- Google Tag Manager -->
<script>(function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start':
new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0],
j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src=
'https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);
})(window,document,'script','dataLayer','GTM-KRMTV66');</script>
<!-- End Google Tag Manager -->

<% Else If TrackAnonymousVisitors.Active Then %>

  <script>
    $.post("/cog/trackanonymous?url=" + window.location.href + '&referrer=' + document.referrer);
  </script>

<% End If %>