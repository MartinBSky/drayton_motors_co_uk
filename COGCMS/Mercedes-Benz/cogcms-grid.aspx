<!-- start: grid -->
<div class="py-5">
    <%
    If Not String.IsNullOrEmpty(_cogCmsNewCarModel.Grid) Then
    Response.Write(_cogCmsNewCarModel.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target"))
    End If
    %>
</div>
<!-- end: grid -->