<div style="background:#f5f5f5; padding:20px; margin:20px; font-family:monospace; font-size:12px; max-height:800px; overflow:auto;">
    <h3>ALL CMS Fields </h3>
    <table border="1"
        cellpadding="5"
        style="border-collapse:collapse;">
        <tr>
            <th>Name</th>
            <th>Type</th>
            <th>Value</th>
        </tr>
        <% For Each prop In _cogCmsNewModel.GetType().GetProperties(System.Reflection.BindingFlags.Public Or System.Reflection.BindingFlags.NonPublic Or System.Reflection.BindingFlags.Instance Or System.Reflection.BindingFlags.FlattenHierarchy) %>
        <tr>
            <td><%=prop.Name%></td>
            <td><%=prop.PropertyType.Name%></td>
            <td>
                <% Try
                        Dim val = prop.GetValue(_cogCmsNewModel, Nothing)
                        If val Is Nothing Then %>
                (null)
                <% ElseIf TypeOf val Is System.Collections.IEnumerable AndAlso Not TypeOf val Is String Then
                            Dim list = DirectCast(val, System.Collections.IEnumerable)
                            Dim count = 0
                            For Each item In list
                                count += 1
                            Next %>
                <strong>Collection: <%=count%> items</strong>
                <% Else %>
                <%=Server.HtmlEncode(val.ToString().Substring(0, Math.Min(100, val.ToString().Length)))%>
                <% End If
                    Catch ex As Exception %>
                <em>Error: <%=ex.Message%></em>
                <% End Try %>
            </td>
        </tr>
        <% Next %>
    </table>
</div>