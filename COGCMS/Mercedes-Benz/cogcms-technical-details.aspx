<hr />
<h2 class="heading_subtitle">CMS Technical Details</h2>
<table>
  <% For Each technicalDataItem In _cogCmsNewCarModel.TechnicalData %>
  <tr>
    <th><%=technicalDataItem.Label%></th>
    <td><%=technicalDataItem.Value%></td>
  </tr>
  <% Next %>
</table>