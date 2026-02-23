<%
Featured_Offers.Category = Model.Text
Featured_Offers.LoadOfferData()
%>
<% If Featured_Offers.GetCount <> 0 Then %>
<div class="container">
    <div class="row">
        <COG:COGDynamicRepeater_V1 ID="Featured_Offers"
            runat="server"
            ItemsPerPage="4"
            Template="/COGTemplates/Offers/OffersRepeater.ascx"
            DataType="OfferData"
            LoadOnPageLoad="false" />
    </div>
</div>
<% End If %>