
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
    ' ImageThumb variable to adjust image quality. '
    ' To be used for LazyLoad. '
    Dim ImageThumb = Images.ImageURL
    Dim Quality = Instr(ImageThumb,"&quality")

    ' Remove quality query string '
    If Quality Then 
        ImageThumb = Left(ImageThumb,Quality-1)
    End If

    ' Add quality query string to value: 1 '
    If Instr(ImageThumb,"?")
        ImageThumb += "&amp;quality=1"
    Else
        ImageThumb += "?quality=1"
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
                <img src="<%=Images.ImageURL%>"
                    alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#"
                    class="card-img-top">
            </noscript>
        </a>
        <div class="card-body">
            <h3 class="card-title fs-6">
                <a href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>"
                    class="text-muted text-decoration-none gtm-track--repeater_heading">
                    <span><%=Manufacturer.Text %></span>
                    <span><%=Model.Text %></span>
                    <span><%=Version.Text %></span>
                </a>
            </h3>
            <%
        If IsNumeric(DiscountPrice.Text) And IsNumeric(Price.Text) Then
          Saving.Text = FormatNumber(DiscountPrice.Text - Price.Text, 0)
        End If
      %>
            <table class="d-flex mb-4">
                <tbody class="w-100">
                    <tr class="d-flex justify-content-between">
                        <th>Price</th>
                        <td>£<%=Price.Text %></td>
                    </tr>
                    <% If DiscountPrice.Text <> "~" AndAlso DiscountPrice.Text <> "" Then %>
                    <% If CInt(DiscountPrice.Text) > CInt(Price.Text) Then %>
                    <tr class="d-flex justify-content-between">
                        <th>Was</th>
                        <td>£<%=DiscountPrice.Text %></td>
                    </tr>
                    <tr class="d-flex justify-content-between">
                        <th>Save</th>
                        <td>£<%=Saving.Text %></td>
                    </tr>
                    <% End If %>
                    <% End If %>
                </tbody>
            </table>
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
            <p class="used-list-vehicle__features"><%=Options.Text %></p>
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
            <!--#include file="/inc/modules/finance/ivendi/ivendi-finance-repeat.aspx" -->
        </div>
    </article>
</div>