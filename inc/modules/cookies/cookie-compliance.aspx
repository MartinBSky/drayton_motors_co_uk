<% If CollectVisitorsCookieConsent.Active Then %>
<section class="cookie-notice" id="cookie-popin">
  <div class="container">

    <div class="cookie-notice__content">

      <h2 class="cookie-notice__title">Cookies</h2>
      <p class="cookie-notice__disclaimer">This site uses cookies to ensure you have the best online experience. By accepting you are agreeing to our recommended use of these cookies. You can <a href="/cookies/preferences/">change your cookie preferences</a> or <a href="/cookies/">learn more about the cookies we use</a>.</p>
      
      <div class="cookie-notice__ctas">
        <button type="button" class="btn btn-primary cookie-notice__close">Accept and close</button>
      </div>

    </div>

  </div>
</section>
<% End If %>

<% If PermanentCookieNotice.Active Then %>

  <% If CollectVisitorsCookieConsent.Active Then %>

  <button type="button" class="btn btn-primary cookie-modal-button" data-toggle="modal" data-target="#cookie-modal" title="Our use of cookies"><span class="icon icon-cookie-bite1"></span></button>

  <!-- start: Cookie Modal -->
  <div class="modal cookie-modal fade" id="cookie-modal" tabindex="-1" role="dialog" aria-labelledby="cookie-modal-label" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="cookie-modal-label">Our use of cookies</h5>
          <button type="button" class="btn-cloase cookie-modal__close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>
        <div class="modal-body">
          <p><%=CookieNoticeText.Text%></p>
          <p>For more detailed information about the cookies we use, see our <a href="/cookies/">Cookies page</a></p>

          <% If AllowVisitorsToDisableNonEssentialCookies.Active Then %>
            <div class="row">

              <!-- start: essential cookies -->
              <div class="col-12 col-lg-6">
                <div class="cookie-option">
                  <h5>Essential cookies</h5>
                  <p><%=EssentialCookieText.Text%></p>
                  <p class="alert alert-success">Essential cookies are enabled.</p>
                </div>
              </div>
              <!-- end: essential cookies -->

              <!-- start: non-essential cookies -->
              <div class="col-12 col-lg-6">
                <div class="cookie-option">
                  <h5>Non-essential cookies</h5>
                  <p><%=NonEssentialCookieText.Text%></p>
                  <div class="custom-control custom-switch">
                    <input class="custom-control-input non-essential-cookies-checkbox" id="non-essential-cookies-mod" type="checkbox" <% If NonEssentialCookies.Active Then %>checked <% End If %>/>
                    <label class="custom-control-label" for="non-essential-cookies-mod">Enable non-essential cookies</label>
                  </div>
                </div>
              </div>
              <!-- end: non-essential cookies -->

            </div>
          <% Else %>
            <div class="row">

              <!-- start: essential cookies -->
              <div class="col-12 col-lg-6">
                <div class="cookie-option">
                  <h3>Essential cookies</h3>
                  <p><%=EssentialCookieText.Text%></p>
                  <p class="alert alert-success">Essential cookies are enabled.</p>
                </div>
              </div>
              <!-- end: essential cookies -->

              <!-- start: non-essential cookies -->
              <div class="col-12 col-lg-6">
                <div class="cookie-option">
                  <h3>Non-essential cookies</h3>
                  <p><%=NonEssentialCookieText.Text%></p>
                  <p class="alert alert-success">Non-Essential cookies are enabled.</p>
                </div>
              </div>
              <!-- end: non-essential cookies -->

            </div>
          <% End If %>

        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-primary cookie-modal__close" data-dismiss="modal">Accept and close</button>
        </div>
      </div>
    </div>
  </div>
  <!-- end: Cookie Modal -->

  <% End If %>

<% End If %>