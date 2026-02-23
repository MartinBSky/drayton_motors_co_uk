<% If WZ_HP_Advance.Text <> "~" Then %>
<div class="table-responsive">
    <table>
        <tbody>
            <tr>
                <th></th>
                <th>Deposit</th>
                <th>Balance</th>
                <th>Fees</th>
                <th>Total Payable</th>
                <th>Term</th>
                <th>Fixed Rate</th>
                <th>Representative APR</th>
                <th>1st Pmt</th>
                <th>Monthly Pmt</th>
                <th>Final Pmt</th>
            </tr>
            <!-- webzation HP start -->
            <% If WZ_HP_Advance.Text <> "~" Then %>
            <asp:Literal runat="server"
                ID="WZ_HP_OptionToPurchaseFee"
                Visible="false" />
            <asp:Literal runat="server"
                ID="WZ_HP_AcceptanceFee"
                Visible="false" />
            <tr class="hp">
                <th>HP</th>
                <td>&pound;<% If WZ_HP_TotalDeposit.Text = "~" Then %>0<% Else %><%=WZ_HP_TotalDeposit.Text%><% End If %>
                    <asp:Literal runat="server"
                        ID="WZ_HP_TotalDeposit"
                        Visible="False" />
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_HP_Advance" />
                </td>
                <td>&pound;<%=cdbl(WZ_HP_OptionToPurchaseFee.Text) + cdbl(WZ_HP_AcceptanceFee.Text)%></td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_HP_TotalPayable" />
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_HP_Term" />
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_HP_InterestRate" />%
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_HP_APR" />%
                </td>
                <td>&pound;<% If WZ_HP_FirstPayment.Text <> "~" Then %>
                    <asp:Literal runat="server"
                        ID="WZ_HP_FirstPayment" /><% Else %>0.00<% End If %>
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_HP_RegularPayment" /> x
                    <asp:Literal runat="server"
                        ID="WZ_HP_NumberOfRegularPayments" />
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_HP_FinalPayment" />
                </td>
            </tr>
            <% End If %>
            <!-- webzation HP end -->
            <!-- webzation PCP start -->
            <% If WZ_PCP_Advance.Text <> "~" Then %>
            <asp:Literal runat="server"
                ID="WZ_PCP_OptionToPurchaseFee"
                Visible="false" />
            <asp:Literal runat="server"
                ID="WZ_PCP_AcceptanceFee"
                Visible="false" />
            <tr class="pcp">
                <th>PCP</th>
                <td>&pound;<% If WZ_PCP_TotalDeposit.Text = "~" Then %>0<% Else %><%=WZ_PCP_TotalDeposit.Text%><% End If %>
                    <asp:Literal runat="server"
                        ID="WZ_PCP_TotalDeposit"
                        Visible="False" />
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_PCP_Advance" />
                </td>
                <td>&pound;<%=cdbl(WZ_PCP_OptionToPurchaseFee.Text) + cdbl(WZ_PCP_AcceptanceFee.Text)%></td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_PCP_TotalPayable" />
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_PCP_Term" />
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_PCP_InterestRate" />%
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_PCP_APR" />%
                </td>
                <td>&pound;<% If WZ_HP_FirstPayment.Text <> "~" Then %>
                    <asp:Literal runat="server"
                        ID="WZ_PCP_FirstPayment" /><% Else %>0.00<% End If %>
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_PCP_RegularPayment" /> x
                    <asp:Literal runat="server"
                        ID="WZ_PCP_NumberOfRegularPayments" />
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_PCP_FinalPayment" />
                </td>
            </tr>
            <% End If %>
            <!-- webzation PCP end -->
            <!-- webzation LPC start -->
            <% If WZ_LPC_Advance.Text <> "~" Then %>
            <asp:Literal runat="server"
                ID="WZ_LPC_OptionToPurchaseFee"
                Visible="false" />
            <asp:Literal runat="server"
                ID="WZ_LPC_AcceptanceFee"
                Visible="false" />
            <tr class="lp">
                <th>LP</th>
                <td>&pound;<% If WZ_LPC_TotalDeposit.Text = "~" Then %>0<% Else %><%=WZ_LPC_TotalDeposit.Text%><% End If %>
                    <asp:Literal runat="server"
                        ID="WZ_LPC_TotalDeposit"
                        Visible="False" />
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_LPC_Advance" />
                </td>
                <td>&pound;<%=cdbl(WZ_LPC_OptionToPurchaseFee.Text) + cdbl(WZ_LPC_AcceptanceFee.Text)%></td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_LPC_TotalPayable" />
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_LPC_Term" />
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_LPC_InterestRate" />%
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_LPC_APR" />%
                </td>
                <td>&pound;<% If WZ_LPC_FirstPayment.Text <> "~" Then %>
                    <asp:Literal runat="server"
                        ID="WZ_LPC_FirstPayment" /><% Else %>0.00<% End If %>
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_LPC_RegularPayment" /> x
                    <asp:Literal runat="server"
                        ID="WZ_LPC_NumberOfRegularPayments" />
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_LPC_FinalPayment" />
                </td>
            </tr>
            <% End If %>
            <!-- webzation LPC end -->
        </tbody>
    </table>
</div>
<% End If %>