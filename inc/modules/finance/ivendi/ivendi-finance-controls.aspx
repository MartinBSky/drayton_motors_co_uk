<fieldset class="finance-controls">
  <legend>Adjust your finance terms</legend>
  <label class="finance-controls__field">
    Months
    <COG:COGWebzationTerm_V1 runat="server" ID="COGWebzationTerm_V1" CssClass="finance-controls__input" />
  </label>
  <label class="finance-controls__field">
    Deposit
    <COG:COGWebzationDeposit_V1 runat="server" ID="COGWebzationDeposit_V1" CssClass="finance-controls__input" />
  </label>
  <label class="finance-controls__field">
    Miles
    <COG:COGWebzationMileage_V1 runat="server" ID="COGWebzationMileage_V1" CssClass="finance-controls__input" />
  </label>
  <COG:COGWebzationSubmit_V1 runat="server" ID="COGWebzationSubmit_V1" CSSClass="btn btn--primary finance-controls__submit gtm-track--submit_finance" ButtonText="Update" />
</fieldset>
