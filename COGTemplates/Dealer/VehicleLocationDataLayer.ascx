<!-- beautify ignore:start -->
<asp:Literal ID="DealershipName" runat="server" visible="false" />
<asp:Literal ID="DealershipTown" runat="server" visible="false" />
<asp:Literal ID="DealershipPhone" runat="server" visible="false" />
<asp:Literal ID="Dealerships_ID" runat="server" visible="false" />
<!-- beautify ignore:end -->
'dealership' : '<%=DealershipName.Text%>',
'location' : '<%=DealershipTown.Text%>',
'dealershipId' : '<%=Dealerships_ID.Text%>',