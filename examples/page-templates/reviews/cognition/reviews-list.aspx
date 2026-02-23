<section class="container">
    <bsk-remove-repeater-div class="row">
        <cog:cogdynamicrepeater_v1 id="TestimonialsRepeater"
            runat="server"
            template="/COGTemplates/Testimonials/TestimonialsRepeater.ascx"
            dynamicpagerid1="PagerTop"
            dynamicpagerid2="PagerBottom"
            itemsperpage="12"
            emptytemplate="/COGTemplates/Testimonials/TestimonialsRepeaterEmpty.ascx"
            datatype="TestimonialsData" />
    </bsk-remove-repeater-div>
</section>