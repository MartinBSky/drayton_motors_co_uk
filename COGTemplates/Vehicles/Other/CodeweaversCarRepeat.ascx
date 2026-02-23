<asp:Literal ID="Stock_ID"
    runat="server"
    visible="false" />
<asp:Literal ID="DealerID"
    runat="server"
    visible="false" />
<asp:Literal ID="DiscountPrice"
    runat="server"
    visible="false" />
<asp:Literal ID="Price"
    runat="server"
    visible="false" />
<asp:Literal ID="Saving"
    runat="server"
    visible="false" />
<asp:Literal ID="Manufacturer"
    runat="server"
    visible="false" />
<asp:Literal ID="Model"
    runat="server"
    visible="false" />
<asp:Literal ID="Version"
    runat="server"
    visible="false" />
<asp:Literal ID="Colour"
    runat="server"
    visible="false" />
<asp:Literal ID="Mileage"
    runat="server"
    visible="false" />
<asp:Literal ID="FuelType"
    runat="server"
    visible="false" />
<asp:Literal ID="RegYear"
    runat="server"
    visible="false" />
<asp:Literal ID="RegNumber"
    runat="server"
    visible="false" />
<asp:Literal ID="RegPlate"
    runat="server"
    visible="false" />
<asp:Literal ID="Transmission"
    runat="server"
    visible="false" />
<asp:Literal ID="BodyType"
    runat="server"
    visible="false" />
<asp:Literal ID="Doors"
    runat="server"
    visible="false" />
<asp:Literal ID="Seats"
    runat="server"
    visible="false" />
<asp:Literal ID="Images_2"
    runat="server"
    visible="false" />
<asp:Literal ID="COGUsedURL"
    runat="server"
    visible="false" />
<asp:Literal ID="Options"
    runat="server"
    visible="false" />
<asp:Literal ID="MPG"
    runat="server"
    visible="false" />
<asp:Literal ID="TaxCost"
    runat="server"
    visible="false" />
<asp:Literal ID="CO2"
    runat="server"
    visible="false" />
<asp:Literal runat="server"
    ID="IsReserved"
    Visible="false" />
<asp:Literal runat="server"
    ID="IsExDemoCar"
    Visible="false" />
<asp:Literal runat="server"
    ID="ManagersSpecial"
    Visible="false" />
<asp:Literal runat="server"
    ID="FranchiseApproved"
    Visible="false" />
<asp:Literal runat="server"
    ID="IsVan"
    Visible="false" />
<asp:Literal runat="server"
    ID="VAT"
    Visible="false" />
<asp:Literal runat="server"
    ID="VideoURL"
    Visible="false" />
<asp:Literal runat="server"
    ID="CW_LowestRegularPayment"
    Visible="False" />
<%
  ListDealerLocation.DealerID = DealerID.Text
  ListDealerLocation.LoadData()
%>
<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->
<asp:Image ID="Images"
    runat="server"
    Width="300"
    Visible="false" />
<%
    Dim ImageThumb = ""
    If Images.ImageUrl.Contains("noimage") Then
        ' Do nothing as no image found '
    Else
        Dim imageUri As New Uri(Images.ImageUrl)
        Dim imageUrl = imageUri.Query
        Dim newquery = HttpUtility.ParseQueryString(imageUrl)
        newquery.Set("quality", "1")
        ImageThumb = imageUri.OriginalString.Substring(0, imageUri.OriginalString.IndexOf("?")) + "?" + newquery.ToString
    End If
%>
<div class="col-12 col-md-6 col-xl-4 list-col-12 mb-4 grid-item">
    <article class="card text-center">
        <!--#include file="/inc/tracking/schema/used-car-repeat.aspx" -->
        <a href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>"
            class="gtm-track--repeater_image card-head"
            title="<%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> (<%=RegNumber.Text %>) | £<%=Price.Text %>"
            data-vehicle_regyear="<%=RegYear.Text %>"
            data-vehicle_manufacturer="<%=Manufacturer.Text%>"
            data-vehicle_model="<%=Model.Text%>"
            data-vehicle_version="<%=Version.Text %>"
            data-vehicle_price="<%=Price.Text.Replace(",","") %>"
            data-vehicle_stockid="<%=Stock_ID.Text%>"
            data-item_index="<%# DataBinder.Eval(Container, "ItemIndex") + 1 %>"
            data-link_identifier="list image"
            data-item_description="Car Thumbnail">
            <img src="<%=ImageThumb %>"
                data-src="<%=Images.ImageURL%>"
                width="300"
                alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> <%=Colour.Text %> at #sitename#"
                class="card-img-top lazyload" />
            <noscript>
                <img class="card-img-top"
                    src="<%=Images.ImageURL%>"
                    alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#">
            </noscript>
        </a>
        <div class="card-body">
            <h3 class="card-title fs-6">
                <a href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>"
                    class="text-muted text-decoration-none gtm-track--repeater_heading">
                    <span class="small fw-bold d-block"><%=Manufacturer.Text %></span>
                    <span><%=Model.Text %></span>
                    <span><%=Version.Text %></span>
                </a>
            </h3>
            <%
        If IsNumeric(DiscountPrice.Text) And IsNumeric(Price.Text) Then
          Saving.Text = FormatNumber(DiscountPrice.Text - Price.Text, 0)
        End If
      %>
            <% If CW_LowestRegularPayment.Text <> "~" AndAlso CW_LowestRegularPayment.Text <> "" Then %>
            <table class="d-flex mb-4">
                <tbody class="w-100">
                    £<%=CW_LowestRegularPayment.Text%>p/m
                    <tr class="d-flex justify-content-between">
                        <th data-bs-toggle="tooltip"
                            data-bs-placement="right"
                            title="Lowest Regular Payment">LRP</th>
                        <td>£<%=Price.Text %></td>
                    </tr>
                </tbody>
            </table>
            <% End If %>
            <table class="d-flex mb-2">
                <tbody class="w-100">
                    <tr class="d-flex justify-content-between">
                        <th>Color</th>
                        <td><%= Colour.Text %></td>
                    </tr>
                    <tr class="d-flex justify-content-between">
                        <th>Mileage</th>
                        <td><%= Mileage.Text %> miles</td>
                    </tr>
                    <tr class="d-flex justify-content-between">
                        <th>Fuel</th>
                        <td><%= FuelType.Text %></td>
                    </tr>
                    <tr class="d-flex justify-content-between">
                    </tr>
                    <tr class="d-flex justify-content-between">
                        <th>Transmission</th>
                        <td><%= Transmission.Text %></td>
                    </tr>
                    <tr class="d-flex justify-content-between">
                        <th>Reg Year</th>
                        <td><%= RegYear.Text %> (<%=RegPlate.Text %>)</td>
                    </tr>
                    <tr class="d-flex justify-content-between">
                        <th>Location</th>
                        <td>
                            <COG:COGDealerRepeater_V1 ID="ListDealerLocation"
                                runat="server"
                                Template="/COGTemplates/Dealer/ListDealerLocation.ascx" />
                        </td>
                    </tr>
                </tbody>
            </table>
            <%
      If Options.Text <> "~" Then
        If Options.Text.Length > 150 Then
          Options.Text = Left(Options.Text, 155) + "..."
        End If
      %>
            <p><%=Options.Text %></p>
            <% End If %>
            <a href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>"
                class="d-flex justify-content-center btn btn-outline-primary btn-block gtm-track--btn_view_vehicle"
                data-vehicle_regyear="<%=RegYear.Text %>"
                data-vehicle_manufacturer="<%=Manufacturer.Text%>"
                data-vehicle_model="<%=Model.Text%>"
                data-vehicle_version="<%=Version.Text %>"
                data-vehicle_price="<%=Price.Text.Replace(",","") %>"
                data-vehicle_stockid="<%=Stock_ID.Text%>"
                data-item_index="<%# DataBinder.Eval(Container, "ItemIndex") + 1 %>"
                data-link_identifier="list button"
                data-item_description="Car Thumbnail">
                View car details
            </a>
        </div>
    </article>
</div>