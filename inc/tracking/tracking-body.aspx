<%
  'File that contains website tracking that is required to be positioned after the opening <body> tag'
%>
<% If NonEssentialCookies.Active Then %>
<!-- Google Tag Manager (noscript) -->
<noscript><iframe src="https://www.googletagmanager.com/ns.html?id=<%=HttpContext.Current.Application("GTM-ID")%>"
        height="0"
        width="0"
        style="display:none;visibility:hidden"></iframe></noscript>
<!-- End Google Tag Manager (noscript) -->
<% End If %>