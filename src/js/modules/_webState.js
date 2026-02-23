export function initState() {
  // If scroll AND location cookie is set, and the location is the same
  //scroll to the position saved in the scroll cookie
  if ($.cookie("scroll") !== null && $.cookie("location") !== null
    && $.cookie("location") == $(location).attr("href")) {
    $(document).scrollTop($.cookie("scroll"));
  }

  // Remember window scroll position for cog forms dropdowns on postback
  $("#Enquiry_Type_Enquiry_Type, #Dealership_Dealership").on("click", function () {
    // Set a cookie that holds the scroll position.
    $.cookie("scroll", $(document).scrollTop());
    // set a cookie that holds the current location.
    $.cookie("location", $(location).attr("href"));
  })

  // Remember state of cash/monthly price toggle
  $("#payment-type li a").on("click", function () {
    $("#payment-type select:hidden").val("-1");
    var paymentTypeTab = $("#payment-type").tabs("option", "active");
    $.cookie("paymentTypeTab", paymentTypeTab, { path: "/" });
  });
  if ($.cookie("paymentTypeTab")) {
    $("#payment-type").tabs("option", "active", $.cookie("paymentTypeTab"));
  }

  // Remember window scroll position when finance is updated
  $("#COGWebzationSubmit_V1_WZButton, #COGCodeWeaverSubmit_V1_CWButton").on("click", function () {
    $.cookie("window", $(window).scrollTop(), { path: "/" });
  });
  if ($.cookie("window") && $.cookie("window") > 0) {
    $("html,body").scrollTop($.cookie("window"));
    $.removeCookie("window", { path: '/' });
  }

  // Reload page on dropdown change
  $(".js-dd-reload-on-change").on("change", function () {
    var self = $(this);
    window.location.href = self.val();
  })
}
