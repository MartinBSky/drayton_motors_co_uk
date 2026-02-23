<asp:Literal ID="CO2" runat="server" Visible="false"/>
<asp:Literal ID="MPGCombined" runat="server" Visible="false"/>
<asp:Literal ID="EnginePowerBHP" runat="server" Visible="false"/>
<asp:Literal ID="TopSpeed" runat="server" Visible="false"/>
<asp:Literal ID="FullSpec" runat="server" Visible="false"/>
<asp:Literal ID="Manufacturer" runat="server" Visible="false"/>
<asp:Literal ID="Model" runat="server" Visible="false"/>
<asp:Literal ID="LongModel" runat="server" Visible="false"/>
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

<bsk-cap-card>

    <bsk-cap-card-img
    img-src="<%=ImageURL.Text%>"
    make="<%=Manufacturer.Text%>"
    model="<%=Model.Text%>"
    version="<%=Version.Text%>"
    width="500"
    ></bsk-cap-card-img>

    <bsk-cap-card-body>

        <bsk-cap-card-title
        version="<%=Version.Text%>"
        >
        </bsk-cap-card-title>

        <bsk-cap-card-price
        price="<%=TotalPrice.Text%>"
        prefix="£"
        >
        </bsk-cap-card-price>

        <%
            'Splits options list into two (for columns)'
            Dim BreakDownList As String() = FullSpec.Text.Split({","}, StringSplitOptions.RemoveEmptyEntries)
        %>
        <bsk-cap-card-spec>
            <ul class="full-spec clearfix" slot="spec">
                <% For x As Integer = 0 To UBound(BreakDownList) %>
                    <% If x = 4 Then %>
                    <% Exit For %>
                    <% End If %>
                    <li><%=BreakDownList(x)%></li>
                <% Next %>
            </ul>
        </bsk-cap-card-spec>

        <a href="#CAP<%=Version.Text.Replace(" ","-")%>" class="btn btn-primary" data-fancybox >Details</a>
        <a href="<%= dynamicPath( Session("brand"), "/contact-us/" )%>" class="btn btn-primary">Enquire About This Version</a>

    </bsk-cap-card-body>

    <div class="d-none">
        <div id="CAP<%=Version.Text.Replace(" ","-")%>" class="card">
            <div class="container">
                <div class="d-flex justify-content-center flex-column gap-3">

                    <img src="<%=ImageURL.Text%>" alt="<%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%>" class="img-fluid mx-auto">
                    <h4><%=Version.Text%></h4>
                    <p><%=LongVersion.Text%></p>

                    <p>Specification</p>
                    <ul class="full-spec" style="column-count: 2;">
                        <% For x As Integer = 0 To UBound(BreakDownList)%>
                            <li><%=BreakDownList(x)%></li>
                        <% Next %>
                    </ul>

                </div>
            </div>
        </div>
    </div>

    <bsk-cap-modal-trigger
    make="<%=Manufacturer.Text%>"
    model="<%=Model.Text%>"
    version="<%=Version.Text%>"
    price="<%=TotalPrice.Text%>"
    img="<%=ImageURL.Text%>"
    spec='<%=FullSpec.Text%>'
    contact="<%= dynamicPath( Session("brand"), "/contact-us/" )%>?Make=<%=Manufacturer.Text%>&Model=<%=Model.Text%> <%=Version.Text%>&Enquiry_Type=New Car Enquiry"
    config="https://agnews.superconfig.com/configurator/<%=Manufacturer.Text.Replace(" ","-").ToLower()%>/<%=Model.Text.Replace(" ","-").ToLower()%>/"
    ></bsk-cap-modal-trigger>



</bsk-cap-card>



