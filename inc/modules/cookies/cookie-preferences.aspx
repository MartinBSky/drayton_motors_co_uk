<%
' Include file used when AllowVisitorsToDisableNonEssentialCookies is NOT Active '
' Example usage: /cookies/preferences/ '
%>
<div class="row">
    <!-- start: essential cookies -->
    <div class="col-12 col-lg-6">
        <div class="cookie-option">
            <h5>Essential cookies</h5>
            <p><%=EssentialCookieText.Text%></p>
            <p class="alert alert-success">Essential cookies are enabled.</p>
        </div>
    </div>
    <!-- end: essential cookies -->
    <!-- start: non-essential cookies -->
    <div class="col-12 col-lg-6">
        <div class="cookie-option">
            <h5>Non-essential cookies</h5>
            <p><%=NonEssentialCookieText.Text%></p>
            <p class="alert alert-success">Non-Essential cookies are enabled.</p>
        </div>
    </div>
    <!-- end: non-essential cookies -->
</div>