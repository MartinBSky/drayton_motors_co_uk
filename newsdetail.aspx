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
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title></title>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <COG:SEOCanonical runat="server" />
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.dataLayer.push({
      'pageType': 'News Details'
    });

    window.bsk = {pageType: 'News Details'}
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <COG:COGShowData_V1 ID="COGShowData_V1"
            runat="server"
            PageType="NewsItemPage" />
        <asp:Literal runat="server"
            ID="Title"
            Visible="false" />
        <% dim PageURL = HttpContext.Current.Request.Url.AbsoluteUri %>
        <!--#include file="/inc/components/header.aspx" -->
        <main class="main"
            id="main">
            <div class="container">
                <div class="row">
                    <div class="col">
                        <h1><%=Title.Text %></h1>
                        <p><small>Added:
                                <asp:Literal ID="StartDate"
                                    runat="server" />
                            </small></p>
                        <div class="offer-article js-table-wrap">
                            <asp:Literal ID="Body"
                                runat="server" />
                        </div>
                        <a class="btn btn-primary"
                            href="/contact-us/?Enquiry_Type=General Enquiry&amp;Referral_Url=<%=PageURL %>&amp;Interest=<%=Title.Text %>">Enquire</a>
                    </div><!-- Col End -->
                </div><!-- Row End -->
            </div><!-- Container End -->
            <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>