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
<asp:Literal ID="Images_2" runat="server" visible="false" />
<asp:Literal ID="COGUsedURL" runat="server" visible="false" />
<asp:Literal ID="Options" runat="server" visible="false" />

<asp:Literal ID="MPG" runat="server" visible="false" />
<asp:Literal ID="TaxCost" runat="server" visible="false" />
<asp:Literal ID="CO2" runat="server" visible="false" />

<asp:Literal runat="server" ID="IsReserved" Visible="false"/>
<asp:Literal runat="server" ID="IsExDemo" Visible="false"/>

<%
  ListDealerLocation.DealerID = DealerID.Text
  ListDealerLocation.LoadData()
%>

<!--#include file="/inc/modules/template-logic/dynamic-path.aspx" -->

<article class="used-list-vehicle clearfix">    

    <a href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>" class="gtm-track--repeater_image">
        <div class="used-list-vehicle-image">
            <asp:Image ID="Images" runat="server" Width="190" Border="0"  AlternateText="#sitename# Used Car" />
            
            <% 
            Dim imageCount = Images_2.Text.Split(",").Count
            If imageCount > 1 Then
            %>
                <p class="image-count"><%=imageCount%></p>
            <% End If %>
            
            <% If IsReserved.Text = "True" Then %>
                <p class="reserved">Reserved</p>
            <% Else If IsExDemo.Text = "True" Then %>
                <p class="ex-demo">Ex-Demo</p>
            <% End If%>
        </div>
    </a>         
    
    <div class="used-list-summary">
    
    	<h2><a href="<% dynamicPath( Session("brand"), COGUsedURL.Text )%>" class="gtm-track--repeater_heading"><%=Manufacturer.Text %> <%=Model.Text %> <%=Version.Text %></a></h2>
    
		<%
        If IsNumeric(DiscountPrice.Text) And IsNumeric(Price.Text) Then
            Saving.Text = FormatNumber(DiscountPrice.Text - Price.Text, 0)
        End If
        %>

        <p class="price">
            <span class="now">£<%=Price.Text %> </span>
            <% If DiscountPrice.Text <> "~" AndAlso DiscountPrice.Text <> "" Then %>
                <% If CInt(DiscountPrice.Text) > CInt(Price.Text) Then %>
                    <s class="was">Was £<%=DiscountPrice.Text %></s>
                    <span class="save">Save £<%=Saving.Text %></span>
                <% End If %>
            <% End If %>
        </p>
    
        <ul>
          <li><strong>Colour:</strong> <%=Colour.Text %></li>
          <li><strong>Mileage:</strong> <%=Mileage.Text %> miles</li>
          <li><strong>Fuel:</strong> <%=FuelType.Text %></li>
        </ul>
        <ul>
          <li><strong>Transmission:</strong> <%=Transmission.Text %></li>
          <li><strong>Reg Year:</strong> <%=RegYear.Text %> (<%=RegPlate.Text %>)</li>
          <li><strong>Location:</strong> <COG:COGDealerRepeater_V1 ID="ListDealerLocation" runat="server" Template="/COGTemplates/ListDealerLocation.ascx" /></li>
        </ul>
        
        <%
		If Options.Text <> "~" Then
			If Options.Text.Length > 150 Then
				Options.Text = Left(Options.Text, 155) + "..."
			End If
		%>
			<p class="used-list-spec"><%=Options.Text %></p>
		<% End If %>     
   
 <style>.switch-wrapper {
  display: inline-block;
  position: relative;
  top: 3px;
}
 </style>
   
    <script>    
        $("input[type=checkbox]").switchButton({
  width: 100,
  height: 40,
  button_width: 50
});
         </script>  
<div class="switch-wrapper">
  <input type="checkbox" value="1" checked>
</div>     
    </div>

</article>