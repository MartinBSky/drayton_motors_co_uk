<%-- CW API INPUT FIELDS : START --%>
<asp:Panel runat="server"
    ID="CWPanel_QuoteSetupPanel"
    AutoPostBack="true">
    <%-- Deposit Slider --%>
    <asp:Panel id="depositPanel"
        runat="server">
        <COG:CodeWeaversDropdown runat="server"
            ID="deposit"
            ControlType="Deposit"
            Increment="50"
            DepositIsFreeText="true"
            AutoPostBack="true" />
    </asp:Panel>
    <%-- Deposit Slider --%> <%-- Mileage Slider --%>
    <asp:Panel id="mileagePanel"
        runat="server">
        <COG:CodeWeaversDropDown runat="server"
            ID="annualMileage"
            ControlType="AnnualMileage"
            DefaultMileage="13000"
            Increment="1000"
            MinMileage="1000"
            MaxMileage="25000"
            AutoPostBack="true" />
    </asp:Panel>
    <%-- Mileage Slider --%> <%-- Terms Slider --%>
    <COG:CodeWeaversDropDown runat="server"
        ID="term"
        ControlType="Term"
        Increment="1"
        AutoPostBack="true" />
    <%-- Terms Slider --%>
</asp:Panel>
<Triggers>
    <asp:AsyncPostBackTrigger ControlID="updateQuote"
        EventName="Click" />
</Triggers>
<%-- CW API INPUT FIELDS : END --%>