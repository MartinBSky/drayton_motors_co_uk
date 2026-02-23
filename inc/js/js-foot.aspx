<!--#include file="/inc/bluesky-elements/templates.aspx" -->
<!--#include file="/inc/js/js-vendor.aspx" -->

<!--#include file="/inc/foot/webpack.aspx" -->


<% If Request.Url.AbsoluteUri.Contains("localhost") Or Request.Url.AbsoluteUri.Contains("dev.cogplatform") Then %>
    <!--#include file="/devtool/index.html" -->
<% End If %>
