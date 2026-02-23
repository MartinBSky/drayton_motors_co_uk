<% Dim hf As New CogHelperFunctions %>
<% Dim hasVideo = If(VideoURL.Text <> "~", "true", "false") %>
<script type="application/json" id="vehicleCardData_<%=Stock_ID.Text%>" class="d-none">
    {
        "imgSrc": <%= hf.ToJson(ImageThumb) %>,
        "regyear": <%=hf.ToJson(RegYear.Text)%>,
        "manufacturer": <%=hf.ToJson(Manufacturer.Text)%>,
        "model": <%=hf.ToJson(Model.Text)%>,
        "version": <%=hf.ToJson(Version.Text)%>,
        "price": <%=hf.ToJson(Price.Text)%>,
        "stockid": <%=hf.ToJson(Stock_ID.Text)%>,
        "monthly": <%=hf.ToJson("250")%>,
        "url": <%=hf.ToJson(dynamicPath(Session("brand"), COGUsedURL.Text))%>,
        "colour" : <%=hf.ToJson(Colour.Text)%>,
        "index": <%# DataBinder.Eval(Container, "ItemIndex") + 1 %>,
        "imgCount": <%=hf.ToJson(Images_2.Text.Split(",").Count)%>,
        "hasVideo": <%=hf.ToJson(hasVideo, False)%>
    }
</script>