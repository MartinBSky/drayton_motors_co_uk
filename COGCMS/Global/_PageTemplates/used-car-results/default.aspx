<section class="section">
  <div class="container">
    <div class="row">
      <div class="col-12">
        <h1><%=_cogCmsPage.Title%></h1>
        <% If Not String.IsNullOrEmpty(_cogCmsPage.PageForList.Synopsis) Then %>
          <p><%=_cogCmsPage.PageForList.Synopsis %></p>
        <% End If %>
      </div>
    </div>
  </div>
</section>

<% 
' Render COGDynamicRepeater_V1 filtered using HardCodedQueryWithQueryString
' generated using the data points from Cog CMS
If _cogCmsPage.HasDataPointFields Then 

  ' Create used car data dictionary of CogCMS page DataPointFields and values
  Dim CogCmsPageDataPointFields_UsedCarData As New Dictionary(Of String, String)
  CogCmsPageDataPointFields_UsedCarData.Add("COGManufacturer", _cogCmsPage.DataPointFields.Manufacturer)
  CogCmsPageDataPointFields_UsedCarData.Add("COGModel", _cogCmsPage.DataPointFields.Model)
  CogCmsPageDataPointFields_UsedCarData.Add("COGBodyType", _cogCmsPage.DataPointFields.BodyType)
  CogCmsPageDataPointFields_UsedCarData.Add("COGTransmission", _cogCmsPage.DataPointFields.Tranmission)
  CogCmsPageDataPointFields_UsedCarData.Add("COGFuelType", _cogCmsPage.DataPointFields.FuelType)
  CogCmsPageDataPointFields_UsedCarData.Add("COGColourGroup", _cogCmsPage.DataPointFields.Colour)
  CogCmsPageDataPointFields_UsedCarData.Add("COGDealerID", _cogCmsPage.DataPointFields.LocationIdS)

  ' Create a query string to use in HardCodedQueryWithQueryString of COGDynamicRepeater_V1
  Dim RepeaterQueryString_UsedCarData As String
  For Each kvp As KeyValuePair(Of String, String) In CogCmsPageDataPointFields_UsedCarData
    Dim key As String = kvp.Key 
    Dim value As String = kvp.Value 
    Dim forEachCount As Integer = forEachCount + 1
    Dim dictionaryCount As Integer = CogCmsPageDataPointFields_UsedCarData.Count

    If Not String.IsNullOrEmpty(RepeaterQueryString_UsedCarData)
      RepeaterQueryString_UsedCarData = RepeaterQueryString_UsedCarData & key & "=" & value
    Else
      RepeaterQueryString_UsedCarData = key & "=" & value
    End If

    ' Add a comma after each query, except for the last query
    If forEachCount < dictionaryCount
      RepeaterQueryString_UsedCarData = RepeaterQueryString_UsedCarData & ","
    End If 
  Next

  ' Apply query string to COGDynamicRepeater_V1 control
  COGDynamicRepeater_V1.HardCodedQueryWithQueryString = RepeaterQueryString_UsedCarData
  COGDynamicRepeater_V1.LoadUsedCarData()
  
  If COGDynamicRepeater_V1.GetCount > 0 Then %>

    <section class="section bg-light pt-5 pb-5">
      <div class="container">

        <h2>Find your next car</h2>
        <p>We have <%=COGDynamicRepeater_V1.GetCount%> <%=_cogCmsPage.DataPointFields.Manufacturer%> <%=_cogCmsPage.DataPointFields.Model%> <%=_cogCmsPage.DataPointFields.BodyType%> <%=_cogCmsPage.DataPointFields.Tranmission%> <%=_cogCmsPage.DataPointFields.FuelType%> <%=_cogCmsPage.DataPointFields.Colour%> in stock</p>

        <div class="row">

          <div class="col-12 col-lg-3">
            <!--#include file="/COGCMS/Global/_PageTemplates/used-car-results/used-car-results-filters.aspx" -->
          </div>

          <div class="col-12 col-lg-9">

            <div class="row_dynamicrepeater" id="used-list">
              <COG:COGDynamicRepeater_V1 
                ID="COGDynamicRepeater_V1" 
                runat="server" 
                DataType="UsedCarData" 
                CarsPerPage="15" 
                DynamicPagerID1="PagerBottom" 
                DynamicPagerRangeID1="DynamicPagerRangeTop" 
                Template="/COGTemplates/Vehicles/CarRepeat.ascx" 
                LoadOnPageLoad="False" 
              />
            </div>

            <COG:COGDynamicPager_V2 id="PagerBottom" runat="server" showfirstandlast="true" />

            <a href="/used-car-results.aspx?<%=RepeaterQueryString_UsedCarData.Replace(",","&amp;")%>" class="btn btn-primary">View results page with search criteria</a>

          </div>

        </div>

      </div>
    </section>

  <% End If %>

<% End If %>

<% 
If Not String.IsNullOrEmpty(_cogCmsPage.Grid) Then
  Response.Write(_cogCmsPage.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
End If
%>