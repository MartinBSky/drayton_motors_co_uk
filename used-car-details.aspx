<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title>Used (RegYear)(Manufacturer)(Model)(Version)&pound;(Price)(Mileage)miles (Colour)| #sitename#</title>
  <meta name="description" content="Buy a used (RegYear)(Colour)(Manufacturer)(Model)(Version)with (Mileage)miles on the clock for &pound;(Price)from #sitename#.">
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server"> 
    <COG:SEOCanonical runat="server" />
    <!--#include file="/inc/head/head.aspx" -->
    
    <!-- Open Graph meta tags -->
    <%= "<meta property=""og:url"" content=""" + COGUsedURL.Text + """ />" %>
    <meta property="og:site_name" content="#sitename#" />
    <meta property="og:type" content="article" />
    <meta property="og:locale" content="en_GB" />
    <%= "<meta property=""og:title"" content=""" + "Used " + RegYear.Text + " " + Manufacturer.Text + " " + Model.Text + " " + Version.Text + " £" + Price.Text + " " + Mileage.Text + " miles - " + Colour.Text + " | " + DealershipName.Text + " | " + "#sitename#" + """ />" %>
    <%= "<meta property=""og:description"" content=""" + "Buy a used " + RegYear.Text + " " + Colour.Text + " " + Manufacturer.Text + " " + Model.Text + " " + Version.Text + " with " + Mileage.Text + " miles on the clock for" + " £" + Price.Text + " from " + "#sitename#" + " at " + DealershipName.Text + "." + """ />" %>
    <meta property="og:image" content="<%=Images.ImageUrl%>" />
    <meta property="og:image:type" content="image/jpeg" />
    <%= "<meta property=""og:image:alt"" content=""" + Colour.Text + " " + RegYear.Text + " " + Manufacturer.Text + " " + Model.Text + " " + Version.Text + """ />" %>
    <!-- /Open Graph meta tags -->
    
  </asp:PlaceHolder>
</head>
<body class="page page_used-car-details">
  <form id="form1" runat="server">
  <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
  <COG:COGShowData_V1 ID="COGShowData_V1" runat="server" PageType="UsedCarPage" DynamicPageTitle="False" UseViewCount="True" ShowWebzation="False" ShowCodeWeaver="False" CarNotFoundPage="/carnotfound.aspx" CarNotFoundPageAppendUsedCarQueryString="True" />
  <asp:Literal runat="server" ID="Stock_ID" visible="false" />
  <asp:Literal runat="server" ID="Auto_ID" visible="false" />
  <asp:Literal runat="server" ID="RegNumber" visible="false" />
  <asp:Literal runat="server" ID="RegYear" visible="false" />
  <asp:Literal runat="server" ID="RegPlate" visible="false" />
  <asp:Literal runat="server" ID="Manufacturer" visible="false" />
  <asp:Literal runat="server" ID="Model" visible="false" />
  <asp:Literal runat="server" ID="Version" visible="false" />
  <asp:Literal runat="server" ID="Doors" visible="false" />
  <asp:Literal runat="server" ID="BodyType" visible="false" />
  <asp:Literal runat="server" ID="DiscountPrice" visible="false" />
  <asp:Literal runat="server" ID="Price" visible="false" />
  <asp:Literal runat="server" ID="DealerID" visible="false" />
  <asp:Literal runat="server" ID="DealershipName" visible="false" />
  <asp:Literal runat="server" ID="Colour" visible="false" />
  <asp:Literal runat="server" ID="Mileage" visible="false" />
  <asp:Literal runat="server" ID="FuelType" visible="false" />
  <asp:Literal runat="server" ID="Transmission" visible="false" />
  <asp:Literal runat="server" ID="Options" visible="false" />
  <asp:Literal runat="server" ID="Notes" visible="false" />
  <asp:Literal runat="server" ID="CO2" visible="false" />
  <asp:Literal runat="server" ID="MPG" visible="false" />
  <asp:Literal runat="server" ID="TaxCost" visible="false" />
  <asp:Literal runat="server" ID="Vat" visible="false" />
  
  <asp:Literal runat="server" ID="POA" Visible="false" />
  <asp:Literal runat="server" ID="DateAdded" Visible="false" />
  <asp:Literal runat="server" ID="LastModifiedDate" Visible="false" />
  <asp:Literal runat="server" ID="DaysInStock" Visible="false" />
  
  <asp:Literal runat="server" ID="Acceleration0To60" visible="false"/>
  <asp:Literal runat="server" ID="BHP" visible="false"/>
  <asp:Literal runat="server" ID="Torque" visible="false"/>
  <asp:Literal runat="server" ID="MaxSpeedMPH" visible="false"/>
  <asp:Literal runat="server" ID="Aspiration" visible="false"/>
  <asp:Literal runat="server" ID="DriveAxle" visible="false"/>
  <asp:Literal runat="server" ID="EngineSize" visible="false"/>
  <asp:Literal runat="server" ID="UrbanMPG" visible="false"/>
  <asp:Literal runat="server" ID="ExtraUrbanMPG" visible="false"/>
  <asp:Literal runat="server" ID="HeightMM" visible="false"/>
  <asp:Literal runat="server" ID="LengthMM" visible="false"/>
  <asp:Literal runat="server" ID="WidthMM" visible="false"/>
  <asp:Literal runat="server" ID="KerbWeight" visible="false"/>
  <asp:Literal runat="server" ID="GrossWeight" visible="false"/>
  <asp:Literal runat="server" ID="MarketSegment" visible="false"/>
  <asp:Literal runat="server" ID="Bore" visible="false"/>
  <asp:Literal runat="server" ID="Stroke" visible="false"/>
  <asp:Literal runat="server" ID="Cylinders" visible="false"/>
  <asp:Literal runat="server" ID="FuelDelivery" visible="false"/>
  <asp:Literal runat="server" ID="DriveType" visible="false"/>
  <asp:Literal runat="server" ID="EngineLocation" visible="false"/>
  <asp:Literal runat="server" ID="ForwardGears" visible="false"/>
  <asp:Literal runat="server" ID="Seats" visible="false"/>
  <asp:Literal runat="server" ID="ValvesPerCylinder" visible="false"/>
  <asp:Literal runat="server" ID="TaxBand" visible="false"/>
  <asp:Literal runat="server" ID="IsSold" visible="false"/>
  <asp:Literal runat="server" ID="IsReserved" visible="false"/>
  <asp:Literal runat="server" ID="IsExDemoCar" visible="false"/>
  <asp:Literal runat="server" ID="VideoURL" visible="false"/>
  <asp:Literal runat="server" ID="ManagersSpecial"  Visible="false"/>
  <asp:Literal runat="server" ID="FranchiseApproved" Visible="false"/>
  <asp:Literal runat="server" ID="COGUsedURL" Visible="false"/>

  <asp:Image ID="Images" runat="server" Width="300" visible="false" />
  <asp:Literal runat="server" ID="Images_51" Visible="false" />

  <%
  'Vehicle View Count'
  VehicleViewCount.RegNumber = RegNumber.Text
  VehicleViewCount.LoadData()
  %>

  <%
  'Vehicle Image Count'
  Dim imageCount As Integer = Images_51.Text.Split(",").Count
  'Image Count array to be used in gallery loop'
  Dim imagePath As String() = Images_51.Text.Split({","}, StringSplitOptions.RemoveEmptyEntries)
  %>

  <% 
  'Page template passed to dataLayer'
  Dim pageTemplate as String = "Group" 
  %>
  <!--#include file="/inc/tracking/datalayer/datalayer-used-details.aspx" -->

  <!--#include file="/inc/components/header.aspx" -->

  <!--#include file="/inc/tracking/schema/used-car-details.aspx" -->
  
  <main class="main page__main" id="main">
    
    <div class="container">
      <div class="row">
        <div class="col">
          <h1 id="used-details-title"><%=RegYear.Text%> <%=Manufacturer.Text%> <%=Model.Text%> <%=Version.Text%> (<%=Mileage.Text%> miles)</h1>            
        
          <p class="price">
            <% If DiscountPrice.Text = "~" Then %>
              Only &pound;<%=Price.Text %><% If Vat.Text <> "~" Then %><small><%=Vat.Text %></small><% End If %> 
            <% Else %>
              <% If CInt(DiscountPrice.Text) <= CInt(Price.Text) Then %>
                Only &pound;<%=Price.Text %><% If Vat.Text <> "~" Then %><small><%=Vat.Text %></small><% End If %>
              <% Else %>
                <s class="was">Was &pound;<%=DiscountPrice.Text%></s>
                <span class="price">Now &pound;<%=Price.Text%><% If Vat.Text <> "~" Then %><small><%=Vat.Text %></small><% End If %></span>
                <span class="save">Save &pound;<%=(Format(DiscountPrice.Text - Price.Text, "###,##"))%></span>
              <% End If %> 
            <% End If %>
          </p>
          
          <%
          DealerPhone.DealerID = DealerID.Text
          DealerPhone.LoadData()
          %>
          <p class="tel">Call Us: <strong><COG:COGDealerRepeater_V1 ID="DealerPhone" runat="server" Template="/COGTemplates/Dealer/DealerTelephone.ascx" /></strong></p>
          <COG:COGVehicleViewCount ID="VehicleViewCount" runat="server" EndingStringSingular=" person viewing this vehicle" EndingStringPlural=" people viewing this vehicle" GetVehicleCount="True" RefreshResults="true" IncrementVehicleCount="True" />
        </div><!-- Col End -->
      </div><!-- Row End -->
    </div><!-- Container End -->
    
    <div class="container">
      <div class="row">

        <div class="col col-md-6">
        
          <% If imageCount > 1 Then %>
          <p class="image-count"><%=imageCount%> images</p>
          <% End If %>

          <!-- START: gallery container -->
          <div class="gallery-container" id="used-details-images">    
            <% If IsSold.Text = "True" Then %>
              <p class="corner-sash corner-sash_sold">Sold</p>
            <% Else If IsReserved.Text = "True" Then %>
              <p class="corner-sash corner-sash_reserved">Reserved</p>
            <% Else If IsExDemoCar.Text = "True" Then %>
              <p class="corner-sash corner-sash_ex-demo">Ex Demo</p>
            <% Else If ManagersSpecial.Text = "True" Then %>
              <p class="corner-sash corner-sash_managers-special">Managers Special</p>
            <% Else If FranchiseApproved.Text = "True" Then %>
              <p class="corner-sash corner-sash_franchise-approved">Franchise Approved</p>
            <% End If %>
          
            <!-- START: image gallery -->
            <div class="gallery">

              <% If VideoURL.Text <> "~" %>
                <div class="video-container embed-responsive embed-responsive-4by3">
                  <iframe src="<%= VideoURL.Text %>" width="560" height="315" frameborder="0" webkitallowfullscreen mozallowfullscreen allowfullscreen scrolling="no"></iframe>
                </div>
              <% End If %>
              
              <%
              'Cycle through all available images and get the file name'
              Dim imageUri
              If (Images.ImageUrl.ToLower.Contains("/cognoimage/")) Then
                imageUri = New Uri(Request.Url.GetLeftPart(UriPartial.Authority) + Request.ApplicationPath + Images.ImageUrl)
              Else
                imageUri = New Uri(Images.ImageUrl)
              End If

              Dim imageUrl = New Uri(imageUri, ".").OriginalString
              Dim makeModel = Manufacturer.Text + " " + Model.Text

              For Each image As String In imagePath
                Dim fullUrl = imageUrl + image.Replace("~", "")
                If (image = "~") Then
                  fullUrl = imageUri.ToString()
                End If
              %>
                <figure class="lazyload_fade">
                  <a href="<%=fullUrl%>?width=1200&amp;quality=80" 
                    data-fancybox="images"
                    data-srcset="<%=fullUrl%>?width=1600&amp;quality=80 1600w, <%=fullUrl%>?width=1200&amp;quality=80 1200w, <%=fullUrl%>?width=640&amp;quality=80 640w"
                    title="<%=makeModel%> Photo <%=image%>" 
                    data-caption="<%=makeModel%> <%=Version.Text%> (<%=Mileage.Text %>) at #sitename#">

                    <img src="<%=fullUrl%>?width=540&amp;quality=1" 
                      data-src="<%=fullUrl%>?width=540&amp;quality=80" 
                      alt="<%=makeModel%> Photo <%=image%>" 
                      class="lazyload" 
                      width="540" />

                    <noscript>
                      <img src="<%=fullUrl%>?width=540&amp;scale=both&amp;quality=80" 
                        alt="<%=makeModel%> Photo <%=image%>" 
                        width="540" />
                    </noscript>
                  </a>
                </figure>
              <% Next %>
            </div>	
            <!-- END: image gallery -->
          </div>
          <!-- END: gallery container -->
          
          <!-- START: gallery thumbs -->
          <div class="gallery-thumbs" id="used-details-thumbs">
            <% If VideoURL.Text <> "~" %>
              <img src="/img/used-cars/video-thumbnail.png" alt="Video Thumbnail" />
            <% End If %>
            <% For x As Integer = 0 To UBound(imagePath) %>
              <% If imagePath(x) <> "~" Then %>
                <figure class="lazyload_fade">                         
                  <img src="<%=imageUrl%><%=imagePath(x).Replace("~", "") %>?width=150&amp;quality=1" data-src="<%=imageUrl%><%=imagePath(x).Replace("~", "")%>?width=150&amp;quality=80" alt="<%=Manufacturer.Text%> <%=Model.Text%> Photo <%=x%>" class="lazyload">
                </figure>
              <% End If %>
            <% Next %>
          </div>
          <!-- END: gallery thumbs -->
          
        </div><!-- Col End -->

        <div class="col col-md-6">
          <h2>Key vehicle features</h2>
          <table>
            <tr>
              <th scope="row">Mileage</th>
              <td><%=Mileage.Text%> miles</td>
            </tr>
            <tr>
              <th scope="row">Reg Year</th>
              <td><%=RegYear.Text %> (<%=RegPlate.Text %>)</td>
            </tr>
            <tr>
              <th scope="row">Fuel Type</th>
              <td><%=FuelType.Text%></td>
            </tr>
            <tr>
              <th scope="row">Transmission</th>
              <td><%=Transmission.Text%></td>
            </tr>
            <tr>
              <th scope="row">Colour</th>
              <td><%=Colour.Text%></td>
            </tr>
            <tr>
              <th scope="row">Body type</th>
              <td><%=BodyType.Text%></td>
            </tr>
            <tr>
              <th scope="row">Registration</th>
              <td><%=RegNumber.Text%></td>
            </tr>
          </table>
          
          <p class="co2">CO2 Emissions<br>
          <%=CO2.Text%> g/km</p>
          
          <p class="mpg">MPG (Combined)<br>
          <%=MPG.Text%> mpg</p>
          
          <p class="tax">Tax Costs / VED<br>
          &pound;<%=TaxCost.Text%> per year</p>
          
          <div class="widget" id="paypal-reserve">
            <h3>Reserve Vehicle</h3>
            <p>Click to reserve this vehicle online for just £???</p>
            <p><a href="/reserve/?Stock_ID=<%=Stock_ID.Text%>" class="btn btn--primary gtm-track--btn_reserve">Reserve This Car</a></p>
          </div>
        </div><!-- Col End -->
        <div class="col">
          <ul id="ctas">
            <li><COG:COGGarageButton_V1 ID="AddToGarage" runat="server" AddToGarageButtonText="Add to My Shortlist" RemoveFromGarageButtonText="Remove from Shortlist" 
              RemoveFromGarageCSSClass="btn btn-primary remove-from-garage gtm-track--garage_remove" AddToGarageCSSClass="btn btn-primary add-to-garage gtm-track--garage_add" /></li>
            <li><a href="/COG/COGPDF/COGCreatePDF.aspx?INCLUDE=_PRINT&ID=<%=Stock_ID.Text %>" target="_blank" class="btn btn-primary gtm-track--btn_print">Print Details</a></li>
            <li><a href="/contact-us/?Make=<%=Manufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=Model.Text.Replace(" ","%20")%>%20<%=Version.Text.Replace(" ","%20")%>%20<%=BodyType.Text.Replace(" ","%20")%>&amp;Reg=<%=RegNumber.Text.Replace(" ","%20")%>&amp;Dealership=<%=DealerID.Text.Replace(" ","%20")%>&amp;Enquiry_Type=Used%20Car%20Enquiry&amp;Auto_ID=<%=Auto_ID.Text%>" class="btn btn-primary gtm-track--btn_email">Email Enquiry</a></li>
            <li><a href="/contact-us/?Make=<%=Manufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=Model.Text.Replace(" ","%20")%>%20<%=Version.Text.Replace(" ","%20")%>%20<%=BodyType.Text.Replace(" ","%20")%>&amp;Reg=<%=RegNumber.Text.Replace(" ","%20")%>&amp;Dealership=<%=DealerID.Text.Replace(" ","%20")%>&amp;Enquiry_Type=Test%20Drive%20Request&amp;Auto_ID=<%=Auto_ID.Text%>" class="btn btn-primary gtm-track--btn_testdrive">Book a test drive</a></li>
            <li><a href="/valuation/?Make=<%=Manufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=Model.Text.Replace(" ","%20")%>%20<%=Version.Text.Replace(" ","%20")%>%20<%=BodyType.Text.Replace(" ","%20")%>&amp;Reg=<%=RegNumber.Text.Replace(" ","%20")%>" class="btn btn-primary gtm-track--btn_valuation">Value My Car</a></li>
            <li><a href="/contact-us/?Make=<%=Manufacturer.Text.Replace(" ","%20")%>&amp;Model=<%=Model.Text.Replace(" ","%20")%>%20<%=Version.Text.Replace(" ","%20")%>%20<%=BodyType.Text.Replace(" ","%20")%>&amp;Reg=<%=RegNumber.Text.Replace(" ","%20")%>&amp;Dealership=<%=DealerID.Text.Replace(" ","%20")%>&amp;Enquiry_Type=Finance%20Enquiry&amp;Auto_ID=<%=Auto_ID.Text%>" class="btn btn-primary gtm-track--btn_finance">Finance Enquiry</a></li>
            <li><a data-fancybox data-touch="false" data-src="#CogCastMain" href="javascript:;" class="btn btn-primary gtm-track--btn_cogcast">Text/Email These Details</a></li>
          </ul>
        </div><!-- Col End -->
      </div><!-- Row End -->
      <div class="row">
        <div class="col">
          <h2>Technical information</h2>
          <table>
            <tr>
            <th scope="row">0-60 time</th>
            <td><%=Acceleration0To60.Text%></td>
            </tr>
            <tr>
            <th scope="row">BHP</th>
            <td><%=BHP.Text%></td>
            </tr>
            <tr>
            <th scope="row">Torque</th>
            <td><%=Torque.Text%></td>
            </tr>
            <tr>
            <th scope="row">Max Speed (mph)</th>
            <td><%=MaxSpeedMPH.Text%></td>
            </tr>
            <tr>
            <th scope="row">Aspiration</th>
            <td><%=Aspiration.Text%></td>
            </tr>
            <tr>
            <th scope="row">Drive Axle</th>
            <td><%=DriveAxle.Text%></td>
            </tr>
            <tr>
            <th scope="row">Engine Size</th>
            <td><%=EngineSize.Text%></td>
            </tr>
            <tr>
            <th scope="row">MPG (urban)</th>
            <td><%=UrbanMPG.Text%></td>
            </tr>
            <tr>
            <th scope="row">MPG (extra urban)</th>
            <td><%=ExtraUrbanMPG.Text%></td>
            </tr>
            <tr>
            <th scope="row">Height (mm)</th>
            <td><%=HeightMM.Text%></td>
            </tr>
            <tr>
            <th scope="row">Length (mm)</th>
            <td><%=LengthMM.Text%></td>
            </tr>
            <tr>
            <th scope="row">Width (mm)</th>
            <td><%=WidthMM.Text%></td>
            </tr>
            <tr>
            <th scope="row">Kerb Weight</th>
            <td><%=KerbWeight.Text%></td>
            </tr>
            <tr>
            <th scope="row">Gross Weight</th>
            <td><%=GrossWeight.Text%></td>
            </tr>
            <tr>
            <th scope="row">Market Segment</th>
            <td><%=MarketSegment.Text%></td>
            </tr>
            <tr>
            <th scope="row">Bore</th>
            <td><%=Bore.Text%></td>
            </tr>
            <tr>
            <th scope="row">Stroke</th>
            <td><%=Stroke.Text%></td>
            </tr>
            <tr>
            <th scope="row">Cylinders</th>
            <td><%=Cylinders.Text%></td>
            </tr>
            <tr>
            <th scope="row">Fuel Delivery</th>
            <td><%=FuelDelivery.Text%></td>
            </tr>
            <tr>
            <th scope="row">Drive Type</th>
            <td><%=DriveType.Text%></td>
            </tr>
            <tr>
            <th scope="row">Engine Location</th>
            <td><%=EngineLocation.Text%></td>
            </tr>
            <tr>
            <th scope="row">Forward Gears</th>
            <td><%=ForwardGears.Text%></td>
            </tr>
            <tr>
            <th scope="row">Seats</th>
            <td><%=Seats.Text%></td>
            </tr>
            <tr>
            <th scope="row">Valves Per Cylinder</th>
            <td><%=ValvesPerCylinder.Text%></td>
            </tr>
            <tr>
            <th scope="row">Tax Band</th>
            <td><%=TaxBand.Text%></td>
            </tr>                 
          </table>
  
          
          <h2>Full vehicle specification</h2>
          <%
          'Splits options list into two (for columns)'
          Dim BreakDownList As String() = Options.Text.Split({", "}, StringSplitOptions.RemoveEmptyEntries)
          %>                    
          <ul class="full-spec">
            <% For x As Integer = 0 To UBound(BreakDownList)%>
              <% If x = ( Math.Round( (UBound(BreakDownList) / 2)+1 ) ) %>
                </ul><ul class="full-spec end"><li><%=BreakDownList(x)%></li>
              <% Else %>
                <li><%=BreakDownList(x)%></li>
              <% End If %>
            <% Next %>
          </ul>  
                  
      
          <% If Notes.Text <> "~" Then%>
            <p><%=Notes.Text%></p>
          <% End If%>
          
                  
          <h2>Our Location</h2>
          <%
          DealerInfo.DealerID = DealerID.Text
          DealerInfo.LoadData()
          %>
          <COG:COGDealerRepeater_V1 ID="DealerInfo" runat="server" Template="/COGTemplates/Dealer/DealerLocation.ascx" />
        </div><!-- Col End -->
      </div><!-- Row End -->
    </div><!-- Container End -->
    
    <% 
    Featured_Offers.Category = Model.Text
    Featured_Offers.LoadOfferData() 
    %>
    <% If Featured_Offers.GetCount <> 0 Then %>
    <div class="container">
      <div class="row">
        <COG:COGDynamicRepeater_V1 ID="Featured_Offers" runat="server" ItemsPerPage="4" Template="/COGTemplates/Offers/OffersRepeater.ascx" DataType="OfferData" LoadOnPageLoad="false" />
      </div>
    </div>
    <% End If %>
      
    <% 
    If Repeater_Carousel.GetCount = 0 Then
      YouMightLike.Visible = False
    End If
    %>
    <asp:Panel runat="server" ID="YouMightLike">
    <div class="container">				
      <div class="row">
        <div class="col">
          <div class="carousel carousel_vehicles">
            <COG:COGDynamicRepeater_V1 id="Repeater_Carousel" ShowSimilar="True" runat="server" RandomizeResults="true" carsperpage="12" template="/COGTemplates/Vehicles/FeaturedCars.ascx" />
          </div>
        </div>
      </div><!-- Row End -->
    </div><!-- Container End -->
    </asp:Panel>   
    
  </main>
  
  <!--#include file="/inc/components/footer.aspx" -->
  
  <COG:CogCastV2 ID="CogCastV21" JQueryLoaded="true" FancyBoxLoaded="true" ShowOptinBox="true" runat="server" ButtonText="CogCast" HideButton="true" BackgroundColour="#f3f3f3" TextColour="#463b4d" ButtonTextColour="#ffffff" ButtonColour="#000000" SendToBlueskyLMS="True" />

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
  <script src="/js/used-car-details.js"></script>
</body>
</html>
