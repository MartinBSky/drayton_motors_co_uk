
<asp:Literal ID="DealershipName_2"
    runat="server" />,
<asp:Literal ID="DealershipAddress1"
    runat="server" />
<%If DealershipAddress2.Text <> "" Then%>
,
<asp:Literal ID="DealershipAddress2"
    runat="server" />
<%end if %>
<%If DealershipAddress3.Text <> "" Then%>
,
<asp:Literal ID="DealershipAddress3"
    runat="server" />
<%End If%>
<asp:Literal ID="DealershipTown"
    runat="server" />,
<asp:Literal ID="DealershipPostcode"
    runat="server" />