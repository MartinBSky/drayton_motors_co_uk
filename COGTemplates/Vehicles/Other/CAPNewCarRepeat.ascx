<asp:Literal ID="CO2" runat="server" Visible="false"/>
<asp:Literal ID="MPGCombined" runat="server" Visible="false"/>
<asp:Literal ID="EnginePowerBHP" runat="server" Visible="false"/>
<asp:Literal ID="TopSpeed" runat="server" Visible="false"/>
<asp:Literal ID="FullSpec" runat="server" Visible="false"/>
<asp:Literal ID="Manufacturer" runat="server" Visible="false"/>
<asp:Literal ID="Model" runat="server" Visible="false"/>
<asp:Literal ID="Version" runat="server" Visible="false"/>
<asp:Literal ID="LongVersion" runat="server" Visible="false"/>
<asp:Literal ID="TotalPrice" runat="server" Visible="false"/>
<asp:Literal ID="ComparisonVersion" runat="server" Visible="false"/>
<asp:Literal ID="EngineCC" runat="server" Visible="false"/>
<asp:Literal ID="DriveTrain" runat="server" Visible="false"/>
<asp:Literal ID="Seats" runat="server" Visible="false"/>
<asp:Literal ID="Zeroto62" runat="server" Visible="false"/>
<asp:Literal ID="NCAPRating" runat="server" Visible="false"/>
<asp:Literal ID="MPGUrban" runat="server" Visible="false"/>
<asp:Literal ID="MPGExtraUrban" runat="server" Visible="false"/>
<asp:Literal ID="ImageURL" runat="server" Visible="false"/>
<asp:Literal ID="CustomPrice" runat="server" Visible="false"/>




<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->


<div class="version__select col-12 match-heights">
    <% If Version.Text = "" Then %>
        <h4 class="text-center m-0"><%=Model.Text %></h4>
    <% Else %>
        <h4 class="text-center m-0"><%=Version.Text%></h4>
    <% End If %>
    <h5 class="text-center mb-2">From <span class="highlight__text">&pound;<%=TotalPrice.Text %></span></h5>
    <img  src="<%=ImageURL.Text%>" />
		
	 <%
		 'Splits options list into two (for columns)'
		 Dim BreakDownList As String() = FullSpec.Text.Split({","}, StringSplitOptions.RemoveEmptyEntries)
    %>                    
    <ul class="full-spec full clearfix">
        <% For x As Integer = 0 To UBound(BreakDownList)%>
            <% If x = ( Math.Round( (UBound(BreakDownList) / 2)+1 ) ) %>
                </ul><ul class="full-spec full end"><li><%=BreakDownList(x)%></li>
            <% Else %>
                <li><%=BreakDownList(x)%></li>
            <% End If %>
        <% Next %>
    </ul>                             
    <a href="<%= dynamicPath( Session("brand"), "/contact-us/" )%>" class="btn btn-primary col-12 gtm-track--btn_view_vehicle">Enquire About This Version</a>
</div>


