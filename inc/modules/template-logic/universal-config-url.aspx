    <%
    'Try to get the Configurator URL from either NewVanConfiguratorUrl, NewCarConfiguratorUrl, or NewBikeConfiguratorUrl property'
    'Default to empty string if none are available'

    Dim configuratorUrl As String = ""
    Try
        configuratorUrl = CallByName(_cogCmsNewModel, "NewVanConfiguratorUrl", CallType.Get)
    Catch
    End Try
    If String.IsNullOrEmpty(configuratorUrl) Then
        Try
            configuratorUrl = CallByName(_cogCmsNewModel, "NewCarConfiguratorUrl", CallType.Get)
        Catch
        End Try
    End If
    If String.IsNullOrEmpty(configuratorUrl) Then
        Try
            configuratorUrl = CallByName(_cogCmsNewModel, "NewBikeConfiguratorUrl", CallType.Get)
        Catch
        End Try
    End If
    %>