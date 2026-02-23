<% If CW_HP_CashPrice.Text <> "~" Or CW_PCP_CashPrice.Text <> "~" Or CW_LPC_CashPrice.Text <> "~" Then %>
<h3>Car Finance</h3>
<% If CW_HP_Deposit.text <> "~" or CW_PCP_Deposit.text <> "~" or CW_LPC_Deposit.text <> "~" Then %>
<% If CW_PCP_RegularPayment.Text > CW_LPC_RegularPayment.Text Then %>
<p>From <strong>&pound;<%=CW_LPC_RegularPayment.Text %></strong> a month - Representative
    <asp:Literal runat="server"
        ID="CW_LPC_APR" />% APR
</p>
<% Else If CW_LPC_RegularPayment.Text > CW_PCP_RegularPayment.Text Then %>
<p>From <strong>&pound;<%=CW_PCP_RegularPayment.Text %></strong> a month - Representative
    <asp:Literal runat="server"
        ID="CW_PCP_APR" />% APR
</p>
<% Else %>
<p>From <strong>&pound;<%=CW_HP_RegularPayment.Text %></strong> a month - Representative
    <asp:Literal runat="server"
        ID="CW_HP_APR" />% APR
</p>
<% End If %>
<% End If %>
<!--#include file="/inc/codeweavers-finance-controls.aspx" -->
<!-- Representative example start -->
<% If CW_RE_ProductType.Text <> "~" And CW_RE_ProductType.Text <> "" Then %>
<div class="representative-example">
    <table>
        <tr>
            <td colspan="3">Representative Example</td>
            <td colspan="2">Price: &pound;
                <asp:Literal runat="server"
                    ID="CW_RE_CashPrice" />
            </td>
            <td colspan="3"
                align="right">Representative
                <asp:Literal runat="server"
                    ID="CW_RE_APR" />% APR
            </td>
        </tr>
        <tr>
            <th>Product</th>
            <th>Deposit</th>
            <th>Total Amount of Credit</th>
            <th>Payable by 1 Payment</th>
            <th>Followed by</th>
            <th>Monthly Payments of</th>
            <th>And a Final Payment of</th>
            <th>Total Amount Payable</th>
        </tr>
        <tr>
            <td>
                <asp:Literal runat="server"
                    ID="CW_RE_ProductType" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_RE_Deposit" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_RE_Balance" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_RE_FirstPayment" />
            </td>
            <td>
                <asp:Literal runat="server"
                    ID="CW_RE_NumberOfRegularPayments" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_RE_RegularPayment" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_RE_FinalPayment" />
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_RE_TotalAmountPayable" />
            </td>
        </tr>
        <tr>
            <td colspan="8">
                <asp:Literal runat="server"
                    ID="CW_RE_DocumentationFeeDisplayText" />,
                <asp:Literal runat="server"
                    ID="CW_RE_OptionToPurchaseFeeDisplayText" />. Rate of interest
                <asp:Literal runat="server"
                    ID="CW_RE_RateOfInterest" />% fixed
            </td>
        </tr>
    </table>
</div>
<% End If %>
<!-- Representative example end -->
<!-- LP finance start -->
<% If CW_LPC_CashPrice.Text <> "~" Then %>
<div id="lp-finance"
    class="finance-col">
    <table>
        <tr>
            <th colspan="2">LP Finance Example</th>
        </tr>
        <tr>
            <td>Total Price</td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_CashPrice" />
            </td>
        </tr>
        <tr>
            <td>Total Deposit</td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_Deposit" />
            </td>
        </tr>
        <tr>
            <td>Balance to Finance</td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_Balance" />
            </td>
        </tr>
        <tr>
            <td>First Payment</td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_FirstPayment" />
            </td>
        </tr>
        <tr>
            <td>
                <asp:Literal runat="server"
                    ID="CW_LPC_NumberOfRegularPayments" /> Regular Monthly Payments of
            </td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_RegularPayment" />
            </td>
        </tr>
        <tr>
            <td>Followed by a final payment</td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_FinalPayment" />
            </td>
        </tr>
        <tr>
            <td>Term of Agreement</td>
            <td>
                <asp:Literal runat="server"
                    ID="CW_LPC_Term" /> months
            </td>
        </tr>
        <tr>
            <td>Total Amount Payable</td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_TotalAmountPayable" />
            </td>
        </tr>
        <tr>
            <td>Documentation Fee</td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_DocumentationFee" />
            </td>
        </tr>
        <tr>
            <td>Option to Purchase Fee</td>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="CW_LPC_OptionToPurchaseFee" />
            </td>
        </tr>
        <tr>
            <td>APR</td>
            <td><%=CW_LPC_APR.Text %>%</td>
        </tr>
    </table>
    <asp:Literal runat="server"
        ID="CW_LP_QuoteReference"
        Visible="False" />
    <p class="btn btn-primary gtm-track--finance_lpc gtm-track--finance_apply"><a href="<%=CW_LP_QuoteReference.Text %>/apply"
            target="_blank">Apply for LP</a></p>
    <p class="btn btn-primary gtm-track--finance_lpc gtm-track--finance_fasttrack"><a href="/contact-us/?Enquiry_Type=Finance Enquiry&amp;Finance=LPC">Fastrack Application</a></p>
    <p class="btn btn-primary gtm-track--finance_lpc gtm-track--finance_email">
        <a href="<%=CW_LP_QuoteReference.Text %>/emailme"
            onClick="window.open(this.href, 'popupwindow', 'width=440,height=100,noscrollbars,resizable'); return false;">Email This Quote</a>
    </p>
    <p><small>*Payable on First Payment<br>
            **Payable on Final Payment</small></p>
</div>
<% End If %>
<!-- LP finance end -->
<!-- HP finance start -->
<% If CW_HP_CashPrice.Text <> "~" Then%>
<div id="hp-finance"
    class="finance-col">
    <table border="0"
        cellspacing="0"
        cellpadding="0">
        <tbody>
            <tr>
                <th colspan="2">HP Finance Example</th>
            </tr>
            <tr>
                <td>Total Price <% If InStr(UCase(Version.Text), " VAN") %>&dagger;<% End If %></td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_HP_CashPrice" />
                </td>
            </tr>
            <tr>
                <td>Total Deposit</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_HP_Deposit" />
                </td>
            </tr>
            <tr>
                <td>Balance to Finance</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_HP_Balance" />
                </td>
            </tr>
            <tr>
                <td>First Payment</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_HP_FirstPayment" />
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Literal runat="server"
                        ID="CW_HP_NumberOfRegularPayments" /> Regular Monthly Payments of
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_HP_RegularPayment" />
                </td>
            </tr>
            <tr>
                <td>Followed by a final payment</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_HP_FinalPayment" />
                </td>
            </tr>
            <tr>
                <td>Term of Agreement</td>
                <td>
                    <asp:Literal runat="server"
                        ID="CW_HP_Term" /> months
                </td>
            </tr>
            <tr>
                <td>Total Amount Payable</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_HP_TotalAmountPayable" />
                </td>
            </tr>
            <tr>
                <td>Documentation Fee*</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_HP_DocumentationFee" />
                </td>
            </tr>
            <tr>
                <td>Option to Purchase Fee**</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_HP_OptionToPurchaseFee" />
                </td>
            </tr>
            <tr>
                <td>APR</td>
                <td><%=CW_HP_APR.Text %>%</td>
            </tr>
        </tbody>
    </table>
    <asp:Literal runat="server"
        ID="CW_HP_QuoteReference"
        Visible="False" />
    <p class="btn btn-primary gtm-track--finance_hp gtm-track--finance_apply"><a href="<%=CW_HP_QuoteReference.Text %>/apply"
            target="_blank">Apply for HP</a></p>
    <p class="btn btn-primary gtm-track--finance_hp gtm-track--finance_fasttrack"><a href="/contact-us/?Enquiry_Type=Finance Enquiry&amp;Finance=HP">Fastrack Application</a></p>
    <p class="btn btn-primary gtm-track--finance_hp gtm-track--finance_email">
        <a href="<%=CW_HP_QuoteReference.Text %>/emailme"
            onClick="window.open(this.href, 'popupwindow', 'width=440,height=140,noscrollbars,resizable'); return false;">Email This Quote</a>
    </p>
    <p><small>*Payable on First Payment<br>
            **Payable on Final Payment</small></p>
</div>
<% End If %>
<!-- HP finance end -->
<!-- PCP finance start -->
<% If CW_PCP_CashPrice.Text <> "~" Then %>
<div id="pcp-finance"
    class="finance-col">
    <table border="0"
        cellspacing="0"
        cellpadding="0">
        <tbody>
            <tr>
                <th colspan="2">PCP Finance Example</th>
            </tr>
            <tr>
                <td>Total Price<% If InStr(UCase(Version.Text), " VAN") %>&dagger;<% End If %></td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_PCP_CashPrice" />
                </td>
            </tr>
            <tr>
                <td>Total Deposit</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_PCP_Deposit" />
                </td>
            </tr>
            <tr>
                <td>Balance to Finance</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_PCP_Balance" />
                </td>
            </tr>
            <tr>
                <td>First Payment</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_PCP_FirstPayment" />
                </td>
            </tr>
            <tr>
                <td>
                    <asp:Literal runat="server"
                        ID="CW_PCP_NumberOfRegularPayments" /> Regular Monthly Payments of
                </td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_PCP_RegularPayment" />
                </td>
            </tr>
            <tr>
                <td>Followed by a final payment</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_PCP_FinalPayment" />
                </td>
            </tr>
            <tr>
                <td>Term of Agreement</td>
                <td>
                    <asp:Literal runat="server"
                        ID="CW_PCP_Term" /> months
                </td>
            </tr>
            <tr>
                <td>Total Amount Payable</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_PCP_TotalAmountPayable" />
                </td>
            </tr>
            <tr>
                <td>Documentation Fee*</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_PCP_DocumentationFee" />
                </td>
            </tr>
            <tr>
                <td>Option to Purchase Fee**</td>
                <td>&pound;
                    <asp:Literal runat="server"
                        ID="CW_PCP_OptionToPurchaseFee" />
                </td>
            </tr>
            <tr>
                <td>APR</td>
                <td><%=CW_PCP_APR.Text %>%</td>
            </tr>
            <tr>
                <td>Excess mileage charge </td>
                <td>
                    <asp:Literal runat="server"
                        ID="CW_PCP_Excess" />
                </td>
            </tr>
        </tbody>
    </table>
    <asp:Literal runat="server"
        ID="CW_PCP_QuoteReference"
        Visible="False" />
    <p class="btn btn-primary gtm-track--finance_pcp gtm-track--finance_apply"><a href="<%=CW_PCP_QuoteReference.Text %>/apply"
            target="_blank">Apply for PCP</a></p>
    <p class="btn btn-primary gtm-track--finance_pcp gtm-track--finance_fasttrack"><a href="/contact-us/?Enquiry_Type=Finance Enquiry&amp;Finance=PCP">Fastrack Application</a></p>
    <p class="btn btn-primary gtm-track--finance_pcp gtm-track--finance_email">
        <a href="<%=CW_PCP_QuoteReference.Text %>/emailme"
            onClick="window.open(this.href, 'popupwindow', 'width=440,height=140,noscrollbars,resizable'); return false;">Email This Quote</a>
    </p>
    <p><small>*Payable on First Payment<br>
            **Payable on Final Payment</small></p>
</div>
<%End If%>
<!-- PCP finance end -->
<p><small><strong>Disclosure</strong> We work with a number of carefully selected credit providers who may be able to offer you finance for your purchase. We are only able to offer finance products from these providers.</small></p>
<% If InStr(UCase(Version.Text), " VAN") And (CW_HP_CashPrice.Text <> "~" Or CW_PCP_CashPrice.Text <> "~") Then %>
<p><small>&dagger; For commercial vehicles the Total Price excludes VAT. The VAT element will always be payable by you up-front as a deposit. The amount specified as a deposit in the calculator refers, in the case of a commercial vehicle, to any additional deposit over and above the VAT element</small></p>
<% End If %>
<% End If %>