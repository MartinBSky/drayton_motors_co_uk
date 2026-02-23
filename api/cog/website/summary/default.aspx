<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js"><!--<![endif]-->

<head runat="server">
    <title>Used Vehicle Details JSON</title>
</head>
<form id="form1"
    runat="server">
    <asp:ScriptManager ID="ScriptManager1"
        runat="server"></asp:ScriptManager>
    <% Dim hf As New CogHelperFunctions %>
    <COG:WebsiteInfoLiteral runat="server"
        ID="Website_Name"
        DataField="WebsiteName"
        visible="false" />
    <COG:WebsiteInfoLiteral runat="server"
        ID="Website_Url"
        DataField="WebsiteURL"
        visible="false" />
    <COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResults_V1"
        runat="server"
        visible="false" />
    <script bsk-data-response="details"
        type="application/json">
        {
            "website": {
                "name": <%=hf.ToJson(Website_Name.Text)%>,
                "url": <%=hf.ToJson(Website_Url.Text)%>
            },
            "stock": {
                "total": <%=hf.ToJson(COGDynamicNumberOfResults_V1.NumberOfResults)%>
            },
            "tracking": {
                "gtm": <%=hf.ToJson(HttpContext.Current.Application("GTM-ID"))%>
            },
            "dealerships": []
        }
     </script>
</form>

</html>