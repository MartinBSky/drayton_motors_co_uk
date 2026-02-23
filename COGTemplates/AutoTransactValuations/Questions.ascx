<!--Template "/Templates/Questions.ascx" contents-->
<style>
    .panel-body input[type="radio"] {
        margin-right: .25rem;
    }
</style>
<asp:UpdatePanel runat="server"
    UpdateMode="Conditional"
    class="mt-2">
    <ContentTemplate>
        <asp:Panel runat="server"
            CssClass="panel panel-default">
            <div class="panel-heading mb-3">
                <strong>
                    <asp:Literal runat="server"
                        ID="questionText" />
                </strong>
            </div>
            <div class="panel-body">
                <COG:AutoTransactValuationQuestionRadioButtonList runat="server"
                    id="radio"
                    RepeatLayout="UnorderedList"
                    CssClass="col-12 list-unstyled d-flex gap-3" />
                <COG:AutoTransactValuationQuestionDropDown runat="server"
                    id="dropdown"
                    CssClass="col-auto dropdown form-control" />
                <div class="text-details bg-light px-3">
                    <asp:Literal runat="server"
                        ID="optionText" />
                </div>
            </div>
        </asp:Panel>
        <br />
    </ContentTemplate>
    <Triggers>
        <asp:AsyncPostBackTrigger ControlID="radio" />
        <asp:AsyncPostBackTrigger ControlID="dropdown" />
    </Triggers>
</asp:UpdatePanel>