function ajax_Submit
    (
    Controller = "", Action = "",
    FormObj = {},
    ModalId = "",
    SpinId = "",
    Redirect = false,
    RedirectTo = '/Home/Index',
    SuccessMessage = "تم التسجيل بنجاح ",
    ErrorMassage = "عفوا, لم نتمكن من تسجيل طلبك , برجاء اعادة المحاولة فى وقت لاحق !!",
    IsHasAlert = true,
    IsHideModal = false
    ) {
    if (SpinId != "") {
        $('#' + SpinId).show();
    }
    $.ajax({
        type: 'POST',
        url: "/" + Controller + "/" + Action,
        data: JSON.stringify(FormObj),
        contentType: "application/json",
        success: function (response) {
            //      debugger;
            var responseStatus = response.status;

            if (responseStatus == "NotAuthenticated") {
                bootbox.alert("You should login first .. يجب تسجيل الدخول أولا", function () {
                    $('#myModal').modal('show');
                    $("#spin_id").hide();
                    $("#myModal").on('shown', function () {
                        $("#spin_id").hide();
                        //$("forgotPasswordDiv").hide();
                    });
                })
            }

            else if (responseStatus != 'failure') {


                //    debugger;
                if (Redirect == true) {
                    //   debugger;

                    if (IsHasAlert) {
                        bootbox.alert(SuccessMessage, function () {
                            window.location.href = RedirectTo;
                        });
                    }
                    else {
                        if (RedirectTo == "") {
                            RedirectTo = '/Home/Index'
                        }
                        window.location.href = RedirectTo;
                    }
                }
                else if (!Redirect && IsHasAlert) {
                    //    debugger;
                    bootbox.alert(SuccessMessage);
                }
                else {
                    //   debugger;
                    if (IsHideModal) {
                        var modal_id = "#" + ModalId
                        $(modal_id).modal('toggle');
                        var errorMessage = ErrorMassage;
                        bootbox.alert(errorMessage);
                    }
                    else if (Redirect == true) {
                        //     debugger;
                        bootbox.alert(ErrorMassage, function () {
                            window.location.href = RedirectTo;
                        });
                    }
                    else {
                        //   debugger;
                        bootbox.alert(ErrorMassage);
                    }
                }
            }
        }
        ,
        error: function () {
            debugger;
            if (IsHideModal) {
                var modal_id = "#" + ModalId
                $(modal_id).modal('hide');
            }
            bootbox.alert(ErrorMassage);
        }
        , complete: function () {
            if (SpinId != "") {
                $('#' + SpinId).hide();
            }
            if (ModalId != "") {
                var modal_id = "#" + ModalId
                $(modal_id).modal('hide')
            }
        }
    });
}

