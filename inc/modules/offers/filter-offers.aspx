<%
  Dim filterRequest = Request.QueryString("filter")
  Dim brandFilter As String = Session("brand")
  Dim brandPath As String = Session("Brand")

  if Session("brand") <> "" then
    brandFilter = brandFilter & ","
    brandPath = "/" & brandPath
  end if
%>
<label class="form-label"
    for="offers-category">Browse by category:</label>
<select id="offers-category"
    class="form-select js-dd-reload-on-change">
    <option value="<%=brandPath%>/offers/?filter=<%=brandFilter%>">All Offers</option>
    <%
  For Each filterOption In Session("filterOptions")
    Dim filterOptionPath As String = filterOption.Replace(" ", "-").ToLower()
    Dim filterOptionValue As String = filterOption.Replace(" ", "-").ToLower()
    Dim filterOptionSelected As String = ""

    If filterRequest = brandFilter + filterOptionValue Then
      filterOptionSelected = "selected=""selected"""
    End If

    Response.Write("<option value=""" & brandPath & "/offers/?filter=" & brandFilter & filterOptionValue & """ " & filterOptionSelected & ">" & filterOption & " Offers</option>")
  Next
%>
</select>