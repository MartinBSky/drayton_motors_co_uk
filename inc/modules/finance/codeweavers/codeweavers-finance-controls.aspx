<div class="card md-4"
    id="finance-controls">
    <div class="card-header">
        <h4 class="card-title">Finance terms</h4>
    </div>
    <div class="card-body">
        <div class="mb-3">
            <label class="form-label"
                for="COGCodeWeaverTerm_V1">Adjust Term</label>
            <div class="input-group">
                <COG:COGCodeWeaverTerm_V1 ID="COGCodeWeaverTerm_V1"
                    runat="server"
                    CssClass="form-select" />
            </div>
        </div>
        <div class="mb-3">
            <label class="form-label"
                for="COGCodeWeaverDeposit_V1">Adjust Deposit</label>
            <div class="input-group">
                <span class="input-group-text">&pound;</span>
                <COG:COGCodeWeaverDeposit_V1 ID="COGCodeWeaverDeposit_V1"
                    runat="server"
                    CssClass="form-control" />
                <span class="visually-hidden">Pounds</span>
            </div>
        </div>
        <div class="mb-3">
            <label class="form-label"
                for="COGCodeWeaverMileage_V1">Adjust Mileage</label>
            <div class="input-group">
                <COG:COGCodeWeaverMileage_V1 ID="COGCodeWeaverMileage_V1"
                    runat="server"
                    CssClass="form-select" />
                <span class="input-group-text">Miles</span>
            </div>
        </div>
        <div class="text-end">
            <COG:COGCodeWeaverSubmit_V1 ID="COGCodeWeaverSubmit_V1"
                runat="server"
                ButtonText="Update"
                CSSClass="btn btn-primary finance-controls__submit gtm-track--submit_finance" />
        </div>
    </div>
</div>