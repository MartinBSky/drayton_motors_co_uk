<!-- Representative example start -->
<% If WZ_RE_ProductType.Text <> "~" And WZ_RE_ProductType.Text <> "" Then%>
<div id="representative-example"
    class="table-responsive">
    <h4>Representative Example</h4>
    <table border="0"
        cellspacing="0"
        cellpadding="0">
        <thead>
            <tr>
                <th>Price</th>
                <th>Product</th>
                <th>Deposit</th>
                <th>Credit Amount</th>
                <th>Term (Months)</th>
                <th>Monthly Payment</th>
                <th>Final Payment</th>
                <th>Total Amount Payable</th>
                <th>Fixed Interest Rate</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_RE_TotalCashPrice" />
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_RE_ProductType" />
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_RE_TotalDeposit" />
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_RE_Advance" />
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_RE_NumberOfRegularPayments" />
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_RE_RegularPayment" />
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_RE_FinalPayment" />
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="WZ_RE_TotalPayable" />
                </td>
                <td>
                    <asp:Literal runat="server"
                        ID="WZ_RE_InterestRate" />%
                </td>
            </tr>
        </tbody>
        <tfoot>
            <tr>
                <td colspan="9">
                    <asp:Literal runat="server"
                        ID="WZ_RE_APR" />% APR Representative
                </td>
            </tr>
        </tfoot>
    </table>
</div>
<% End If %>