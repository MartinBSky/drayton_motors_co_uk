<div class="container">
    <div class="row">
        <div class="col">
            <h2>Our Location</h2>
            <%
            DealerInfo.DealerID = DealerID.Text
            DealerInfo.LoadData()
            %>
            <COG:COGDealerRepeater_V1 ID="DealerInfo" runat="server" Template="/COGTemplates/Dealer/DealerLocation.ascx" />
        </div>
    </div>
</div>