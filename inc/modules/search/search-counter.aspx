<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<!DOCTYPE HTML
    PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "https://www.w3.org/TR/html4/loose.dtd">
<html>

<head id="Head1"
    runat="server">
    <title></title>
</head>

<body v-cloak>
    <form id="form1"
        runat="server"
        name="form1">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <asp:UpdatePanel ID="DDUpdate"
            runat="server"
            UpdateMode="Conditional"
            RenderMode="Inline">
            <ContentTemplate>
                <span id="count">
                    <COG:COGDynamicNumberOfResults_V1 ID="COGDynamicNumberOfResults_V1"
                        runat="server" />
                </span>
            </ContentTemplate>
        </asp:UpdatePanel>
    </form>
</body>

</html>