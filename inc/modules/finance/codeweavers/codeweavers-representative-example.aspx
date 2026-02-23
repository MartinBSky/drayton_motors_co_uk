<%
  ' When used on a listing page, ensure the COGDynamicRepeater_V1 (UsedCarData) control has the property ShowCodeweaver="True" '
%>
<asp:Literal runat="server"
    ID="CW_RE_ProductType"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_OptionToPurchaseFeeDisplayText"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_CashPrice"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_Deposit"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_Balance"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_NumberOfRegularPayments"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_RegularPayment"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_FinalPayment"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_TotalAmountPayable"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_RateOfInterest"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_APR"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_FirstPayment"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_TotalChargeForCredit"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_AnnualMileage"
    Visible="False" />
<asp:Literal runat="server"
    ID="CW_RE_ExcessMileageRate"
    Visible="False" />
<% If CW_RE_ProductType.Text <> "~" And CW_RE_ProductType.Text <> "" Then %>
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
                <td>£<%=CW_RE_CashPrice.Text%></td>
                <td><%=CW_RE_ProductType.Text%></td>
                <td>£<%=CW_RE_Deposit.Text%></td>
                <td>£<%=CW_RE_Balance.Text%></td>
                <td><%=CW_RE_NumberOfRegularPayments.Text%></td>
                <td>£<%=CW_RE_RegularPayment.Text%></td>
                <td>£<%=CW_RE_FinalPayment.Text%></td>
                <td>£<%=CW_RE_TotalAmountPayable.Text%></td>
                <td><%=CW_RE_RateOfInterest.Text%>%</td>
            </tr>
        </tbody>
        <tfoot>
            <tr>
                <td colspan="9"><%=CW_RE_APR.Text%>% APR Representative</td>
            </tr>
        </tfoot>
    </table>
    <p><small><%=CW_RE_OptionToPurchaseFeeDisplayText.Text%>.</small></p>
    <p><small><strong>Disclosure</strong> We work with a number of carefully selected credit providers who may be able to offer you finance for your purchase. We are only able to offer finance products from these providers.</small></p>
</div>
<% End If %>