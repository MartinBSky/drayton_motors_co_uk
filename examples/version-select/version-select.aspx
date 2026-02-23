<bsk-version-select manufacturer="Ford"
    model="Fiesta"
    version="Sport 1.40"
    price="15,000">
    <span slot="fuel">
        <cog:cogcapsearchfueldd_v1 id="Version_Fuel"
            runat="server"
            topvalue="Fuel"
            CssClass="form-select" />
    </span>
    <span slot="transmission">
        <cog:cogcapsearchtransmissiondd_v1 id="Version_Transmission"
            runat="server"
            topvalue="Transmission"
            CssClass="form-select" />
    </span>
    <span slot="trim">
        <cog:cogcapsearchversionshortdd_v1 id="Version_Trim"
            runat="server"
            topvalue="Model Variant"
            CssClass="form-select" />
    </span>
    <span slot="version">
        <cog:cogcapsearchversiondd_v1 id="Version_Version"
            runat="server"
            topvalue="Version"
            CssClass="form-select" />
    </span>
    <span slot="submit">
        <cog:cogcapsearchbutton_v1 id="Version_COGCapSearchButton_V1"
            runat="server"
            targetpage="default.aspx"
            buttontext="View this model"
            CssClass="btn btn-primary" />
    </span>
</bsk-version-select>