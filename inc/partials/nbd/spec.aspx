<% 'No CAP spec available on bikes' %>
<% If _cogCmsNewModel.Specification.Any() %>
<div class="container-fluid">
    <h2 class="h1 mb-4">Specification</h2>
</div>
<section>
    <div class="container-xxl">
        <h3 class="my-4">CMS Specification</h3>
        <ul class="vehicle-spec-list">
            <%
            Dim specsFromCMS As New System.Text.StringBuilder("")
            Dim specCount As Integer = _cogCmsNewModel.Specification.Count
            Dim i As Integer = 0
            For Each specItem As String In _cogCmsNewModel.Specification
                Dim comma As String = If(i < _cogCmsNewModel.Specification.Count - 1, ", ", "")
                Dim modifiedSpecItem As String = specItem.Replace("""", "'")
                specsFromCMS.AppendFormat("{0}{1}", modifiedSpecItem, comma)
                i += 1
            Next
            %>
            <bsk-features-list row-cols="row-cols-md-2"
                features="<%=specsFromCMS.ToString()%>"
                fa-icon="fa-regular fa-circle-check"></bsk-features-list>
        </ul>
    </div>
</section>
<% End If %>