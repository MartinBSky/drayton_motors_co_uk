Function safeJSON(ByVal str As String) As String

    Dim hf As New CogHelperFunctions

    Dim handledStr As String = If( String.IsNullOrEmpty( str ), "", str.Replace("""", "'") )

    return hf.ToJson( handledStr )

End Function

