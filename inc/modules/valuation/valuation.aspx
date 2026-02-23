<section class="card">

  <div class="card-body">

    <h2>Valuation Widget</h2>
    <p>Enter your registration number and mileage for an instant online valuation</p>

    <div class="form-group">
      <label class="form-label"for="txtRegNo1">Enter your reg</label>
      <asp:textbox id="txtRegNo1" cssclass="form-control" runat="server" placeholder="Enter Reg" onkeypress="return disableEnterKey(event)" ></asp:textbox>
    </div>
    <div class="form-group">
      <label class="form-label"for="txtMileageNo1">Enter your mileage</label>
      <asp:textbox id="txtMileageNo1" cssclass="form-control" runat="server" placeholder="Enter Mileage" onkeypress="return disableEnterKey(event)" ></asp:textbox>
    </div>

    <asp:button id="btnRegNoLookup1" runat="server" text="Go" cssclass="btn btn-primary gtm-track--btn_valuation" causesvalidation="true" onclientclick="PageRedirect(); return false;" />

    <script>
    function PageRedirect() {
      var registration = $("#txtRegNo1").val();
      var mileage = $("#txtMileageNo1").val();
      window.location.href = "/valuation/multi-step-valuation/?Registration=" + registration + "&Mileage=" + mileage;
    }
    </script>

  </div>
  
</section>