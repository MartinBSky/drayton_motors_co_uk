<div class="gallery-container position-relative" id="used-details-images">
    <div class="gallery">
      <% If VideoURL.Text <> "~" %>
        <div class="video-container embed-responsive embed-responsive-4by3">
          <iframe src="<%= VideoURL.Text %>" width="560" height="315" frameborder="0" webkitallowfullscreen mozallowfullscreen allowfullscreen scrolling="no"></iframe>
        </div>
      <% End If %>

      <%
      'Cycle through all available images and get the file name'
      Dim imageUri
      If (Images.ImageUrl.ToLower.Contains("/cognoimage/")) Then
        imageUri = New Uri(Request.Url.GetLeftPart(UriPartial.Authority) + Request.ApplicationPath + Images.ImageUrl)
      Else
        imageUri = New Uri(Images.ImageUrl)
      End If

      Dim imageUrl = New Uri(imageUri, ".").OriginalString
      Dim makeModel = Manufacturer.Text + " " + Model.Text
      Dim i = 0

      For Each image As String In imagePath
        Dim fullUrl = imageUrl + image.Replace("~", "")
        i = i + 1
        If (image = "~") Then
          fullUrl = imageUri.ToString()
        End If
      %>

        <a href="<%=fullUrl%>?imgeng=/w_1200/"
          data-fancybox="images"
          data-srcset="<%=fullUrl%>?imgeng=/w_1600/ 1600w, <%=fullUrl%>?imgeng=/w_1200/ 1200w, <%=fullUrl%>?imgeng=/w_640/ 640w"
          title="<%=makeModel%> Photo <%=image%>"
          data-caption="<%=makeModel%> <%=Version.Text%> (<%=Mileage.Text %>) at <%=Website_Name.Text%>">

          <picture>
            <source srcset="<%=fullUrl %>?imgeng=/w_580/" media="(min-width: 1200px)" width="700" height="450">
            <source srcset="<%=fullUrl %>?imgeng=/w_460/" media="(min-width: 992px)" width="700" height="450">
            <source srcset="<%=fullUrl %>?imgeng=/w_700/" media="(min-width: 768px)" width="700" height="450">
            <img src="<%=fullUrl %>?imgeng=/w_540/" alt="<%=makeModel%> Photo <%=i%>" width="340" height="256" />
          </picture>

        </a>

      <% Next %>
    </div>
  </div>

  <div class="gallery-thumbs" id="used-details-thumbs">
    <% If VideoURL.Text <> "~" %>
      <img src="/assets/img/used-cars/video-thumbnail.png" alt="Video Thumbnail" />
    <% End If %>
    <% For x As Integer = 0 To UBound(imagePath) %>
      <% If imagePath(x) <> "~" Then %>

        <picture>
          <source srcset="<%=imageUrl%><%=imagePath(x).Replace("~", "")%>?imgeng=/w_120/" media="(min-width: 1200px)">
          <source srcset="<%=imageUrl%><%=imagePath(x).Replace("~", "")%>?imgeng=/w_150/" media="(min-width: 768px)">
          <img src="<%=imageUrl%><%=imagePath(x).Replace("~", "")%>?imgeng=/w_110/" alt="<%=Manufacturer.Text%> <%=Model.Text%> Photo <%=x%>" width="102" height="77" />
        </picture>

      <% End If %>
    <% Next %>
  </div>