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
            ajax_Submit("Contact", "Contact", formObj, "", "contact_spinner", true, "/Home/Index"
                , "تم ارسال طلبك بنجاح و سوف تقوم ادارة الموقع بالرد عليك فى أقرب", "عفوا, لم نتمكن من ارسال رسالتك, برجاء اعادة المحاولة فى وقت لاحق", true, false)
        }
        else {
            bootbox.alert("برجاء ادخال البيانات المطلوبة !!")
        }
    })
})