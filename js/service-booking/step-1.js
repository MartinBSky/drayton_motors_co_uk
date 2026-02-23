// page init functions
$(document).ready(function () {
    // set custom 'required' message
    $.validator.messages.required = '<div class="alert alert-danger" role="alert"><span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span><span class="visually-hidden">Error:</span> Please fill in this field</div>';
    // add a custom validation method for the dealer dropdown
    $.validator.addMethod('validateDealerSelect',
    function (value, element) {
        if (value == "-1")
            return false;
        else
            return true;
    },
    '<div class="alert alert-danger" role="alert"><span class="glyphicon glyphicon-exclamation-sign" aria-hidden="true"></span><span class="visually-hidden">Error:</span> Please select a dealership</div>');

    // initialise validation
    $('#form1').validate({
        rules: {
            dealerid: {
                validateDealerSelect: true
            }
        }
    });
})

// determines if the page is valid
function isFormValid() {
    return $('#form1').valid();
}

