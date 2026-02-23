<bsk-cw-api-sliders handle-size="small">
    <asp:UpdatePanel ID="CWPanel" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <%-- HIDDEN FROM USER : START --%>
            <!--#include file="/inc/modules/cw-api/hidden/literals.aspx" -->
            <!--#include file="/inc/modules/cw-api/hidden/data-controls.aspx" -->
            <!--#include file="/inc/modules/cw-api/hidden/input-fields.aspx" -->
            <!--#include file="/inc/modules/cw-api/hidden/finance-literals-as-json.aspx" -->
            <%-- HIDDEN FROM USER : END --%>
            <%-- VISIBLE TO USER : START --%>
            <% If (litApiError.Text.ToLower() = "true") Then %>
            <p>No quote available : CW API Error is <%= litApiError.Text %></p>
            <% Else %>
            <!--#include file="/inc/modules/cw-api/finance-type-selection-buttons.aspx" -->
            <!--#include file="/inc/modules/cw-api/finance-table-modal.aspx" -->
            <% End If %>
            <%-- VISIBLE TO USER : END --%>
        </ContentTemplate>
    </asp:UpdatePanel>
    <span id="quote-action-buttons" class="d-flex flex-wrap gap-2 my-3">
        <!--#include file="/inc/modules/cw-api/quote-action-buttons.aspx" -->
        <a href="#" role="button" class="rep-example-modal-trigger w-100 text-muted" data-bs-toggle="modal" data-bs-target="#repExampleModal"><i class="fa-regular fa-table me-2"></i> <span class="text-underline">Representative Example</span></a>
    </span>
</bsk-cw-api-sliders>
<script defer src="<%= litJourneyLauncher.Text %>"></script>

