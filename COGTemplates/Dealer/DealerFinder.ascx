<!-- beautify ignore:start -->
<asp:Literal ID="DealershipName" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress1" runat="server" visible="false" />
<asp:Literal ID="DealershipAddress2" runat="server" visible="false" />
<asp:Literal ID="DealershipTown" runat="server" visible="false" />
<asp:Literal ID="DealershipPostcode" runat="server" visible="false" />
<asp:Literal ID="DealershipPhone" runat="server" visible="false" />
<asp:Literal ID="Dealerships_ID" runat="server" visible="false" />
<!-- beautify ignore:end -->
<%
  ' Sanitise Dealer Name for URL'
  Dim urlName As String = DealershipName.Text.ToLower()
  urlName = Regex.Replace(urlName, "[^a-z0-9\s-]", "")
  urlName = Regex.Replace(urlName, "\s+", " ").Trim()
  urlName = urlName.Substring(0, If(urlName.Length <= 45, urlName.Length, 45)).Trim()
  urlName = Regex.Replace(urlName, "\s", "-")
  urlName = urlName
%>
<div class="p-2 col-12 col-md-6 col-lg-4 col-xl-3">
    <div class="p-2 bg-white text-black h-100 d-flex flex-column justify-content-between">
        <div class="text-center pb-2 mb-2 border-bottom">
            <h4 class="mb-1 fw-bold"><%=DealershipName.Text%></h4>
            <% If Dealerships_ID.Text = "6530" OR Dealerships_ID.Text = "203"  Then %>
            <span class="badge badge-secondary bg-light text-dark mb-1"><i class="fa-regular fa-wrench"></i> Aftersales
                Only</span>
            <% Else %>
            <% End If %>
            <p class="mb-0"><%=DealershipTown.Text%><br>
                <%=DealershipPostcode.Text%></p>
        </div>
        <div class="d-flex flex-wrap align-items-center justify-content-start">
            <div class="text-center px-3 pt-1">
                <i class="fa-regular fa-phone fs-5 text-secondary"></i>
            </div>
            <div>
                <p class="fs-5 mb-1">Call us</p>
                <p class="mb-2"><a href="tel:<%=DealershipPhone.Text.Replace(" ", "")%>"
                        class=" text-black text-decoration-none gtm-track--tel gtm-track--tel_<%=Dealerships_ID.Text%>"><%=DealershipPhone.Text%></a>
                </p>
            </div>
            <a href="/locations/<%=Dealerships_ID.Text%>/<%=urlName%>/"
                class="btn btn-primary px-1 w-100">Location
                details</a>
        </div>
    </div>
</div>