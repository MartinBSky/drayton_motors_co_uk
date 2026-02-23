<asp:Literal ID="CO2"
    runat="server"
    Visible="false" />
<asp:Literal ID="MPGCombined"
    runat="server"
    Visible="false" />
<asp:Literal ID="EnginePowerBHP"
    runat="server"
    Visible="false" />
<asp:Literal ID="TopSpeed"
    runat="server"
    Visible="false" />
<asp:Literal ID="FullSpec"
    runat="server"
    Visible="false" />
<asp:Literal ID="Manufacturer"
    runat="server"
    Visible="false" />
<asp:Literal ID="Model"
    runat="server"
    Visible="false" />
<asp:Literal ID="LongModel"
    runat="server"
    Visible="false" />
<asp:Literal ID="Version"
    runat="server"
    Visible="false" />
<asp:Literal ID="LongVersion"
    runat="server"
    Visible="false" />
<asp:Literal ID="TotalPrice"
    runat="server"
    Visible="false" />
<asp:Literal ID="ComparisonVersion"
    runat="server"
    Visible="false" />
<asp:Literal ID="EngineCC"
    runat="server"
    Visible="false" />
<asp:Literal ID="DriveTrain"
    runat="server"
    Visible="false" />
<asp:Literal ID="Seats"
    runat="server"
    Visible="false" />
<asp:Literal ID="Zeroto62"
    runat="server"
    Visible="false" />
<asp:Literal ID="NCAPRating"
    runat="server"
    Visible="false" />
<asp:Literal ID="MPGUrban"
    runat="server"
    Visible="false" />
<asp:Literal ID="MPGExtraUrban"
    runat="server"
    Visible="false" />
<asp:Literal ID="ImageURL"
    runat="server"
    Visible="false" />
<asp:Literal ID="CustomPrice"
    runat="server"
    Visible="false" />
<asp:Literal ID="CAPID"
    runat="server"
    Visible="false" />
<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->
<bsk-cap-card>
    <bsk-cap-card-body>
        <span slot="content">
            <bsk-cap-card-title version="<%=Version.Text%>">
            </bsk-cap-card-title>
            <bsk-cap-card-price price="<%=TotalPrice.Text%>"
                prefix="£">
            </bsk-cap-card-price>
            <%
            'Splits options list into two (for columns)'
            Dim BreakDownList As String() = FullSpec.Text.Split({","}, StringSplitOptions.RemoveEmptyEntries)
        %>
            <bsk-cap-card-spec>
                <ul class="full-spec clearfix"
                    slot="spec">
                    <% For x As Integer = 0 To UBound(BreakDownList) %>
                    <% If x = 4 Then %>
                    <% Exit For %>
                    <% End If %>
                    <li><%=BreakDownList(x)%></li>
                    <% Next %>
                </ul>
            </bsk-cap-card-spec>
            <div class="d-flex gap-3 flex-row">
                <bsk-cap-modal-trigger make="<%=Manufacturer.Text%>"
                    model="<%=Model.Text%>"
                    version="<%=Version.Text%>"
                    price="<%=TotalPrice.Text%>"
                    capid="<%=CAPID.Text%>"
                    spec="<%=FullSpec.Text%>"
                    contact="<%= dynamicPath( Session("brand"), "/contact-us/" )%>?Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Enquiry_Type=New Car Enquiry"
                    config="/"></bsk-cap-modal-trigger>
                <a href="<%= dynamicPath( Session("brand"), "/contact-us/" )%>?Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Enquiry_Type=New Car Enquiry"
                    class="btn btn-primary">Enquire Now</a>
            </div>
        </span>
    </bsk-cap-card-body>
</bsk-cap-card>