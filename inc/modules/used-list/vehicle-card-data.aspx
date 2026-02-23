<% Dim hf As New CogHelperFunctions %>
<% Dim hasVideo = If(VideoURL.Text <> "~", "true", "false") %>
<script type="application/json"
    id="vehicleCardData_<%=Stock_ID.Text%>"
    class="d-none">
    {
        "imgSrc": <%= hf.ToJson(ImageThumb) %>,
        "imgSrc2": <%= hf.ToJson(Images_3.ImageUrl) %>,
        "imgSrc3": <%= hf.ToJson(Images_4.ImageUrl) %>,
        "imgSrc4": <%= hf.ToJson(Images_5.ImageUrl) %>,
        "imgsForCarousel": [<%= hf.ToJson(Images.ImageUrl)%>,<%= hf.ToJson(Images_3.ImageUrl)%>, <%= hf.ToJson(Images_4.ImageUrl) %>, <%= hf.ToJson(Images_5.ImageUrl) %>, <%= hf.ToJson(Images_6.ImageUrl) %>],
        "regyear": <%=hf.ToJson(RegYear.Text)%>,
        "manufacturer": <%=hf.ToJson(Manufacturer.Text)%>,
        "model": <%=hf.ToJson(Model.Text.Replace("""", "'"))%>,
        "version": <%=hf.ToJson(Version.Text.Replace("""", "'"))%>,
        "price": <%=hf.ToJson(Price.Text.Replace("""", "'"))%>,
        "stockid": <%=hf.ToJson(Stock_ID.Text)%>,
        "monthly": <%=hf.ToJson("250")%>,
        "url": <%=hf.ToJson(dynamicPath(Session("brand"), COGUsedURL.Text))%>,
        "colour" : <%=hf.ToJson(Colour.Text)%>,
        "index": <%# DataBinder.Eval(Container, "ItemIndex") + 1 %>,
        "imgCount": <%=hf.ToJson(Images_2.Text.Split(",").Count)%>,
        "hasVideo": <%=hf.ToJson(hasVideo, False)%>
    }
</script>