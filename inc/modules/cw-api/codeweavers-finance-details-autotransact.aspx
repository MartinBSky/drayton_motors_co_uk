<bsk-cw-api-sliders handle-size="small"
    class="border-start border-bottom border-end border-top-0 d-block pb-5">
    <!--#include file="/inc/modules/cw-api/hidden/literals-autotransact.aspx" -->
    <!--#include file="/inc/modules/cw-api/hidden/literals.aspx" -->
    <!--#include file="/inc/modules/cw-api/hidden/data-controls.aspx" -->
    <asp:UpdatePanel ID="CWPanel"
        runat="server"
        UpdateMode="Conditional">
        <ContentTemplate>
            <!--#include file="/inc/modules/cw-api/hidden/input-fields.aspx" -->
            <!--#include file="/inc/modules/cw-api/finance-type-selection-buttons-autotransact.aspx" -->
            <% If (litApiError.Text.ToLower() = "true") Then %>
            <p>No quote available : CW API Error is <%= litApiError.Text %></p>
            <% Else %>
            <!--#include file="/inc/modules/cw-api/hidden/finance-literals-as-json.aspx" -->
            <!--#include file="/inc/modules/cw-api/finance-table-modal.aspx" -->
            <% End If %>
        </ContentTemplate>
    </asp:UpdatePanel>
    <span slot="bottom"
        class="px-5 px-xl-0">
        <!--#include file="/inc/modules/cw-api/quote-action-buttons-autotransact.aspx" -->
    </span>
</bsk-cw-api-sliders>
<script defer
    src="<%= litJourneyLauncher.Text %>"></script>
<!--#include file="/inc/modules/cw-api/codeweavers-valuation.aspx" -->