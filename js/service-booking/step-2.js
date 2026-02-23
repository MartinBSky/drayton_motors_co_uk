// page init functions
$(document).ready(function () {

    // post-request handler for ajax
    setupHandler();

    // setup date/time controls
    initDatePicker();

    // setup validation
    initValidators();
});

// sets up handler for actions on AJAX request
function setupHandler() {

    // init different handler for Edge
    if (window.navigator.userAgent.indexOf("Edge") > -1) {
        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(endRequestHandlerEdgeBrowser);
    }
    else {
        Sys.WebForms.PageRequestManager.getInstance().add_endRequest(endRequestHandler);
    }
}

// handler for refresh after AJAX request
function endRequestHandler(sender, args) {

    $(document).ready(function () {

        // set style on selected service options
        $('a[selected=true]').addClass('selected');

        // capture validation state
        $('#optionSelected').val($('a[selected=true]').length > 0);

        // setup date/time controls
        initDatePicker();

        // setup validation
        initValidators();
    });
}

function endRequestHandlerEdgeBrowser(sender, args) {

    $(document).ready(function () {

        // capture validation state
        var selected = document.querySelector("#up1").querySelectorAll("a[selected=true]");

        // set style on selected service options
        for (var i = 0; i < selected.length; i++) {
            selected[i].classList.add('selected');
        }

        // set validation state in hidden field
        $('#optionSelected').val(selected.length > 0);

        // setup date/time controls
        initDatePicker();

        // setup validation
        initValidators();

    });
}

// determines if the page is valid
function isFormValid() {
    return $('#form1').valid();
}

// initialises the date picker control
function initDatePicker() {
    $('#preferredDate').datetimepicker({
		icons: 
        {
          up: "icon icon-angle-up2",
          down: "icon icon-angle-down2",
          next: 'icon icon-angle-right2',
          previous: 'icon icon-angle-left2'
        },
        locale: 'en-GB',
        format: bssbDateFormat,
        minDate: bssbStartDate,
        daysOfWeekDisabled: bssbDisabledDays,
        disabledDates: bssbDisabledDates
		
    });

    // set the date
    var preferredDate = $('#preferredDate').attr('value');
    if (preferredDate == null) {
        preferredDate = $('#preferredDate').val();
    }
    if (preferredDate != null && preferredDate != '') {
        $('#preferredDate').data('DateTimePicker').date(preferredDate);
    }

    // setup the time dropdown when the selected date changes
    $('#preferredDate').on('dp.change', function (e) {
        $('#preferredDate').change();
    });
}

// initialises validation
function initValidators() {

    // set custom 'required' message
    $.validator.messages.required = '<div class="alert alert-danger" role="alert"><span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span><span class="visually-hidden">Error:</span> Please fill in this field</div>';

    // add a custom validation method for the time dropdown
    $.validator.addMethod('validateTimeSelect',
        function (value, element) {
            return (value != '0001-01-01 00:00');
        },
        '<div class="alert alert-danger" role="alert"><span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span><span class="visually-hidden">Error:</span> Please select your preferred time</div>');

    // add a custom validation method for the service options
    $.validator.addMethod('validateServiceOptions',
        function (value, element) {
            return ($(element).val() == 'true');
        },
        '<div class="alert alert-danger" role="alert"><span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span><span class="visually-hidden">Error:</span> Please select at least one service option</div>');

    // initialise validation
    $('#form1').validate({
        ignore: '', // allows validation of hidden fields
        rules: {
            preferredTime: {
                validateTimeSelect: true
            },
            optionSelected: {
                validateServiceOptions: true
            }
        }
    });
}