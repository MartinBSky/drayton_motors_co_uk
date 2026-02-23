<% If Not String.IsNullOrEmpty(_cogCmsNewCarModel.Grid) Then %>
  <section class="section">
    <div class="container">
        <%  Response.Write(_cogCmsNewCarModel.Grid.Replace("data-toggle","data-bs-toggle").Replace("data-target","data-bs-target")) %>
    </div>
  </section>
<% End If %>