<asp:Literal ID="Dealerships_ID" runat="server" visible="false" />
<asp:Literal ID="DealershipPhone" runat="server" visible="false" />

<%
'COGDynamic Number'
COGDynamicNumber.DealerID = Dealerships_ID.Text
COGDynamicNumber.LoadData()
%>
<COG:COGDynamicNumber ID="COGDynamicNumber" runat="server" Visible="false" />

<% If COGDynamicNumber.Text <> "" Then %>
<!-- start: COGDynamicNumber (<%=Dealerships_ID.Text%>) -->
<a class="text-white text-decoration-none" href="tel:<%=COGDynamicNumber.Text.Replace(" ", "")%>" class="gtm-track--tel gtm-track--tel_<%=Dealerships_ID.Text%>"><%=COGDynamicNumber.Text %></a>
<!-- end: COGDynamicNumber (<%=Dealerships_ID.Text%>) -->
<% Else %>
<!-- start: DealershipPhone (<%=Dealerships_ID.Text%>) -->
<a class="text-white text-decoration-none" href="tel:<%=DealershipPhone.Text.Replace(" ", "")%>" class="gtm-track--tel gtm-track--tel_<%=Dealerships_ID.Text%>"><%=DealershipPhone.Text %></a>
<!-- end: DealershipPhone (<%=Dealerships_ID.Text%>) -->
<% End If %>
