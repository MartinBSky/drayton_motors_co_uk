<fieldset class="card mb-2">
    <legend class="card-header">
        <h4>Finance terms</h4>
    </legend>
    <div class="card-body">
        <div class="mb-3">
            <label class="form-label"
                for="COGWebzationTerm_V1">Months</label>
            <COG:COGWebzationTerm_V1 runat="server"
                ID="COGWebzationTerm_V1"
                CssClass="form-select" />
        </div>
        <div class="mb-3">
            <label class="form-label"
                for="COGWebzationDeposit_V1">Deposit</label>
            <COG:COGWebzationDeposit_V1 runat="server"
                ID="COGWebzationDeposit_V1"
                CssClass="form-select" />
        </div>
        <div class="mb-3">
            <label class="form-label"
                for="COGWebzationMileage_V1">Miles</label>
            <COG:COGWebzationMileage_V1 runat="server"
                ID="COGWebzationMileage_V1"
                CssClass="form-select" />
        </div>
        <div class="text-end">
            <COG:COGWebzationSubmit_V1 runat="server"
                ID="COGWebzationSubmit_V1"
                CSSClass="btn btn-primary finance-controls__submit gtm-track--submit_finance"
                ButtonText="Update" />
        </div>
    </div>
</fieldset>