<%-- CW API RETURNED DATA : START --%>
<asp:UpdatePanel ID="CWPanel_Modal"
    runat="server"
    UpdateMode="Conditional">
    <ContentTemplate>
        <div class="modal tester fade"
            id="repExampleModal"
            tabindex="-1"
            aria-labelledby="repExampleModalLabel"
            aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header justify-content: end;">
                        <button type="button"
                            class="btn-close"
                            data-bs-dismiss="modal"
                            aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div>
                            <p class="text-center">
                                Your <%=Manufacturer.Text %> <%= Model.Text%> for
                                <strong>&pound;<%= litRegularPayment.Text %></strong> a month at
                                <strong><%= litApr.Text %>%</strong> APR <br />
                                <strong>&pound;<%= litResidual.Text %></strong> optional final payment
                            </p>
                            <%-- CW API Data As Table : START --%>
                            <COG:CodeweaversDisplayBlock runat="server"
                                TableCSSClass="cw-api-table table text-start"
                                TRCSSClass="cw-api-table__row"
                                TDCSSClass="cw-api-table__td" />
                            <%-- CW API Data As Table : END --%>
                            <% If TermsAndConditions.text <> "" Then %>
                            <div class=""
                                id="codeweaversTermsAndConditions">
                                <h5 class="text-center mb-2">Terms &amp; Conditions</h5>
                                <p class="text-center"><%=TermsAndConditions.text%></p>
                            </div>
                            <% End If %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </ContentTemplate>
</asp:UpdatePanel>
<%-- CW API RETURNED DATA : END --%>