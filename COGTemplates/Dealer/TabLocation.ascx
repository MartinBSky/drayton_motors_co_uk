<asp:Literal ID="DealershipPhone"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipName"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipAddress1"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipAddress2"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipTown"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipPostcode"
    runat="server"
    visible="false" />
<asp:Literal ID="Dealerships_ID"
    runat="server"
    visible="false" />
<asp:Literal ID="GenericHtml1"
    runat="server"
    visible="false" />
<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->
<%
Dim intervals As String() = GenericHtml1.Text.Split(New String() {",", Environment.NewLine}, StringSplitOptions.RemoveEmptyEntries)
    Dim hours(6) As String

    For i As Integer = 0 To 6
        hours(i) = "-"
    Next

    For i As Integer = 0 To intervals.Length - 1
        hours(i) = intervals(i).Trim() ' Trim to remove any additional spaces
    Next
%>
<bsk-opening-hours-card is="locations"
    title="<%=DealershipName.text%>"
    is="tabs">
    <span slot="address">
        <bsk-location-address address="<%=DealershipAddress1.Text%>, <%=DealershipTown.Text%>, <%=DealershipPostcode.Text%>">
        </bsk-location-address>
    </span>
    <span slot="contact">
        <bsk-location-contact telephone="<%=DealershipPhone.Text%>"></bsk-location-contact>
        <a href="<%= dynamicPath(Session("brand"), "/contact-us/")%>"
            class="btn btn-primary mt-4">Get in touch</a>
    </span>
    <span slot="table">
        <bsk-location-hours is="locations"
            monday="9:00 - 18:00"
            tuesday="9:00 - 18:00"
            wednesday="9:00 - 18:00"
            thursday="9:00 - 18:00"
            friday="9:00 - 18:00"
            saturday="9:00 - 18:00"
            sunday="9:00 - 18:00">
        </bsk-location-hours>
    </span>
</bsk-opening-hours-card>