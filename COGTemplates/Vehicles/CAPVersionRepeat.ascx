<asp:Literal ID="FullSpec" runat="server" Visible="false"/>
<asp:Literal ID="Manufacturer" runat="server" Visible="false"/>
<asp:Literal ID="Model" runat="server" Visible="false"/>
<asp:Literal ID="Version" runat="server" Visible="false"/>
<asp:Literal ID="LongVersion" runat="server" Visible="false"/>
<asp:Literal ID="TotalPrice" runat="server" Visible="false"/>
<asp:Literal ID="CustomPrice" runat="server" Visible="false"/>
<asp:Literal ID="ComparisonVersion" runat="server" Visible="false"/>
<asp:Literal ID="ImageURL" runat="server" Visible="false"/>

<asp:literal id="CAPStandardEquipmentDriverConvenience" runat="server" visible="false" />
<asp:literal id="CAPStandardEquipmentSafety" runat="server" visible="false" />
<asp:literal id="CAPStandardEquipmentSecurity" runat="server" visible="false" />
<asp:literal id="CAPStandardEquipmentInteriorFeatures" runat="server" visible="false" />
<asp:literal id="CAPStandardEquipmentWheels" runat="server" visible="false" />
<asp:literal id="CAPStandardEquipmentTrim" runat="server" visible="false" />
<asp:literal id="CAPStandardEquipmentExteriorFeatures" runat="server" visible="false" />
<asp:literal id="CAPStandardEquipmentTechnical" runat="server" visible="false" />
<asp:literal id="CAPStandardEquipmentOnTheRoad" runat="server" visible="false" />
<asp:literal id="CAPStandardEquipmentPacks" runat="server" visible="false" />
<asp:literal id="CAPStandardEquipmentServiceWarranty" runat="server" visible="false" />
<asp:literal id="CAPStandardEquipmentService" runat="server" visible="false" />

<div class="cap-version">

    <img src="<%=ImageURL.Text%>" alt="" width="340" height="100%" class="cap-version__image" />

    <div class="cap-version__content">

      <% If Version.Text = "" Then %>
        <h3 class="cap-version__heading"><%=Model.Text %></h3>
      <% Else %>
        <h3 class="cap-version__heading"><%=Model.Text %> <%=Version.Text%></h3>
      <% End If %>

      <% If CustomPrice.text <> "0"  Then %>
        <p class="cap-version__price">From £<%=CustomPrice.Text%></p>
      <% Else %>
        <p class="cap-version__price">£<%=TotalPrice.Text %></p>
      <% End If %>

      <% Dim BreakDownList As String() = FullSpec.Text.Split({","}, StringSplitOptions.RemoveEmptyEntries) %>
      <ul class="cap-version__spec list_unordered">
        <% For x As Integer = 0 To 5%>
          <li><%=BreakDownList(x)%></li>
        <% Next %>
      </ul>

      <span class="btn btn-primary btn-block">View full spec</span>

    </div>
    
</div>
