<script runat="server">
    ' Recursively dump object properties, including nested ones
    Sub DumpObjectProperties(obj As Object, Optional level As Integer = 0)
        If obj Is Nothing Then
            Response.Write("<p><em>(null)</em></p>")
            Return
        End If

        If level > 5 Then
            Response.Write("<p><em>(max depth reached)</em></p>")
            Return
        End If

        Dim objType = obj.GetType()
        Dim props = objType.GetProperties()

        If props.Length > 0 Then
            Dim indent = Math.Min(level, 10) * 20 ' Clamp indent
            Response.Write("<table border='1' cellpadding='5' cellspacing='0' style='border-collapse:collapse; width:100%;' >")
            Response.Write("<tr style='background:#f0f0f0;'><th>Property</th><th>Value</th></tr>")

            For Each prop In props
                If prop.GetIndexParameters().Length = 0 Then
                    Dim propValue As Object = Nothing
                    Dim displayValue As String = ""

                    Try
                        propValue = prop.GetValue(obj, Nothing)

                        If propValue Is Nothing Then
                            displayValue = "(null)"
                            Response.Write("<tr><td><strong>" & prop.Name & "</strong></td><td>" & displayValue & "</td></tr>")

                        ElseIf TypeOf propValue Is String OrElse prop.PropertyType.IsPrimitive OrElse prop.PropertyType.IsEnum Then
                            displayValue = propValue.ToString()
                            Response.Write("<tr><td><strong>" & prop.Name & "</strong></td><td>" & Server.HtmlEncode(displayValue) & "</td></tr>")

                        ElseIf TypeOf propValue Is IEnumerable AndAlso Not TypeOf propValue Is String Then
                            Dim enumerable = CType(propValue, IEnumerable)
                            Dim hasItems = False
                            For Each item In enumerable
                                If Not hasItems Then
                                    Response.Write("<tr><td><strong>" & prop.Name & "</strong></td><td>")
                                    hasItems = True
                                Else
                                    Response.Write("<hr/>")
                                End If
                                DumpObjectProperties(item, level + 2)
                            Next
                            If hasItems Then Response.Write("</td></tr>")

                        Else
                            ' Nested object
                            Response.Write("<tr><td><strong>" & prop.Name & "</strong></td><td>")
                            DumpObjectProperties(propValue, level + 1)
                            Response.Write("</td></tr>")
                        End If

                    Catch ex As Exception
                        displayValue = "[Error: " & ex.Message & "]"
                        Response.Write("<tr><td><strong>" & prop.Name & "</strong></td><td style='color:red;'>" & Server.HtmlEncode(displayValue) & "</td></tr>")
                    End Try
                End If
            Next

            Response.Write("</table>")
        Else
            Response.Write("<p>" & Server.HtmlEncode(obj.ToString()) & "</p>")
        End If
    End Sub

    ' Main dump logic: only processes fields starting with "_cog"
    Sub DumpServerVariables()
        Dim fields = Me.GetType().GetFields(System.Reflection.BindingFlags.NonPublic Or System.Reflection.BindingFlags.Public Or System.Reflection.BindingFlags.Instance)

        ' Get all fields that start with "_cog"
        Dim cogFields = fields.Where(Function(f) f.Name.StartsWith("_cog", StringComparison.OrdinalIgnoreCase)).ToList()

        For Each f In cogFields
            Response.Write("<h3 style='margin-top:40px; margin-bottom:0; background:#ddd; padding:5px;'>" & f.Name & "</h3>")
            Dim val = f.GetValue(Me)

            If val IsNot Nothing Then
                If TypeOf val Is IEnumerable AndAlso Not TypeOf val Is String Then
                    For Each item In CType(val, IEnumerable)
                        DumpObjectProperties(item)
                        Response.Write("<hr style='border:1px solid #ccc;'/>")
                    Next
                Else
                    DumpObjectProperties(val)
                End If
            Else
                Response.Write("<p><em>(null)</em></p>")
            End If
        Next
    End Sub


</script>
<style>
    .server-table {

        td,
        th {
            padding: 20px;
            border-width: 1px;
        }

        h3 {
            border: 1px solid black;
            border-bottom: none;
            padding: 20px;
        }
    }
</style>
<div class="container">
    <div class="row">
        <div class="col-12 section-py-2 server-table">
            <h1>Server Variables</h1>
            <p>Below are the server variables:</p>
            <% DumpServerVariables() %>
        </div>
    </div>
</div>