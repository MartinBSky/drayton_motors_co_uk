<!-- Slider with table layout -->
<section class="bg-primary py-1 p-xl-6"
    id="cw-finance-section">
    <div class="container-xxl px-0 px-xl-3">
        <bsk-cw-api-sliders handle-size="small">
            <!--#include file="/inc/modules/cw-api/hidden/literals.aspx" -->
            <!--#include file="/inc/modules/cw-api/hidden/data-controls.aspx" -->
            <asp:UpdatePanel ID="CWPanel"
                runat="server"
                UpdateMode="Conditional">
                <ContentTemplate>
                    <!--#include file="/inc/modules/cw-api/hidden/input-fields.aspx" -->
                    <!--#include file="/inc/modules/cw-api/finance-type-selection-buttons.aspx" -->
                    <% If (litApiError.Text.ToLower() = "true") Then %>
                    <p>No quote available : CW API Error is <%= litApiError.Text %></p>
                    <% Else %>
                    <!--#include file="/inc/modules/cw-api/hidden/finance-literals-as-json.aspx" -->
                    <% End If %>
                </ContentTemplate>
            </asp:UpdatePanel>
            <asp:UpdatePanel ID="repExample"
                runat="server"
                updatemode="always">
                <ContentTemplate>
                    <% If (litApiError.Text.ToLower() <> "true") Then %>
                    <div class="px-3 pb-6 pt-6 pb-lg-5 pt-xl-4 ps-xl-5">
                        <h3 class="mb-4 h4 text-white">
                            <% If (litType.Text = "PCP") Then %>
                            Personal Contract Purchase (PCP)
                            <% ElseIf (litType.Text = "Hire Purchase") Then %>
                            Hire Purchase (HP)
                            <% ElseIf (litType.Text = "CS") Then %>
                            Contract Hire (CS)
                            <% Else %>
                            <%= litType.text %>
                            <% End If %>
                        </h3>
                        <p class="text-white">Representative Example</p>
                        <table class="cw-api-table table text-start mb-0">
                            <tbody>
                                <tr class="cw-api-table__row">
                                    <td class="cw-api-table__td"><%=litNumberOfPayments.Text%> monthly payments of</td>
                                    <td class="cw-api-table__td">£<%=litRegularPayment.Text%></td>
                                </tr>
                                <tr class="cw-api-table__row">
                                    <td class="cw-api-table__td">Cash price</td>
                                    <td class="cw-api-table__td">£<%=Price.Text%></td>
                                </tr>
                                <tr class="cw-api-table__row">
                                    <td class="cw-api-table__td">Customer deposit</td>
                                    <td class="cw-api-table__td">£<%=litDepositCash.Text%></td>
                                </tr>
                                <tr class="cw-api-table__row">
                                    <td class="cw-api-table__td">Amount of credit</td>
                                    <td class="cw-api-table__td">£<%=litBalance.Text %></td>
                                </tr>
                                <tr class="cw-api-table__row">
                                    <td class="cw-api-table__td">Term</td>
                                    <td class="cw-api-table__td"><%=litTerm.Text%> months</td>
                                </tr>
                                <tr class="cw-api-table__row">
                                    <% 
                    Dim str, financeOptions, financeOption, arr, value
                    str = litFees.Text
                    financeOptions = Split(str, ";")
  
                    For Each financeOption In financeOptions
                        arr = Split(financeOption, ":")
                        If UBound(arr) > 0 Then
                            If Trim(arr(0)) = "Option" Then %>
                                    <td class="cw-api-table__td">Option to purchase fee</td>
                                    <td class="cw-api-table__td">£<%=Trim(arr(1)).Replace(",","")%></td>
                                    <%Exit For
                            End If
                        End If
                    Next
                    %>
                                </tr>
                                <tr class="cw-api-table__row">
                                    <td class="cw-api-table__td">Total amount payable</td>
                                    <td class="cw-api-table__td">£<%=litTotalAmountPayable.Text%></td>
                                </tr>
                                <tr class="cw-api-table__row">
                                    <td class="cw-api-table__td">Fixed rate of interest</td>
                                    <td class="cw-api-table__td"><%=litRateOfInterest.Text%>%</td>
                                </tr>
                                <tr class="cw-api-table__row">
                                    <td class="cw-api-table__td fw-bold"
                                        colspan="2">Representative <%=litAPR.Text%>% APR (Fixed)</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <% End if %>
                </ContentTemplate>
            </asp:UpdatePanel>
            <!--#include file="/inc/modules/cw-api/quote-action-buttons.aspx" -->
        </bsk-cw-api-sliders>
    </div>
</section>
<script defer
    src="<%= litJourneyLauncher.Text %>"></script>
<!--#include file="/inc/bluesky-elements/vehicle-shared/bsk-cw-api-slider-options/bsk-cw-api-sliders-v2.html" -->