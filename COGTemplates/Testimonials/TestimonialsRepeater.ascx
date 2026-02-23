<asp:Literal ID="CustomerName" runat="server" visible="false" />
<asp:Literal ID="CustomerLocation" runat="server" visible="false" />
<asp:Literal ID="Comment" runat="server" visible="false" /> 
<asp:Literal ID="Rating" runat="server" visible="false" /> 
<asp:Literal ID="TestimonialDate" runat="server" visible="false" /> 

<%
'FormatDate for datePublished schema meta'
Dim FormatDate As String = Convert.ToDateTime(Trim(TestimonialDate.Text)).ToString("yyyy-MM-dd HH:mm:ss")
%>

<article class="col-12" itemprop="review" itemscope="" itemtype="http://schema.org/Review">
	<% If Rating.Text <> "" Then %>
		<span class="rating rating<%= Rating.Text %>" itemprop="reviewRating" itemscope="" itemtype="http://schema.org/Rating">
			<meta itemprop="ratingValue" content="<%= Rating.Text %>">
			<meta itemprop="bestRating" content="5">
			<meta itemprop="worstRating" content="0">
		</span>
	<% End If %>
    <blockquote itemprop="description">
        <p><%=Comment.Text%></p>
    </blockquote>
    <cite>
    	<span itemprop="author">
    		<% If CustomerName.Text <> "~" Then %>
    			<%=CustomerName.Text%>
			<% Else %>
				#sitename# Customer
			<% End If %>
		</span>
		<% If CustomerLocation.Text <> "~" Then %> - <span><%=CustomerLocation.Text%></span><% End If %>
		<% If TestimonialDate.Text <> "~" Then %>
			<meta itemprop="datePublished" content="<%=FormatDate%>">
			- <span><%=MonthName(Month(TestimonialDate.Text)) %> <%=Year(TestimonialDate.Text) %></span>
		<% End If %>
		<meta itemprop="itemReviewed" content="#sitename#">
	</cite>
</article>