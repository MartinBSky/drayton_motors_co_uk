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
<bsk-opening-hours-card title="<%=DealershipName.text%>">
    <span slot="address">
        <bsk-location-address address="<%=DealershipAddress1.Text%>, <%=DealershipTown.Text%>, <%=DealershipPostcode.Text%>  ">
        </bsk-location-address>
    </span>
    <span slot="contact">
        <bsk-location-contact telephone="<%=DealershipPhone.Text%>"></bsk-location-contact>
        <a href="<%= dynamicPath(Session("brand"), "/contact-us/")%>"
            class="btn btn-secondary mt-4">Get in touch</a>
    </span>
    <span slot="table">
        <bsk-location-hours monday="<%= hours(0) %>"
            tuesday="<%= hours(1) %>"
            wednesday="<%= hours(2) %>"
            thursday="<%= hours(3) %>"
            friday="<%= hours(4) %>"
            saturday="<%= hours(5) %>"
            sunday="<%= hours(6) %>">
        </bsk-location-hours>
    </span>
</bsk-opening-hours-card>