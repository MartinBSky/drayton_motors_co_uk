<% If CW_HP_Deposit.text <> "~" or CW_PCP_Deposit.text <> "~" or CW_LPC_Deposit.text <> "~" Then %>
<div class="table-responsive">
    <% If CW_PCP_Deposit.text <> "~" Then %>
    <table border="0"
        cellspacing="0"
        cellpadding="0">
        <tr>
            <td colspan="3">PCP Representative Example</td>
            <td colspan="2">Price: &pound;
                <asp:Literal runat="server"
                    ID="CW_PCP_CashPrice" />
            </td>
            <td colspan="3">Representative
                <asp:Literal runat="server"
                    ID="CW_PCP_APR" />% APR
            </td>
        </tr>
        <tr>
            <th>Finance Type</th>
            <th>Deposit</th>
            <th>Balance</th>
            <th>Initial Payment</th>
            <th>Monthly Payments</th>
            <th>Term</th>
            <th>Final Payment</th>
            <th>Total Payable</th>
        </tr>
        <tr>
            <td>PCP</td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_PCP_Deposit" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_PCP_Balance" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_PCP_FirstPayment" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_PCP_RegularPayment" />
            </td>
            <td>
                <asp:Literal runat="server"
                    ID="CW_PCP_NumberOfRegularPayments" /> Months
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_PCP_FinalPayment" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_PCP_TotalAmountPayable" />
            </td>
        </tr>
        <tr>
            <td colspan="8">
                <asp:Literal runat="server"
                    ID="CW_PCP_DocumentationFeeDisplayText" />,
                <asp:Literal runat="server"
                    ID="CW_PCP_OptionToPurchaseFeeDisplayText" />.
                Rate of interest
                <asp:Literal runat="server"
                    ID="CW_PCP_RateOfInterest" /> % fixed
            </td>
        </tr>
    </table>
    <% End If %>
    <% If CW_HP_Deposit.text <> "~" Then %>
    <table border="0"
        cellspacing="0"
        cellpadding="0">
        <tr>
            <td colspan="3">HP Representative Example</td>
            <td colspan="2">Price: &pound;
                <asp:Literal runat="server"
                    ID="CW_HP_CashPrice" />
            </td>
            <td colspan="3">Representative
                <asp:Literal runat="server"
                    ID="CW_HP_APR" />% APR
            </td>
        </tr>
        <tr>
            <th>Finance Type</th>
            <th>Deposit</th>
            <th>Balance</th>
            <th>Initial Payment</th>
            <th>Monthly Payments</th>
            <th>Term</th>
            <th>Final Payment</th>
            <th>Total Payable</th>
        </tr>
        <tr>
            <td>Hire Purchase </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_HP_Deposit" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_HP_Balance" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_HP_FirstPayment" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_HP_RegularPayment" />
            </td>
            <td>
                <asp:Literal runat="server"
                    ID="CW_HP_NumberOfRegularPayments" /> Months
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_HP_FinalPayment" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_HP_TotalAmountPayable" />
            </td>
        </tr>
        <tr>
            <td colspan="8">
                <asp:Literal runat="server"
                    ID="CW_HP_DocumentationFeeDisplayText" />,
                <asp:Literal runat="server"
                    ID="CW_HP_OptionToPurchaseFeeDisplayText" />. Rate of interest
                <asp:Literal runat="server"
                    ID="CW_HP_RateOfInterest" />% fixed
            </td>
        </tr>
    </table>
    <% End If %>
    <% If CW_LPC_Deposit.text <> "~" Then %>
    <table border="0"
        cellspacing="0"
        cellpadding="0">
        <tr>
            <td colspan="3">LP Representative Example</td>
            <td colspan="2">Price: &pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_CashPrice" />
            </td>
            <td colspan="3">Representative
                <asp:Literal runat="server"
                    ID="CW_LPC_APR" />% APR
            </td>
        </tr>
        <tr>
            <th>Finance Type</th>
            <th>Deposit</th>
            <th>Balance</th>
            <th>Initial Payment</th>
            <th>Monthly Payments</th>
            <th>Term</th>
            <th>Final Payment</th>
            <th>Total Payable</th>
        </tr>
        <tr>
            <td>Lease Purchase </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_Deposit" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_Balance" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_FirstPayment" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_RegularPayment" />
            </td>
            <td>
                <asp:Literal runat="server"
                    ID="CW_LPC_NumberOfRegularPayments" /> Months
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_FinalPayment" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_TotalAmountPayable" />
            </td>
        </tr>
        <tr>
            <td colspan="8">
                <asp:Literal runat="server"
                    ID="CW_LPC_DocumentationFeeDisplayText" />,
                <asp:Literal runat="server"
                    ID="CW_LPC_OptionToPurchaseFeeDisplayText" />. Rate of interest
                <asp:Literal runat="server"
                    ID="CW_LPC_RateOfInterest" />% fixed
            </td>
        </tr>
    </table>
    <% End If %>
</div>
<% End If %>