<asp:Literal ID="Dealerships_ID"
    runat="server"
    visible="false" />
<asp:Literal ID="DealershipPhone"
    runat="server"
    visible="false" />
<!-- start: DealershipPhone (<%=Dealerships_ID.Text%>) -->
<a class="text-primary"
    href="tel:<%=DealershipPhone.Text.Replace(" ", "")%>"
    class="gtm-track--tel gtm-track--tel_<%=Dealerships_ID.Text%>"><%=DealershipPhone.Text %></a>
<!-- end: DealershipPhone (<%=Dealerships_ID.Text%>) -->