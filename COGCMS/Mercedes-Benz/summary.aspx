<div class="container-fluid">
    <div class="row justify-content-center align-items-center">
        <div class="col-12 my-1 my-lg-5">
            <div class="text-center">
                <h1 class="card-title"><%=_cogCmsNewCarModel.Title%></h1>
                <% If not String.IsNullOrEmpty(_cogCmsNewCarModel.SubTitle) %>
                    <h2 class="card-text"><%=_cogCmsNewCarModel.SubTitle%></h2>
                <% End If %>
                <p class="fw-bold h2">From £<%=_cogCmsNewCarModel.Price%></p>
                <div class="my-1 m-md-2 d-flex flex-wrap justify-content-center">
                    <div class="col-12 col-xl-6">
                        <%=_cogCmsNewCarModel.Body%>
                    </div>
                </div>
  <!-- #include file="./ctas.aspx" -->

            </div>
        </div>
    </div>
</div>