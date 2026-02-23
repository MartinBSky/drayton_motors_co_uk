<section>
    <h2>CMS Specification</h2>
    <ul class="vehicle-spec-list">
        <% For Each specItem In _cogCmsNewCarModel.Specification %>
        <li class="vehicle-spec-list__item">
            <%= specItem %>
        </li>
        <% Next %>
    </ul>
</section>