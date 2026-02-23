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
    <title><%=Title.Text%> | Career Details</title>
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
      'pageType': 'Careers Detail'
    });

    window.bsk = {pageType: 'Careers Detail'}
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <COG:COGShowData_V1 ID="COGShowData_V11"
            runat="server"
            PageType="JobDetailsPage" />
        <asp:Literal runat="server"
            ID="DealerID"
            Visible="false" />
        <asp:Literal runat="server"
            ID="Category"
            Visible="false" />
        <asp:Literal runat="server"
            ID="Title"
            Visible="false" />
        <asp:Literal runat="server"
            ID="Location"
            Visible="false" />
        <asp:Literal runat="server"
            ID="Salary"
            Visible="false" />
        <asp:Literal runat="server"
            ID="Department"
            Visible="false" />
        <asp:Literal runat="server"
            ID="Benefits"
            Visible="false" />
        <asp:Literal runat="server"
            ID="WorkingHours"
            Visible="false" />
        <asp:Literal runat="server"
            ID="ContactEmail"
            Visible="false" />
        <asp:Literal runat="server"
            ID="DrivingLicenceRequired"
            Visible="false" />
        <!--#include file="/inc/components/header.aspx" -->
        <div class="container">
            <main class="main">
                <div class="row">
                    <div class="col">
                        <h1><%=Title.Text%>, <%=Location.Text%></h1>
                        <h2>Salary: &pound;<%=Salary.Text%></h2>
                        <p><strong>Driver Licence Required:</strong> <span class="licence"><%=DrivingLicenceRequired.Text%><span></span></p>
                        <div class="js-table-wrap">
                            <asp:Literal ID="Body"
                                runat="server" />
                        </div>
                        <p><small>Added:
                                <asp:Literal ID="StartDate"
                                    runat="server" />
                            </small></p>
                        <a href="/careers/application/?Job_Reference=<%=Title.Text%>&Location=<%=Location.Text%>&Enquiry_Type=Job Application&Dealership=<%=DealerID.Text%>&Brand=<%=Category.Text%>"
                            class="btn btn-primary">Apply for this job</a>
                    </div>
                </div>
                <!--#include file="/inc/modules/misc/dynamic-panel.aspx" -->
            </main>
        </div>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>