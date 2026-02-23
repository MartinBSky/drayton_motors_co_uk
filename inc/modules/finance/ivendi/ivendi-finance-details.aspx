<!-- iVendi CarFinanceChecker settings -->
<%
Dim strCurrentURL As String = Request.ServerVariables("server_name").toLower
Dim strUATMode As String = ""
If strCurrentURL.Contains("cogplatform.co.uk") Then
	strUATMode = "staging."
End If
%>
<!-- End iVendi CarFinanceChecker settings -->
<%  If WZ_HP_TotalCashPrice.Text <> "~" Or WZ_PCP_TotalCashPrice.Text <> "~" Or WZ_LPC_TotalCashPrice.Text <> "~" Then %>
<!--#include file="/inc/modules/finance/ivendi/ivendi-finance-controls.aspx" -->
<!--HP finance start-->
<% If WZ_HP_TotalCashPrice.Text <> "~" Then %>
<div id="hp-finance"
    class="finance-col">
    <table>
        <tr>
            <th colspan="2">HP Finance - Representative Example</th>
        </tr>
        <tr>
            <th>Total Price</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_HP_TotalCashPrice" />
            </td>
        </tr>
        <tr>
            <th>Total Deposit</th>
            <td>&pound;<% If WZ_HP_TotalDeposit.Text <> "~" Then %>
                <asp:Literal runat="server"
                    ID="WZ_HP_TotalDeposit" /><% Else %>0.00<% End If %>
            </td>
        </tr>
        <tr>
            <th>Balance to finance</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_HP_Advance" />
            </td>
        </tr>
        <tr>
            <th>Initial payment</th>
            <td>&pound;<% If WZ_HP_FirstPayment.Text <> "~" Then %>
                <asp:Literal runat="server"
                    ID="WZ_HP_FirstPayment" /><% Else %>0.00<% End If %>
            </td>
        </tr>
        <tr>
            <th>
                <asp:Literal runat="server"
                    ID="WZ_HP_NumberOfRegularPayments" /> Regular monthly payments
            </th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_HP_RegularPayment" />
            </td>
        </tr>
        <tr>
            <th>Followed by a final payment</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_HP_FinalPayment" />
            </td>
        </tr>
        <tr>
            <th>Term of agreement</th>
            <td>
                <asp:Literal runat="server"
                    ID="WZ_HP_Term" /> months
            </td>
        </tr>
        <tr>
            <th>Total amount payable</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_HP_TotalPayable" />
            </td>
        </tr>
        <tr>
            <th>Acceptance fee <% If WZ_HP_AcceptanceFeeSpread.Text = "True" Then%>*<% Else%>&dagger;<% End If%>
                <asp:Literal runat="server"
                    ID="WZ_HP_AcceptanceFeeSpread"
                    Visible="false" />
            </th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_HP_AcceptanceFee" />
            </td>
        </tr>
        <tr>
            <th>Option to purchase fee**</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_HP_OptionToPurchaseFee" />
            </td>
        </tr>
        <tr>
            <th>Representative APR </th>
            <td>
                <asp:Literal runat="server"
                    ID="WZ_HP_APR" />%
            </td>
        </tr>
        <tr>
            <th>Interest rate (fixed)</th>
            <td>
                <asp:Literal runat="server"
                    ID="WZ_HP_InterestRate" />%
            </td>
        </tr>
    </table>
    <%
			' CarFinanceChecker HP Check'
			If WZ_HP_QuoteUID.Text <> "~" Then
			
				lnkWZ_HP_CarFinanceChecker.NavigateUrl ="https://yourdomainname." & strUATMode & "carfinancechecker.com/?ProposerCode=YourProposerCode" & _
				"&QuoteUID=" & WZ_HP_QuoteUID.Text & _
				"&VRM=" & RegNumber.Text & _
				"&ReturnURL=" & Server.UrlEncode(HttpContext.Current.Request.URL.ToString) & _
				"&ImageURL=" & Server.UrlEncode(Images.ImageUrl)
			
			Else
				lnkWZ_HP_CarFinanceChecker.Visible = False
			End If
			
			%>
    <asp:HyperLink ID="lnkWZ_HP_CarFinanceChecker"
        runat="server"
        CssClass="btn btn-primary"
        Text="Free Finance Check"
        Target="_blank"></asp:HyperLink>
    <asp:Literal runat="server"
        ID="WZ_HP_QuoteUID"
        Visible="false" />
    <%  
                COGWebzationApplyLink_V1_HP.RegNumber = RegNumber.Text
                COGWebzationApplyLink_V1_HP.QuoteUID = WZ_HP_QuoteUID.Text
                COGWebzationApplyLink_V1_HP.ImageURL = Images.ImageURL
                COGWebzationApplyLink_V1_HP.LoadData() 
            %>
    <p class="btn btn-primary"
        onclick="_gaq.push (['_trackEvent', 'HP Apply', 'Click']);">
        <COG:COGWebzationApplyLink_V1 ID="COGWebzationApplyLink_V1_HP"
            runat="server"
            ButtonText="Apply for HP Finance" />
    </p>
    <p class="btn btn-primary"><a href="/contact-us/?Make=<%=Manufacturer.Text%>&amp;Model=<%=Model.Text%> <%=Version.Text%> <%=BodyType.Text%>&amp;Reg=<%=RegNumber.Text%>&amp;Enquiry_Type=HP Finance Enquiry">Tell Me More</a></p>
</div>
<% End If %>
<!--HP finance end-->
<!--PCP finance start-->
<% If WZ_PCP_TotalCashPrice.Text <> "~" Then %>
<div id="pcp-finance"
    class="finance-col">
    <table>
        <tr>
            <th colspan="2">PCP Finance - Representative Example</th>
        </tr>
        <tr>
            <th>Total Price</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_PCP_TotalCashPrice" />
            </td>
        </tr>
        <tr>
            <th>Total Deposit</th>
            <td>&pound;<% If WZ_PCP_TotalDeposit.Text <> "~" Then %>
                <asp:Literal runat="server"
                    ID="WZ_PCP_TotalDeposit" /><% Else %>0.00<% End If %>
            </td>
        </tr>
        <tr>
            <th>Balance to finance</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_PCP_Advance" />
            </td>
        </tr>
        <tr>
            <th>Initial payment</th>
            <td>&pound;<% If WZ_PCP_FirstPayment.Text <> "~" Then %>
                <asp:Literal runat="server"
                    ID="WZ_PCP_FirstPayment" /><% Else %>0.00<% End If %>
            </td>
        </tr>
        <tr>
            <th>
                <asp:Literal runat="server"
                    ID="WZ_PCP_NumberOfRegularPayments" /> Regular monthly payments
            </th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_PCP_RegularPayment" />
            </td>
        </tr>
        <tr>
            <th>Followed by a final payment</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_PCP_FinalPayment" />
            </td>
        </tr>
        <tr>
            <th>Term of agreement</th>
            <td>
                <asp:Literal runat="server"
                    ID="WZ_PCP_Term" /> months
            </td>
        </tr>
        <tr>
            <th>Total amount payable</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_PCP_TotalPayable" />
            </td>
        </tr>
        <tr>
            <th>Acceptance fee<% If WZ_PCP_AcceptanceFeeSpread.Text = "True" Then%>*<% Else%>&dagger;<% End If%>
                <asp:Literal runat="server"
                    ID="WZ_PCP_AcceptanceFeeSpread"
                    Visible="false" />
            </th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_PCP_AcceptanceFee" />
            </td>
        </tr>
        <tr>
            <th>Option to purchase fee**</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_PCP_OptionToPurchaseFee" />
            </td>
        </tr>
        <tr>
            <th>Representative APR </th>
            <td>
                <asp:Literal runat="server"
                    ID="WZ_PCP_APR" />%
            </td>
        </tr>
        <tr>
            <th>Interest rate (fixed)</th>
            <td>
                <asp:Literal runat="server"
                    ID="WZ_PCP_InterestRate" />%
            </td>
        </tr>
    </table>
    <%
			' CarFinanceChecker PCP Check'
			If WZ_PCP_QuoteUID.Text <> "~" Then
			
				lnkWZ_PCP_CarFinanceChecker.NavigateUrl ="https://yourdomainname." & strUATMode & "carfinancechecker.com/?ProposerCode=YourProposerCode" & _
				"&QuoteUID=" & WZ_PCP_QuoteUID.Text & _
				"&VRM=" & RegNumber.Text & _
				"&ReturnURL=" & Server.UrlEncode(HttpContext.Current.Request.URL.ToString) & _
				"&ImageURL=" & Server.UrlEncode(Images.ImageUrl)
			
			Else
				lnkWZ_PCP_CarFinanceChecker.Visible = False
			End If
			
			%>
    <asp:HyperLink ID="lnkWZ_PCP_CarFinanceChecker"
        runat="server"
        CssClass="btn btn-primary"
        Text="Free Finance Check"
        Target="_blank"></asp:HyperLink>
    <asp:Literal runat="server"
        ID="WZ_PCP_QuoteUID"
        Visible="false" />
    <%  
                COGWebzationApplyLink_V1_PCP.RegNumber = RegNumber.Text
                COGWebzationApplyLink_V1_PCP.QuoteUID = WZ_PCP_QuoteUID.Text
                COGWebzationApplyLink_V1_PCP.ImageURL = Images.ImageURL
                COGWebzationApplyLink_V1_PCP.LoadData()
            %>
    <p class="btn btn-primary"
        onclick="_gaq.push (['_trackEvent', 'PCP Apply', 'Click']);">
        <COG:COGWebzationApplyLink_V1 ID="COGWebzationApplyLink_V1_PCP"
            runat="server"
            ButtonText="Apply for PCP finance" />
    </p>
    <p class="btn btn-primary"><a href="/contact-us/?Make=<%=Manufacturer.Text%>&amp;Model=<%=Model.Text%> <%=Version.Text%> <%=BodyType.Text%>&amp;Reg=<%=RegNumber.Text%>&amp;Enquiry_Type=PCP Finance Enquiry">Tell Me More</a></p>
</div>
<% End If %>
<!--PCP finance end-->
<!--LP finance start-->
<% If WZ_LPC_TotalCashPrice.Text <> "~" Then %>
<div id="lp-finance"
    class="finance-col end">
    <table>
        <tr>
            <th colspan="2">LP Finance - Representative Example</th>
        </tr>
        <tr>
            <th>Total Price</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_LPC_TotalCashPrice" />
            </td>
        </tr>
        <tr>
            <th>Total Deposit</th>
            <td>&pound;<% If WZ_PCP_TotalDeposit.Text <> "~" Then %>
                <asp:Literal runat="server"
                    ID="WZ_LPC_TotalDeposit" /><% Else %>0.00<% End If %>
            </td>
        </tr>
        <tr>
            <th>Balance to finance</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_LPC_Advance" />
            </td>
        </tr>
        <tr>
            <th>Initial payment</th>
            <td>&pound;<% If WZ_LPC_FirstPayment.Text <> "~" Then %>
                <asp:Literal runat="server"
                    ID="WZ_LPC_FirstPayment" /><% Else %>0.00<% End If %>
            </td>
        </tr>
        <tr>
            <th>
                <asp:Literal runat="server"
                    ID="WZ_LPC_NumberOfRegularPayments" /> Regular monthly payments
            </th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_LPC_RegularPayment" />
            </td>
        </tr>
        <tr>
            <th>Followed by a final payment</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_LPC_FinalPayment" />
            </td>
        </tr>
        <tr>
            <th>Term of agreement</th>
            <td>
                <asp:Literal runat="server"
                    ID="WZ_LPC_Term" /> months
            </td>
        </tr>
        <tr>
            <th>Total amount payable</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_LPC_TotalPayable" />
            </td>
        </tr>
        <tr>
            <th>Acceptance fee<% If WZ_LPC_AcceptanceFeeSpread.Text = "True" Then%>*<% Else%>&dagger;<% End If%>
                <asp:Literal runat="server"
                    ID="WZ_LPC_AcceptanceFeeSpread"
                    Visible="false" />
            </th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_LPC_AcceptanceFee" />
            </td>
        </tr>
        <tr>
            <th>Option to purchase fee**</th>
            <td>&pound;
                <asp:Literal runat="server"
                    ID="WZ_LPC_OptionToPurchaseFee" />
            </td>
        </tr>
        <tr>
            <th>Representative APR </th>
            <td>
                <asp:Literal runat="server"
                    ID="WZ_LPC_APR" />%
            </td>
        </tr>
        <tr>
            <th>Interest rate (fixed)</th>
            <td>
                <asp:Literal runat="server"
                    ID="WZ_LPC_InterestRate" />%
            </td>
        </tr>
    </table>
    <%
			' CarFinanceChecker LPC Check'
			If WZ_LPC_QuoteUID.Text <> "~" Then
			
				lnkWZ_LPC_CarFinanceChecker.NavigateUrl ="https://yourdomainname." & strUATMode & "carfinancechecker.com/?ProposerCode=YourProposerCode" & _
				"&QuoteUID=" & WZ_LPC_QuoteUID.Text & _
				"&VRM=" & RegNumber.Text & _
				"&ReturnURL=" & Server.UrlEncode(HttpContext.Current.Request.URL.ToString) & _
				"&ImageURL=" & Server.UrlEncode(Images.ImageUrl)
			
			Else
				lnkWZ_LPC_CarFinanceChecker.Visible = False
			End If
			
			%>
    <asp:HyperLink ID="lnkWZ_LPC_CarFinanceChecker"
        runat="server"
        CssClass="btn btn-primary"
        Text="Free Finance Check"
        Target="_blank"></asp:HyperLink>
    <asp:Literal runat="server"
        ID="WZ_LPC_QuoteUID"
        Visible="false" />
    <%  
                COGWebzationApplyLink_V1_LPC.RegNumber = RegNumber.Text
                COGWebzationApplyLink_V1_LPC.QuoteUID = WZ_LPC_QuoteUID.Text
                COGWebzationApplyLink_V1_LPC.ImageURL = Images.ImageURL
                COGWebzationApplyLink_V1_LPC.LoadData()
            %>
    <p class="btn btn-primary"
        onclick="_gaq.push (['_trackEvent', 'LP Apply', 'Click']);">
        <COG:COGWebzationApplyLink_V1 ID="COGWebzationApplyLink_V1_LPC"
            runat="server"
            ButtonText="Apply for LP finance" />
    </p>
    <p class="btn btn-primary"><a href="/contact-us/?Make=<%=Manufacturer.Text%>&amp;Model=<%=Model.Text%> <%=Version.Text%> <%=BodyType.Text%>&amp;Reg=<%=RegNumber.Text%>&amp;Enquiry_Type=LP Finance Enquiry">Tell Me More</a></p>
</div>
<% End If %>
<!--LP finance end-->
<p><small>Finance available subject to status. Indemnities may be required. Other finance offers may be available but cannot be used in conjunction with this offer. We work with a number of carefully selected credit providers who may be able to offer you finance for your purchase. We are only able to offer finance products from these providers. Postal address: <%=Website_Name.Text%></small></p>
<p><small>* Spread over the term<br>
        ** Included in final payment<br>
        &dagger; Included in initial payment</small></p>
<%Else%>
<p>For more information about financing your vehicle purchase, please <a href="/contact-us/?Make=<%=Manufacturer.Text%>&amp;Model=<%=Model.Text%> <%=Version.Text%> <%=BodyType.Text%>&amp;Reg=<%=RegNumber.Text%>&amp;Enquiry_Type=Finance Enquiry">contact us</a>.</p>
<%End If%>