<span id="quote-action-buttons">
    <asp:UpdatePanel ID="UpdatePanelFinanceValues" runat="server" UpdateMode="Always">
        <ContentTemplate>
            <%-- CW API INPUT QUOTE ACTION BUTTONS : START --%>
                <COG:CodeWeaversQuoteActionButton runat="server" CssClass="btn btn-primary col-12 col-md-auto">
                    Apply for finance
                </COG:CodeWeaversQuoteActionButton>
                <COG:CodeWeaversQuoteActionButton runat="server" ActionType="MotorCreditCheck"
                    cssclass="btn btn-secondary col-12 col-md-auto">
                    credit check
                </COG:CodeWeaversQuoteActionButton>
                <%-- CW API INPUT QUOTE ACTION BUTTONS : END --%>
                    <a href="#" role="button" class="rep-example-modal-trigger w-100 mt-4" data-bs-toggle="modal"
                        data-bs-target="#repExampleModal"><i class="fa-solid fa-circle-info me-2"></i>
                        <span class="text-center text-underline text-uppercase fw-bold"><small>Representative
                                Example</small></span></a>
        </ContentTemplate>
    </asp:UpdatePanel>
</span>