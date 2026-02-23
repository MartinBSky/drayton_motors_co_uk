<script>
  window.dataLayer = window.dataLayer || [];
  window.dataLayer.push({
    'dataLayerLoad': true,
    <% If Request.QueryString("enquirytype") <> "" Then %>
    'enquiryType': '<%=Replace(Request.QueryString("enquirytype"), "-1", "")%>',
    <% End If %>
    <% If Request.QueryString("enquiry_type") <> "" Then %>
    'enquiryType': '<%=Replace(Request.QueryString("enquiry_type"), "-1", "")%>',
    <% End If %>
    <% If Request.QueryString("dealerid") <> "" Then %>
    'dealer': '<%=Replace(Request.QueryString("dealerid"), "-1", "")%>',
    <% End If %>
    <% If Request.QueryString("postoptin") <> "" Then %>
    'postOptIn': '<%=Replace(Request.QueryString("postoptin"), "-1", "")%>',
    <% End If %>
    <% If Request.QueryString("smsoptin") <> "" Then %>
    'smsOptIn': '<%=Replace(Request.QueryString("smsoptin"), "-1", "")%>',
    <% End If %>
    <% If Request.QueryString("phoneoptin") <> "" Then %>
    'phoneOptIn': '<%=Replace(Request.QueryString("phoneoptin"), "-1", "")%>',
    <% End If %>
    <% If Request.QueryString("emailoptin") <> "" Then %>
    'emailOptIn': '<%=Replace(Request.QueryString("emailoptin"), "-1", "")%>',
    <% End If %>
    'vehicle' : [{
      <% If Request.QueryString("make") <> "" Then %>
      'make': '<%=Replace(Request.QueryString("make"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("model") <> "" Then %>
      'model': '<%=Replace(Request.QueryString("model"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("reg") <> "" Then %>
      'reg': '<%=Replace(Request.QueryString("reg"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("price") <> "" Then %>
      'price': '<%=Replace(Request.QueryString("price"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("interest") <> "" Then %>
      'interest': '<%=Replace(Request.QueryString("interest"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("currentmake") <> "" Then %>
      'currentMake': '<%=Replace(Request.QueryString("currentmake"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("currentmodel") <> "" Then %>
      'currentModel': '<%=Replace(Request.QueryString("currentmodel"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("currentversion") <> "" Then %>
      'currentVersion': '<%=Replace(Request.QueryString("currentversion"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("currentfuel") <> "" Then %>
      'currentFuel': '<%=Replace(Request.QueryString("currentfuel"), "-1", "")%>',
      <% End If %>
      <% If Request.QueryString("currentreg") <> "" Then %>
      'currentReg': '<%=Replace(Request.QueryString("currentreg"), "-1", "")%>'
      <% End If %>
    }]
  });
</script>