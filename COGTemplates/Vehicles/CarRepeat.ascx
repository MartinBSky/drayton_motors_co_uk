<%
' Component Type: COGTemplates/CarRepeat '
' Component Name: Default '
' Component URL: https://documentation.dev.cogplatform.co.uk/docs/1.0/components/cogtemplates/carrepeat/default/ '
%>

<asp:Literal ID="Stock_ID" runat="server" visible="false" />
<asp:Literal ID="DealerID" runat="server" visible="false" />
<asp:Literal ID="DiscountPrice" runat="server" visible="false" />
<asp:Literal ID="Price" runat="server" visible="false" />
<asp:Literal ID="Saving" runat="server" visible="false" />
<asp:Literal ID="Manufacturer" runat="server" visible="false" />
<asp:Literal ID="Model" runat="server" visible="false" />
<asp:Literal ID="Version" runat="server" visible="false" />
<asp:Literal ID="Colour" runat="server" visible="false" />
<asp:Literal ID="Mileage" runat="server" visible="false" />
<asp:Literal ID="FuelType" runat="server" visible="false" />
<asp:Literal ID="RegYear" runat="server" visible="false" />
<asp:Literal ID="RegNumber" runat="server" visible="false" />
<asp:Literal ID="RegPlate" runat="server" visible="false" />
<asp:Literal ID="Transmission" runat="server" visible="false" />
<asp:Literal ID="BodyType" runat="server" visible="false" />
<asp:Literal ID="Doors" runat="server" visible="false" />
<asp:Literal ID="Seats" runat="server" visible="false" />
<asp:Literal ID="Images_2" runat="server" visible="false" />
<asp:Literal ID="COGUsedURL" runat="server" visible="false" />
<asp:Literal ID="Options" runat="server" visible="false" />

<asp:Literal ID="MPG" runat="server" visible="false" />
<asp:Literal ID="TaxCost" runat="server" visible="false" />
<asp:Literal ID="CO2" runat="server" visible="false" />

<asp:Literal runat="server" ID="IsReserved" Visible="false"/>
<asp:Literal runat="server" ID="IsExDemoCar" Visible="false"/>
<asp:Literal runat="server" ID="ManagersSpecial" Visible="false"/>
<asp:Literal runat="server" ID="FranchiseApproved" Visible="false"/>
<asp:Literal runat="server" ID="IsVan" Visible="false"/>
<asp:Literal runat="server" ID="VAT" Visible="false"/>
<asp:Literal runat="server" ID="VideoURL" Visible="false"/>

<%
  ListDealerLocation.DealerID = DealerID.Text
  ListDealerLocation.LoadData()
%>

<asp:Image ID="Images" runat="server" Width="300" Visible="false" />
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

<div class="col-12 col-md-6 col-xl-4">
  <article class="used-list-vehicle bsk-card bsk-card--img-head">
    <!--#include file="/inc/tracking/schema/used-car-repeat.aspx" -->

    <a href="<%=COGUsedURL.Text %>" class="gtm-track--repeater_image used-list-vehicle__image-wrapper bsk-card__head" title="<%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> (<%=RegNumber.Text %>) | £<%=Price.Text %>" data-vehicle_regyear="<%=RegYear.Text %>" data-vehicle_manufacturer="<%=Manufacturer.Text%>" data-vehicle_model="<%=Model.Text%>" data-vehicle_version="<%=Version.Text %>" data-vehicle_price="<%=Price.Text.Replace(",","") %>" data-vehicle_stockid="<%=Stock_ID.Text%>" data-item_index="<%# DataBinder.Eval(Container, "ItemIndex") + 1 %>" data-link_identifier="list image" data-item_description="Car Thumbnail">

      <figure class="used-list-vehicle__image-figure">
        <img src="<%=ImageThumb %>" data-src="<%=Images.ImageURL%>" width="300" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> <%=Colour.Text %> at #sitename#" class="used-list-vehicle__image lazyload" />
        <noscript>
          <img src="<%=Images.ImageURL%>" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#">
        </noscript>
      </figure>

      <% 
        Dim imageCount = Images_2.Text.Split(",").Count
        If imageCount > 1 Then
      %>
          <p class="image-count used-list-vehicle__image-count">
            <i class="icon icon-camera2"></i> <%=imageCount%>
            <% If VideoURL.Text <> "~" %>&nbsp;&nbsp;&nbsp;
              <i class="far fa-video"></i> 1
            <% End If %>
          </p>
        <% End If %>

        <% If IsReserved.Text = "True" Then %>
          <p class="corner-sash corner-sash_reserved used-list-vehicle__corner-sash">Reserved</p>
        <% Else If IsExDemoCar.Text = "True" Then %>
          <p class="corner-sash corner-sash_ex-demo used-list-vehicle__corner-sash">Ex Demo</p>
        <% Else If ManagersSpecial.Text = "True" Then %>
          <p class="corner-sash corner-sash_managers-special used-list-vehicle__corner-sash">Managers Special</p>
        <% Else If FranchiseApproved.Text = "True" Then %>
          <p class="corner-sash corner-sash_franchise-approved used-list-vehicle__corner-sash">Franchise Approved</p>
      <% End If %>
    </a>

    <div class="used-list-vehicle__information bsk-card__body">
      <h3 class="used-list-vehicle__title used-list-vehicle-title">
        <a href="<%=COGUsedURL.Text %>" class="gtm-track--repeater_heading">
          <span class="used-list-vehicle-title__manufacturer"><%=Manufacturer.Text %></span> 
          <span class="used-list-vehicle-title__model"><%=Model.Text %></span> 
          <span class="used-list-vehicle-title__version"><%=Version.Text %></span>
        </a>
      </h3>
      <%
        If IsNumeric(DiscountPrice.Text) And IsNumeric(Price.Text) Then
          Saving.Text = FormatNumber(DiscountPrice.Text - Price.Text, 0)
        End If
      %>

      <div class="used-list-vehicle-price used-list-vehicle__price">
        <% If DiscountPrice.Text = "~" or DiscountPrice.Text = Price.Text Then %>
          <p class="used-list-vehicle-price__now">
            <span class="used-list-vehicle-price__description">Price</span>
            <span class="used-list-vehicle-price__value">£<%=Price.Text %></span>
          </p>
        <% else %>
          <p class="used-list-vehicle-price used-list-vehicle__list-price">
            <span class="used-list-vehicle-price__now">
              <span class="used-list-vehicle-price__description">Price</span> £<%=Price.Text %>
            </span>
            <s class="used-list-vehicle-price__was">
              <span class="used-list-vehicle-price__description">Was</span> £<%=DiscountPrice.Text %>
            </s>
            <span class="used-list-vehicle-price__save">
              <span class="used-list-vehicle-price__description">Save</span> £<%=Saving.Text %>
            </span>
          </p>
        <% End If %>
      </div>

      <table class="used-list-vehicle__table used-list-vehicle-table">
        <tbody class="used-list-vehicle-table__body">
          <tr class="used-list-vehicle-table__row">
            <th class="used-list-vehicle-table__heading">Color</th>
            <td class="used-list-vehicle-table__item"><%= Colour.Text %></td>
          </tr>
          <tr class="used-list-vehicle-table__row">
            <th class="used-list-vehicle-table__heading">Mileage</th>
            <td class="used-list-vehicle-table__item"><%= Mileage.Text %> miles</td>
          </tr>
          <tr class="used-list-vehicle-table__row">
            <th class="used-list-vehicle-table__heading">Fuel</th>
            <td class="used-list-vehicle-table__item"><%= FuelType.Text %></td>
          </tr>
          <tr class="used-list-vehicle-table__row">
          </tr>
          <tr class="used-list-vehicle-table__row">
            <th class="used-list-vehicle-table__heading">Transmission</th>
            <td class="used-list-vehicle-table__item"><%= Transmission.Text %></td>
          </tr>
          <tr class="used-list-vehicle-table__row">
            <th class="used-list-vehicle-table__heading">Reg Year</th>
            <td class="used-list-vehicle-table__item"><%= RegYear.Text %> (<%=RegPlate.Text %>)</td>
          </tr>
          <tr class="used-list-vehicle-table__row">
            <th class="used-list-vehicle-table__heading">Location</th>
            <td class="used-list-vehicle-table__item"><COG:COGDealerRepeater_V1 ID="ListDealerLocation" runat="server" Template="/COGTemplates/Dealer/ListDealerLocation.ascx" /></td>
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

      <div class="flex-spacer"></div>

      <a href="<%=COGUsedURL.Text %>" class="used-list-vehicle__link btn btn--primary btn--outline gtm-track--repeater_button" data-vehicle_regyear="<%=RegYear.Text %>" data-vehicle_manufacturer="<%=Manufacturer.Text%>" data-vehicle_model="<%=Model.Text%>" data-vehicle_version="<%=Version.Text %>" data-vehicle_price="<%=Price.Text.Replace(",","") %>" data-vehicle_stockid="<%=Stock_ID.Text%>" data-item_index="<%# DataBinder.Eval(Container, "ItemIndex") + 1 %>" data-link_identifier="list button" data-item_description="Car Thumbnail">
        View car details
      </a>
    </div>
  </article>
</div>
