<%-- CW API INPUT QUOTE ACTION BUTTONS : START --%>
<%If ATCanFinance.Text = "True" Then %>
<COG:AutoTransactCTAButton runat="server"
    Intent="Finance"
    CssClass="btn btn-primary my-0">
    AT : Apply for Finance
</COG:AutoTransactCTAButton>
<%End If %>
<%If ATCanReserve.Text = "True" %>
<COG:AutoTransactCTAButton runat="server"
    Intent="Reservation"
    CssClass="btn btn-primary col-12 mb-2">
    AT : Reserve This Vehicle
</COG:AutoTransactCTAButton>
<%End If %>
<%If ATCanFullPurchase.Text = "True"Then %>
<COG:AutoTransactCTAButton runat="server"
    Intent="FullPurchase"
    CssClass="btn btn-black col-12 mb-2">
    AT : Buy Online
</COG:AutoTransactCTAButton>
<%End If %>
<%-- CW API INPUT QUOTE ACTION BUTTONS : END --%>