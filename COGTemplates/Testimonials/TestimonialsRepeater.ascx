
<asp:Literal ID="Category"
    runat="server"
    visible="false" />
<asp:Literal ID="Comment"
    runat="server"
    visible="false" />
<asp:Literal ID="CommentTitle"
    runat="server"
    visible="false" />
<asp:Literal ID="CustomerLocation"
    runat="server"
    visible="false" />
<asp:Literal ID="CustomerName"
    runat="server"
    visible="false" />
<asp:Literal ID="DealerID"
    runat="server"
    visible="false" />
<asp:Literal ID="Image"
    runat="server"
    visible="false" />
<asp:Literal ID="Rating"
    runat="server"
    visible="false" />
<asp:Literal ID="TestimonialDate"
    runat="server"
    visible="false" />
<asp:Literal ID="Testimonials_ID"
    runat="server"
    visible="false" />
<asp:Literal ID="WebsiteID"
    runat="server"
    visible="false" />
<div class="col-12 col-lg-10 col-xxl-9">
    <bsk-review img-src="<%= If(Image.Text <> "~", Image.Text, "") %>"
        source-name="<%= If(CustomerName.Text <> "~", CustomerName.Text, "") %>"
        location="<%= If(CustomerLocation.Text <> "~", CustomerLocation.Text, "") %>"
        rating="<%= If(Rating.Text <> "~", Rating.Text, "") %>"
        review-date="<%= If(TestimonialDate.Text <> "~", TestimonialDate.Text, "") %>">
        <span slot="body">
            <%= Comment.Text %>
        </span>
    </bsk-review>
</div>