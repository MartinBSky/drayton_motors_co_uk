<div class="container-fluid">
    <h2 class="h1 py-4">Anchor Group</h2>
</div>
<bsk-anchor-group fix-on-scroll="true"
    scrollspy="true"
    links='
[
{
  "href" : "#summary",
  "text" : "Summary"
},
{
  "href" : "#version-select",
  "text" : "Version Select"
},
{
  "href" : "#version-repeater",
  "text" : "Version Repeater"
}
]'>
    <span slot="ctas">
        <a href="/"
            class="btn btn-primary">Call Us</a>
        <a href="/"
            class="btn btn-secondary">Email Us</a>
    </span>
</bsk-anchor-group>