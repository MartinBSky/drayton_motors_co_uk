<!-- features : START -->
<% If FinanceOffer1.Text <> "~" Then%>
<bsk-article-full-width title="Features">
    <span slot="article-body-copy">
        This information was taken from the data with have available for this vehicle, be aware that some details may not be
        accurate to the specific model or version.
    </span>
    <span slot="article-icons" class="flex-c flex-wrap gap-3 pt-3">
        <bsk-article-icon title="Feature" img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/feature.png" card-text="<%=FinanceOffer1.Text%>"></bsk-article-icon>
        <bsk-article-icon title="Feature" img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/feature.png" card-text="<%=FinanceOffer2.Text%>"></bsk-article-icon>
        <bsk-article-icon title="Feature" img-src="https://bluesky.sirv.com/Websites/skoda-online/Icons/feature.png" card-text="<%=FinanceOffer3.Text%>"></bsk-article-icon>
 
    </span>
    <span slot="article-cta">
        <div class="flex-c-col gap-5">
            <a class="btn btn-primary" href="#spec">View All Specs</a>
            <bsk-article-full-width-cta title="Protect Your Paintwork"
                card-text="View our paintwork protection products starting at £120"></bsk-article-full-width-cta>
        </div>
    </span>
</bsk-article-full-width>
<!-- features : END -->
<% End If %>




