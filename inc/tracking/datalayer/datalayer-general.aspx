<%
  ' GTM dataLayer file to be included on every page of the website. '
  ' Used to check for URL query strings for PPC campaigns, gclid, COGDN. '
  ' Used to check view port sizes. '
%>
<script>
  window.dataLayer = window.dataLayer || [];
  window.dataLayer.push({
    'dataLayerLoad': true,
    'viewPort' : [{
      'width' : Math.max(document.documentElement.clientWidth, window.innerWidth || 0),
      'height' : Math.max(document.documentElement.clientHeight, window.innerHeight || 0),
    }],
    <% If Request.QueryString("ppc") <> "" Then %>
    'ppc': '<%=Replace(Request.QueryString("ppc"), "-1", "")%>',
    <% End If %>
    <% If Request.QueryString("gclid") <> "" Then %>
    'gclid': '<%=Replace(Request.QueryString("gclid"), "-1", "")%>',
    <% End If %>
    <% If Request.QueryString("cogdn") <> "" Then %>
    'cogdn': '<%=Replace(Request.QueryString("cogdn"), "-1", "")%>',
    <% End If %>
    <% If Request.QueryString("cogpostcode") <> "" Then %>
    'cogPostcode': '<%=Replace(Request.QueryString("cogpostcode"), "-1", "")%>',
    <% End If %>
  });

  // key-text tracking for CMS
  window.addEventListener('DOMContentLoaded', (event) => {
    var keyTextEls = document.querySelectorAll(".tracking__key-text");
    if (keyTextEls.length !== 0){
      var keyTextArray = [];
      for (var i = 0; i < keyTextEls.length; i++) {
        keyTextArray.push(keyTextEls[i].innerHTML);
      }
      window.dataLayer.push({
        'trackingKeyText' : keyTextArray
      });
    }
  });
</script>