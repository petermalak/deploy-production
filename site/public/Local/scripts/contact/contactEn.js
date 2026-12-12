$(document).ready(function () {
    debugger
    $("#form_submitBtn").click(function () {
        debugger
        var formObj =
        {
            "FullName": $("#form_name").val(),
            "Email": $("#form_email").val(),
            "Subject": $("#form_subject").val(),
            "Phone": $("#form_phone").val(),
            "Message": $("#form_message").val(),
        }

        var checkCurrentFormValidation = $(this).closest("form").valid();

        if (checkCurrentFormValidation) {
            ajax_Submit("Contact", "Contact", formObj, "", "contact_spinner", true, "/Home/IndexEn"
                , "Your request has been sent successfully, and the site administration will reply you soon", "Sorry, we were unable to send your message, please try again later", true, false)
        }
        else {
            bootbox.alert("Please enter the required data !!")
        }
    })
})