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

<section>
    <h2 class="mb-4">CAP Specification</h2>
    <% For Each spec In specs %>
    <% If not String.IsNullOrEmpty(spec("csv")) AndAlso spec("csv") <> "~" Then %>
    <bsk-accordion-item title="<%= spec("title") %>">
        <span slot="content">
            <bsk-features-list row-cols="row-cols-md-2" features="<%= spec("csv").replace("""", "'") %>"
                fa-icon="fa-regular fa-circle-check"></bsk-features-list>
        </span>
    </bsk-accordion-item>
    <% End If %>
    <% Next %>
</section>