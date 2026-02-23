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

<!--#include file="/inc/tracking/schema/used-car-repeat.aspx" -->

<!-- START: vehicle wrap -->
<article class="col used-list-vehicle-wrap">
  <div class="used-list-vehicle clearfix">    
  
    <!-- START: vehicle image -->
    <div class="used-list-vehicle__image">
      <a href="<%=COGUsedURL.Text %>" class="gtm-track--repeater_image" title="<%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> (<%=RegNumber.Text %>) | £<%=Price.Text %>">
        <figure class="lazyload_fade">      
            <img src="<%=ImageThumb %>" data-src="<%=Images.ImageURL%>" width="300" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> <%=Colour.Text %> at #sitename#" class="similar-img lazyload gtm-track--repeater_image" />
            <noscript>
                <img src="<%=Images.ImageURL%>" alt="Used <%=RegYear.Text %> <%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %> at #sitename#">
            </noscript>
        </figure>
              
        <% 
        Dim imageCount = Images_2.Text.Split(",").Count
        If imageCount > 1 Then
        %>
        <p class="image-count"><i class="far fa-camera"></i> <%=imageCount%><% If VideoURL.Text <> "~" %>&nbsp;&nbsp;&nbsp;<i class="far fa-video"></i> 1<% End If %></p>
        <% End If %>

        <% If IsReserved.Text = "True" Then %>
            <p class="corner-sash corner-sash_reserved">Reserved</p>
        <% Else If IsExDemoCar.Text = "True" Then %>
            <p class="corner-sash corner-sash_ex-demo">Ex Demo</p>
        <% Else If ManagersSpecial.Text = "True" Then %>
            <p class="corner-sash corner-sash_managers-special">Managers Special</p>
        <% Else If FranchiseApproved.Text = "True" Then %>
            <p class="corner-sash corner-sash_franchise-approved">Franchise Approved</p>
        <% End If %>
              
      </a>
    </div> 
    <!-- END: vehicle image -->   
      
    <!-- START: vehicle summary -->   
    <div class="used-list-summary">
    
      <h2 class="used-list-summary__heading"><a href="<%=COGUsedURL.Text %>" class="gtm-track--repeater_heading"><%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %></a></h2>
  
      <%
      If IsNumeric(DiscountPrice.Text) And IsNumeric(Price.Text) Then
        Saving.Text = FormatNumber(DiscountPrice.Text - Price.Text, 0)
      End If
      %>
  
      <% If DiscountPrice.Text = "~" or DiscountPrice.Text = Price.Text Then %>
        <p class="price used-list-vehicle__price price">Only £<%=Price.Text %></p>
      <% else %>
        <p class="price used-list-vehicle__price">
          <s class="price price_was">Was &pound;<%=DiscountPrice.Text %></s>
          <span class="price price_now">Now &pound;<%=Price.Text %> </span>
          <span class="price price_save">Save &pound;<%=Saving.Text %></span>
        </p>
      <% End If %>        
  
      <ul>
        <li><strong>Colour:</strong> <%=Colour.Text %></li>
        <li><strong>Mileage:</strong> <%=Mileage.Text %> miles</li>
        <li><strong>Fuel:</strong> <%=FuelType.Text %></li>
      </ul>
      <ul>
        <li><strong>Transmission:</strong> <%=Transmission.Text %></li>
        <li><strong>Reg Year:</strong> <%=RegYear.Text %> (<%=RegPlate.Text %>)</li>
        <li><strong>Location:</strong> <COG:COGDealerRepeater_V1 ID="ListDealerLocation" runat="server" Template="/COGTemplates/Dealer/ListDealerLocation.ascx" /></li>
      </ul>
      
      <%
      If Options.Text <> "~" Then
        If Options.Text.Length > 150 Then
          Options.Text = Left(Options.Text, 155) + "..."
        End If
      %>
        <p class="used-list-spec"><%=Options.Text %></p>
      <% End If %>        
        
    </div>
    <!-- END: vehicle summary -->   
  
  </div>
</article>
<!-- END: vehicle wrap -->