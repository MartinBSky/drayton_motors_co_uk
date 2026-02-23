<%
Dim offersTabDataList As New List(Of Object)
offersTabDataList.Add(New With { .Title = _cogCmsNewCarModel.OffersTitle1, .Offers = _cogCmsNewCarModel.Offers })
offersTabDataList.Add(New With { .Title = _cogCmsNewCarModel.OffersTitle2, .Offers = _cogCmsNewCarModel.Offers2 })
offersTabDataList.Add(New With { .Title = _cogCmsNewCarModel.OffersTitle3, .Offers = _cogCmsNewCarModel.Offers3 })
offersTabDataList.Add(New With { .Title = _cogCmsNewCarModel.OffersTitle4, .Offers = _cogCmsNewCarModel.Offers4 })
offersTabDataList.Add(New With { .Title = _cogCmsNewCarModel.OffersTitle5, .Offers = _cogCmsNewCarModel.Offers5 })
Dim tabTitles As String = String.Join(",", offersTabDataList.Where(Function(x) Not String.IsNullOrEmpty(x.Title)).Select(Function(x) x.Title))
%>
<div class="container-fluid">
    <h2 class="h1 pt-4">Offers Tabs</h2>
    <bsk-tabs-toggle target="#tabs"
        toggle-one-label="test one"
        toggle-two-label="test two"></bsk-tabs-toggle>
    <bsk-tabs id="tabs"
        tabs="<%=tabTitles%>"
        active-index="1">
        <% For Each offersSet In offersTabDataList %>
        <div slot="<%= LCase(offersSet.Title).replace(" ", "-") %>">
            <h2 class="text-center"><%=offersSet.Title %></h2>
            <% If offersSet.Offers.Count > 0 Then %>
            <bsk-standard-carousel unique-target="offers-one-slider"
                xxl-items="4"
                arrows="true"
                dots="true">
                <span slot="cards">
                    <% For Each offer In offersSet.Offers %>
                    <!--#include file="/COGTemplates/COGCMS/OfferForList.aspx" -->
                    <% Next %>
                </span>
            </bsk-standard-carousel>
            <% End If %>
        </div>
        <% Next %>
    </bsk-tabs>
</div>