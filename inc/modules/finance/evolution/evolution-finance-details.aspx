<style type="text/css">
    .financeproposal-calculator-coloumn-3 label {
        width: 100%;
        margin: 0;
    }

    .calc-btn-container button {
        background: #10263a !important;
    }

    .calc-btn-container button:hover {
        background: #FF6C00 !important;
    }

    .financeproposal-calc-wrapper select[name="finance-credit-apr"] {
        float: none !important;
    }

    .financeproposal-calc-wrapper select[name="hp-term"] {
        float: none !important;
    }
</style>
<% Mileage.Text = Replace(Mileage.Text,",","") %>
<% Price.Text = Replace(Price.Text,",","") %>
<script type="text/javascript"
    src="//financeproposal.co.uk/widget2/widget.js?ice_id=###&price=<%=Price.Text%>&registration_date=<%=RegYear.Text %>-01-01&vrm=<%=RegPlate.Text %>&cap_code=<%=CapCode.Text%>&mileage=<%=Mileage.Text%>"></script>