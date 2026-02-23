<% If _cogCmsNewCarModel.HasCapData And not String.IsNullOrEmpty(CAPStandardEquipment.Text) Then %>
<%
Dim specs As New List(Of Dictionary(Of String, String))

specs.Add(New Dictionary(Of String, String) From {
    {"title", "CAP Standard Equipment"},
    {"csv", CAPStandardEquipment.Text}
})
specs.Add(New Dictionary(Of String, String) From {
    {"title", "Driver Convenience"},
    {"csv", CAPStandardEquipmentDriverConvenience.Text}
})
specs.Add(New Dictionary(Of String, String) From {
    {"title", "Interior Features"},
    {"csv", CAPStandardEquipmentInteriorFeatures.Text}
})
specs.Add(New Dictionary(Of String, String) From {
    {"title", "Exterior Features"},
    {"csv", CAPStandardEquipmentExteriorFeatures.Text}
})
specs.Add(New Dictionary(Of String, String) From {
    {"title", "Wheels"},
    {"csv", CAPStandardEquipmentWheels.Text}
})
specs.Add(New Dictionary(Of String, String) From {
    {"title", "Packs"},
    {"csv", CAPStandardEquipmentPacks.Text}
})
specs.Add(New Dictionary(Of String, String) From {
    {"title", "Trim"},
    {"csv", CAPStandardEquipmentTrim.Text}
})
specs.Add(New Dictionary(Of String, String) From {
    {"title", "On The Road"},
    {"csv", CAPStandardEquipmentOnTheRoad.Text}
})
specs.Add(New Dictionary(Of String, String) From {
    {"title", "Service"},
    {"csv", CAPStandardEquipmentService.Text}
})
specs.Add(New Dictionary(Of String, String) From {
    {"title", "Service Warranty"},
    {"csv", CAPStandardEquipmentServiceWarranty.Text}
})
%>
<div class="container-fluid">
    <h2 class="h1 mb-4">Specification</h2>
</div>
<section>
    <div class="container-xxl">
        <h3 class="mb-4">CAP Specification</h3>
        <% For Each spec In specs %>
        <% If not String.IsNullOrEmpty(spec("csv")) AndAlso spec("csv") <> "~" Then %>
        <bsk-accordion-item title="<%= spec("title") %>">
            <span slot="content">
                <bsk-features-list row-cols="row-cols-md-2"
                    features="<%= spec("csv").replace("""", "'") %>"
                    fa-icon="fa-regular fa-circle-check"></bsk-features-list>
            </span>
        </bsk-accordion-item>
        <% End If %>
        <% Next %>
    </div>
</section>
<%-- Else If _cogCmsNewCarModel.Specification.Any() --%>
<section>
    <div class="container-xxl">
        <h3 class="my-4">CMS Specification</h3>
        <ul class="vehicle-spec-list">
            <%
            Dim specsFromCMS As New System.Text.StringBuilder("")
            Dim specCount As Integer = _cogCmsNewCarModel.Specification.Count
            Dim i As Integer = 0
            For Each specItem As String In _cogCmsNewCarModel.Specification
                Dim comma As String = If(i < _cogCmsNewCarModel.Specification.Count - 1, ", ", "")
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