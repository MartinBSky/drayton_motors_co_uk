<asp:Literal runat="server" ID="DiscountPrice" visible="false" />
<asp:literal runat="server" ID="COGUsedURL" visible="false" />
<asp:Literal ID="Manufacturer" runat="server" visible="false" />
<asp:Literal ID="Model" runat="server" visible="false" />
<asp:Literal ID="Version" runat="server" visible="false" />
<asp:Literal ID="Price" runat="server" visible="false" />
<asp:Literal ID="Mileage" runat="server" visible="false" />
<asp:Literal ID="RegYear" runat="server" visible="false" />
<asp:Literal ID="FuelType" runat="server" visible="false" />
<asp:Literal ID="Colour" runat="server" visible="false" />
<asp:Literal ID="BodyType" runat="server" visible="false" /> 
<asp:Literal ID="Transmission" runat="server" visible="false" />

<% 
Dim SPrice = 0
If DiscountPrice.Text <> "~" And (DiscountPrice.Text <> Price.Text) Then
	SPrice=(Format(DiscountPrice.Text - Price.Text, "###,##"))
Else 
	SPrice = Price.Text
End If
%>

<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->

<tr>
    <td>
    	<a href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>" title="View this vehicle">
          <asp:Image ID="Images" runat="server" Width="80" Border="0"  AlternateText="#sitename# Used Car" />
        </a>
    </td>
    <td><%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%></td>
    <td>&pound;<%=SPrice%></td>
    <td><%=Mileage.Text%> miles</td>
    <td><%=RegYear.Text%></td>
    <td><%=FuelType.Text%></td>
    <td><%=Colour.Text%></td>
    <td><%=BodyType.Text%></td>
    <td><%=Transmission.Text%></td>
    <td><asp:LinkButton ID="RemoveCarFromGarage" runat="server"><span class="delete">Delete</span></asp:LinkButton></td>
</tr>