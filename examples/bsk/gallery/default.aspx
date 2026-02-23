<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>
<script runat="server">
  ReadOnly _cogCmsOffersSection As CogCmsOffersSection = CmsOffersService.GetOffersSection()
  ReadOnly _cogCmsInlineOffers As List(Of CogCmsOfferInline) = CmsOffersService.GetInlineOffersByTag("")
  ReadOnly _cogCmsOffers As List(Of CogCmsOfferForList) = CmsOffersService.GetOffersByTag("")
</script>
<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!-->
<html lang="en"
    class="no-js">
<!--<![endif]-->

<head runat="server">
    <meta http-equiv="X-UA-Compatible"
        content="IE=edge" />
    <title><%=_cogCmsOffersSection.SeoInformation.MetaTitle %></title>
    <%= "<meta name=""description"" content=""" + _cogCmsOffersSection.SeoInformation.MetaDescription + """ />" %>
    <meta name="author"
        content="Bluesky Interactive">
    <meta name="robots"
        content="index,follow,noodp,noydir">
    <meta charset="utf-8">
    <asp:PlaceHolder runat="server">
        <% If String.IsNullOrEmpty(_cogCmsOffersSection.SeoInformation.CanonicalLink) Then %>
        <COG:SEOCanonical runat="server" />
        <% Else %>
        <% Response.Write("<link rel=""canonical"" href=""" + HttpContext.Current.Request.Url.Scheme + Uri.SchemeDelimiter + HttpContext.Current.Request.Url.Authority + _cogCmsOffersSection.SeoInformation.CanonicalLink + """ />") %>
        <% End If %>
        <!--#include file="/inc/head/head.aspx" -->
    </asp:PlaceHolder>
    <script>
    window.dataLayer.push({
      'pageType': '<%=_cogCmsOffersSection.Title%>'
    });
    window.bsk = {
      pageType: '<%=_cogCmsOffersSection.Title%>'
    }
  </script>
</head>

<body v-cloak
    class="page">
    <form id="form1"
        runat="server">
        <asp:ScriptManager ID="ScriptManager1"
            runat="server"></asp:ScriptManager>
        <section class="container-fluid px-0">
            <div class="px-4 py-4 mb-2 mb-md-5 text-center bg-dark text-white">
                <h1 class="display-5 fw-bold mb-3">BSK Gallery Components</h1>
                <div class="col-lg-6 mx-auto">
                    <p class="lead mb-4">Bluesky Elements demo page gallery component variations.</p>
                </div>
            </div>
        </section>
        <main class="main"
            id="main">
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Default</h3>
            </div>
            <section class="ucd-hero container-fluid px-0 px-lg-8 py-4">
                <div class="row">
                    <div class="col-12 col-lg-6">
                        <bsk-gallery manufacturer="SEAT"
                            model="IBIZA"
                            version="Sport"
                            mileage="12,333"
                            has-video="true"
                            images="fbe73d57-63b1-450b-87f1-88d1ef879908,371d1eb7-e92d-4acd-b9e2-e9b9d4923439,66702a92-fc5d-4af9-9284-f16b757f3df8,f1df53b2-1147-4c16-bbb4-3cf2a833583a,ba642185-eff7-487b-a092-6bc65f4c8fb9,3240b912-9fcd-425c-9869-3878a4c4d280,1faaa042-33ec-451e-985b-db670a704f14,b025ce5d-f135-44b6-877f-06f984498f6a,994c023b-6515-456e-93f7-8ea341cee3da,76500894-ac5f-4e81-8a01-413ca92643bd,277d09ad-9b24-4fcb-b49e-e2b200a0e51c,d0118adb-0ad5-42c1-8262-5b0bba76adb8,cc14599d-f4c3-4112-9997-0a602c5e328e,65d73e76-e89b-4b10-bc47-12f8c64537c2,0f7ea08a-04f1-4689-8a20-75a12b9e9223,6c370740-d120-4518-b557-0400f0d01bf3,b2e20339-83b7-4fdf-a75b-08f799c6742c,d88c374b-15c6-4fba-8624-f4a79c58b88b,bf02b684-8c4c-45ee-a9ff-3415d5cf2b5d,3989f86a-ac85-4c46-b725-54aa47182aa0,983d0f6f-f43a-4099-be84-b41335b33868,f6fecfcf-69ea-4006-b1ed-d1cde519b69e,d33eb065-3086-45d4-9fcb-a73802c2be1e,7348a718-8e10-4091-94d8-5fb2a5c2894b,cc7de382-32d1-4329-997c-08066622f199,45fe2211-d7b1-476c-a7dd-42c4a575d2e1,835b4364-5103-4f90-a655-95ba3c4a369e,5c3964c9-eb8e-4582-bc90-d4ae56b12d3e,185e8128-b54a-47ce-b62a-58352d336e72,8cd12115-1a13-41ba-9be0-1079d4222dce,181f7c42-1efe-48a6-80a3-fd293139e0cd,28ed77c8-597f-4901-8f81-c24396a7684b,46b282af-eb4d-446e-a7c0-d63ddc24de0f,84431141-77db-42af-bebf-ddff59846850,8aa79602-992e-4858-905f-71dcdb56c6a2,527c81a1-1243-4a86-bc96-576a588d4045,ad367f05-dac1-4a08-acc5-835052b8357c,6e117729-5d24-40e3-a0f6-2422c195a755,e5f406d0-0104-4562-9099-8358cac4adc2,ea76e41a-68e8-4ffd-b500-bdc58d918d76,7de3499d-998e-4879-ba12-632eab3582ad,9b7bfc6a-d2fc-4a2d-8e19-199582fad4e5,08e44c33-d446-471a-b45f-6cec5c0fc53f,e7971fce-970b-4a37-9295-96c49dfe4497">
                        </bsk-gallery>
                    </div>
                </div>
            </section>
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">With Thumbs</h3>
            </div>
            <section class="ucd-hero container-fluid px-0 px-lg-8 py-4">
                <div class="row">
                    <div class="col-12 col-lg-6">
                        <bsk-gallery is="thumbs"
                            manufacturer="SEAT"
                            model="IBIZA"
                            version="Sport"
                            mileage="12,333"
                            has-video="true"
                            images="fbe73d57-63b1-450b-87f1-88d1ef879908,371d1eb7-e92d-4acd-b9e2-e9b9d4923439,66702a92-fc5d-4af9-9284-f16b757f3df8,f1df53b2-1147-4c16-bbb4-3cf2a833583a,ba642185-eff7-487b-a092-6bc65f4c8fb9,3240b912-9fcd-425c-9869-3878a4c4d280,1faaa042-33ec-451e-985b-db670a704f14,b025ce5d-f135-44b6-877f-06f984498f6a,994c023b-6515-456e-93f7-8ea341cee3da,76500894-ac5f-4e81-8a01-413ca92643bd,277d09ad-9b24-4fcb-b49e-e2b200a0e51c,d0118adb-0ad5-42c1-8262-5b0bba76adb8,cc14599d-f4c3-4112-9997-0a602c5e328e,65d73e76-e89b-4b10-bc47-12f8c64537c2,0f7ea08a-04f1-4689-8a20-75a12b9e9223,6c370740-d120-4518-b557-0400f0d01bf3,b2e20339-83b7-4fdf-a75b-08f799c6742c,d88c374b-15c6-4fba-8624-f4a79c58b88b,bf02b684-8c4c-45ee-a9ff-3415d5cf2b5d,3989f86a-ac85-4c46-b725-54aa47182aa0,983d0f6f-f43a-4099-be84-b41335b33868,f6fecfcf-69ea-4006-b1ed-d1cde519b69e,d33eb065-3086-45d4-9fcb-a73802c2be1e,7348a718-8e10-4091-94d8-5fb2a5c2894b,cc7de382-32d1-4329-997c-08066622f199,45fe2211-d7b1-476c-a7dd-42c4a575d2e1,835b4364-5103-4f90-a655-95ba3c4a369e,5c3964c9-eb8e-4582-bc90-d4ae56b12d3e,185e8128-b54a-47ce-b62a-58352d336e72,8cd12115-1a13-41ba-9be0-1079d4222dce,181f7c42-1efe-48a6-80a3-fd293139e0cd,28ed77c8-597f-4901-8f81-c24396a7684b,46b282af-eb4d-446e-a7c0-d63ddc24de0f,84431141-77db-42af-bebf-ddff59846850,8aa79602-992e-4858-905f-71dcdb56c6a2,527c81a1-1243-4a86-bc96-576a588d4045,ad367f05-dac1-4a08-acc5-835052b8357c,6e117729-5d24-40e3-a0f6-2422c195a755,e5f406d0-0104-4562-9099-8358cac4adc2,ea76e41a-68e8-4ffd-b500-bdc58d918d76,7de3499d-998e-4879-ba12-632eab3582ad,9b7bfc6a-d2fc-4a2d-8e19-199582fad4e5,08e44c33-d446-471a-b45f-6cec5c0fc53f,e7971fce-970b-4a37-9295-96c49dfe4497">
                        </bsk-gallery>
                    </div>
                </div>
            </section>
            <div class="container-xxl">
                <h3 class="fs-6 fw-normal my-3 text-muted text-center text-lg-start">Full Width</h3>
            </div>
            <section class="ucd-hero container-fluid px-0 px-lg-8 py-4">
                <div class="row">
                    <div class="col-12">
                        <bsk-gallery is="full-width"
                            manufacturer="SEAT"
                            model="IBIZA"
                            version="Sport"
                            mileage="12,333"
                            has-video="true"
                            images="fbe73d57-63b1-450b-87f1-88d1ef879908,371d1eb7-e92d-4acd-b9e2-e9b9d4923439,66702a92-fc5d-4af9-9284-f16b757f3df8,f1df53b2-1147-4c16-bbb4-3cf2a833583a,ba642185-eff7-487b-a092-6bc65f4c8fb9,3240b912-9fcd-425c-9869-3878a4c4d280,1faaa042-33ec-451e-985b-db670a704f14,b025ce5d-f135-44b6-877f-06f984498f6a,994c023b-6515-456e-93f7-8ea341cee3da,76500894-ac5f-4e81-8a01-413ca92643bd,277d09ad-9b24-4fcb-b49e-e2b200a0e51c,d0118adb-0ad5-42c1-8262-5b0bba76adb8,cc14599d-f4c3-4112-9997-0a602c5e328e,65d73e76-e89b-4b10-bc47-12f8c64537c2,0f7ea08a-04f1-4689-8a20-75a12b9e9223,6c370740-d120-4518-b557-0400f0d01bf3,b2e20339-83b7-4fdf-a75b-08f799c6742c,d88c374b-15c6-4fba-8624-f4a79c58b88b,bf02b684-8c4c-45ee-a9ff-3415d5cf2b5d,3989f86a-ac85-4c46-b725-54aa47182aa0,983d0f6f-f43a-4099-be84-b41335b33868,f6fecfcf-69ea-4006-b1ed-d1cde519b69e,d33eb065-3086-45d4-9fcb-a73802c2be1e,7348a718-8e10-4091-94d8-5fb2a5c2894b,cc7de382-32d1-4329-997c-08066622f199,45fe2211-d7b1-476c-a7dd-42c4a575d2e1,835b4364-5103-4f90-a655-95ba3c4a369e,5c3964c9-eb8e-4582-bc90-d4ae56b12d3e,185e8128-b54a-47ce-b62a-58352d336e72,8cd12115-1a13-41ba-9be0-1079d4222dce,181f7c42-1efe-48a6-80a3-fd293139e0cd,28ed77c8-597f-4901-8f81-c24396a7684b,46b282af-eb4d-446e-a7c0-d63ddc24de0f,84431141-77db-42af-bebf-ddff59846850,8aa79602-992e-4858-905f-71dcdb56c6a2,527c81a1-1243-4a86-bc96-576a588d4045,ad367f05-dac1-4a08-acc5-835052b8357c,6e117729-5d24-40e3-a0f6-2422c195a755,e5f406d0-0104-4562-9099-8358cac4adc2,ea76e41a-68e8-4ffd-b500-bdc58d918d76,7de3499d-998e-4879-ba12-632eab3582ad,9b7bfc6a-d2fc-4a2d-8e19-199582fad4e5,08e44c33-d446-471a-b45f-6cec5c0fc53f,e7971fce-970b-4a37-9295-96c49dfe4497">
                        </bsk-gallery>
                    </div>
                </div>
            </section>
        </main>
        <!--#include file="/inc/components/footer.aspx" -->
    </form>
    <!--#include file="/inc/foot/foot.aspx" -->
</body>

</html>