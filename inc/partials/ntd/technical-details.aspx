<div class="container-fluid">
    <h2 class="h1 my-4">Technical Details</h2>
</div>
<div class="container-xxl">
    <% If _cogCmsNewModel.TechnicalData.Any() %>
    <!-- start: CMS technical details -->
    <%
  Dim techDetails As New System.Text.StringBuilder("{")
  For techIdx As Integer = 0 To _cogCmsNewModel.TechnicalData.Count - 1
      Dim technicalDataItem = _cogCmsNewModel.TechnicalData(techIdx)
      techDetails.AppendFormat("""{0}"": ""{1}""", technicalDataItem.Label, technicalDataItem.Value.Replace("""", "'"))
      If techIdx < _cogCmsNewModel.TechnicalData.Count - 1 Then
          techDetails.Append(", ")
      End If
  Next
  techDetails.Append("}")
  %>
    <h2 class="heading_subtitle">CMS Technical Details</h2>
    <bsk-specs-table row-cols="row-cols-lg-2"
        table-class="table-hover"
        specs='<%=techDetails.ToString()%>'>
    </bsk-specs-table>
    <% End If %>
</div>