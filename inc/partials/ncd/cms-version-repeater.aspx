<div class="container-fluid">
    <h2 class="h1 my-4">CMS Version Repeater</h2>
</div>
<section class="py-5"
    id="version-repeater">
    <div class="container-xxl">
        <bsk-standard-carousel unique-target="one-slider"
            xxl-items="3"
            arrows="true"
            dots="true">
            <span slot="cards">
                <% For Each vehicleVersion In _cogCmsNewCarModel.Versions %>
                <bsk-cap-card>
                    <bsk-cap-card-img img-src="<%= String.Format("https://cogcms.co.uk/{0}", vehicleVersion.Image) %>"
                        make="<%=CAPManufacturer.Text%>"
                        model="<%=CAPModel.Text%>"
                        version="<%=vehicleVersion.Title%>"
                        width="500"></bsk-cap-card-img>
                    <bsk-cap-card-body>
                        <span slot="content">
                            <bsk-cap-card-title version="<%=vehicleVersion.Title%>">
                            </bsk-cap-card-title>
                            <bsk-cap-card-price price="<%=vehicleVersion.Price%>"
                                prefix="£">
                            </bsk-cap-card-price>
                            <bsk-cap-card-spec>
                                <ul class="full-spec clearfix"
                                    slot="spec">
                                    <% If vehicleVersion.Features IsNot Nothing AndAlso vehicleVersion.Features.Count > 0 Then %>
                                    <% For Each feature As CogCmsListItem In vehicleVersion.Features %>
                                    <li><%=feature.Label%> : <%=feature.Value%></li>
                                    <% Next %>
                                    <% Else %>
                                    <li><%= vehicleVersion.Features.Count %> features available</li>
                                    <% End If %>
                                </ul>
                            </bsk-cap-card-spec>
                            <div class="d-flex gap-3 flex-row">
                                <bsk-cap-modal-trigger modal-target="#CMSVersionModal"
                                    make="<%=CAPManufacturer.Text%>"
                                    model="<%=CAPModel.Text%>"
                                    version="<%=vehicleVersion.Title%>"
                                    price="<%=vehicleVersion.Price%>"
                                    img="<%= String.Format("https://cogcms.co.uk/{0}", vehicleVersion.Image) %>"
                                    spec="<%= vehicleVersion.body %>"
                                    body="<%= vehicleVersion.body %>"
                                    contact="<%= dynamicPath( Session("brand"), "/contact-us/" )%>?Make=<%=CAPManufacturer.Text%>&Model=<%=CAPModel.Text%> <%=vehicleVersion.Title%>&Enquiry_Type=New Car Enquiry"
                                    config="/"></bsk-cap-modal-trigger>
                                <a href="<%= dynamicPath( Session("brand"), "/contact-us/" )%>?Make=<%=CAPManufacturer.Text%>&Model=<%=CAPModel.Text%> <%=vehicleVersion.Title%>&Enquiry_Type=New Car Enquiry"
                                    class="btn btn-primary">Enquire Now</a>
                            </div>
                        </span>
                    </bsk-cap-card-body>
                </bsk-cap-card>
                <% Next %>
            </span>
        </bsk-standard-carousel>
        <bsk-cap-card-modal modal-id="CMSVersionModal"></bsk-cap-card-modal>
    </div>
</section>