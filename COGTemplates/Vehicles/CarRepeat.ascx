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

<!-- START: vehicle wrap -->
<article class="col-12 col-md-6 col-xl-4">

  <div class="used-list-vehicle"> 
    <!--#include file="/inc/tracking/schema/used-car-repeat.aspx" -->

    <div class="used-list-vehicle__inner">
    
      <!-- START: vehicle image -->
      <div class="used-list-vehicle__image-container">
        <a href="<%=COGUsedURL.Text %>" class="gtm-track--repeater_image" title="<%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> (<%=RegNumber.Text %>) | £<%=Price.Text %>" data-vehicle_regyear="<%=RegYear.Text %>" data-vehicle_manufacturer="<%=Manufacturer.Text%>" data-vehicle_model="<%=Model.Text%>" data-vehicle_version="<%=Version.Text %>" data-vehicle_price="<%=Price.Text.Replace(",","") %>" data-vehicle_stockid="<%=Stock_ID.Text%>" data-item_index="<%# DataBinder.Eval(Container, "ItemIndex") + 1 %>" data-link_identifier="list image" data-item_description="Car Thumbnail">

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
          <p class="image-count used-list-vehicle__image-count"><i class="icon icon-camera2"></i> <%=imageCount%><% If VideoURL.Text <> "~" %>&nbsp;&nbsp;&nbsp;<i class="far fa-video"></i> 1<% End If %></p>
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
      </div> 
      <!-- END: vehicle image -->   

      <!-- START: vehicle summary -->   
      <div class="used-list-vehicle__summary">

        <h2 class="used-list-vehicle__heading">
          <a href="<%=COGUsedURL.Text %>" class="gtm-track--repeater_heading" data-vehicle_regyear="<%=RegYear.Text %>" data-vehicle_manufacturer="<%=Manufacturer.Text%>" data-vehicle_model="<%=Model.Text%>" data-vehicle_version="<%=Version.Text %>" data-vehicle_price="<%=Price.Text.Replace(",","") %>" data-vehicle_stockid="<%=Stock_ID.Text%>" data-item_index="<%# DataBinder.Eval(Container, "ItemIndex") + 1 %>" data-link_identifier="list heading" data-item_description="Car Thumbnail">
            <span class="used-list-vehicle__manufacturer">
              <%=Manufacturer.Text %>
            </span> 
            <span class="used-list-vehicle__model"><%=Model.Text %></span> 
            <span class="used-list-vehicle__version"><%=Version.Text %></span>
          </a>
        </h2>
    
        <%
        If IsNumeric(DiscountPrice.Text) And IsNumeric(Price.Text) Then
          Saving.Text = FormatNumber(DiscountPrice.Text - Price.Text, 0)
        End If
        %>
    
        <% If DiscountPrice.Text = "~" or DiscountPrice.Text = Price.Text Then %>
          <p class="list-price used-list-vehicle__list-price">
          <span class="list-price__now"><span class="list-price__description">Price</span> <span class="list-price__value">£<%=Price.Text %></span></span>
        </p>
        <% else %>
          <p class="list-price used-list-vehicle__list-price">
            <span class="list-price__now"><span class="list-price__description">Price</span> £<%=Price.Text %> </span>
            <s class="list-price__was"><span class="list-price__description">Was</span> £<%=DiscountPrice.Text %></s>
            <span class="list-price__save"><span class="list-price__description">Save</span> £<%=Saving.Text %></span>
          </p>
        <% End If %>
    
        <ul class="used-list-vehicle__key-spec-list key-spec-list">
          <li class="key-spec-item key-spec-item__colour">
            <span class="key-spec-item__header">Colour</span> 
            <span class="key-spec-item__data"><%=Colour.Text %></span>
          </li>
          <li class="key-spec-item key-spec-item__mileage">
            <span class="key-spec-item__header">Mileage</span> 
            <span class="key-spec-item__data"><%=Mileage.Text %> miles</span>
          </li>
          <li class="key-spec-item key-spec-item__fuel">
            <span class="key-spec-item__header">Fuel</span> 
            <span class="key-spec-item__data"><%=FuelType.Text %></span>
          </li>
          <li class="key-spec-item key-spec-item__transmission">
            <span class="key-spec-item__header">Transmission</span> 
            <span class="key-spec-item__data"><%=Transmission.Text %></span>
          </li>
          <li class="key-spec-item key-spec-item__reg">
            <span class="key-spec-item__header">Reg Year</span> 
            <span class="key-spec-item__data"><%=RegYear.Text %> (<%=RegPlate.Text %>)</span>
          </li>
          <li class="key-spec-item key-spec-item__location">
            <span class="key-spec-item__header">Location</span> 
            <span class="key-spec-item__data"><COG:COGDealerRepeater_V1 ID="ListDealerLocation" runat="server" Template="/COGTemplates/Dealer/ListDealerLocation.ascx" /></span>
          </li>
        </ul>
        
        <%
        If Options.Text <> "~" Then
          If Options.Text.Length > 150 Then
            Options.Text = Left(Options.Text, 155) + "..."
          End If
        %>
          <p class="used-list-vehicle__options"><%=Options.Text %></p>
        <% End If %>

        <a href="<%=COGUsedURL.Text %>" class="btn btn--primary btn--outline gtm-track--repeater_button" data-vehicle_regyear="<%=RegYear.Text %>" data-vehicle_manufacturer="<%=Manufacturer.Text%>" data-vehicle_model="<%=Model.Text%>" data-vehicle_version="<%=Version.Text %>" data-vehicle_price="<%=Price.Text.Replace(",","") %>" data-vehicle_stockid="<%=Stock_ID.Text%>" data-item_index="<%# DataBinder.Eval(Container, "ItemIndex") + 1 %>" data-link_identifier="list button" data-item_description="Car Thumbnail">
          View car details
        </a>
          
      </div>
      <!-- END: vehicle summary -->   
    
    </div>
  </div>
</article>
<!-- END: vehicle wrap -->