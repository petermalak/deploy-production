function goToForgotPassword() {
    debugger;

    LoginObj = {
        Username: $("#username").val(),
        Password: $("#password").val(),
        RememberMe: true,
        IsAdminSite: false
    }
    var email = $("#username").val();
    debugger;
    $.ajax({
        type: 'GET',
        url: "/Membership/IsExistingEmail/" + email,
        contentType: "application/json",
        success: function (response) {
            debugger;
            var responseStatus = response.exists;
            //$("#myModal").modal('toggle');
            if (responseStatus == true) {
                $("#spin_id").show();
                debugger;
                $.ajax({
                    type: 'POST',
                    url: "/Security/ForgotPasswordMail",
                    data: JSON.stringify(LoginObj),
                    contentType: "application/json",

                    success: function (response) {
                        debugger;
                        if (response.status === 'success') {
                            $('#myModal').modal('hide');
                            bootbox.alert('برجاء ادخل كلمة السر الجديدة و الكود الذى تم ارساله لبريدك الالكترونى',
                                function () {
                                    $("#resetPassModal").modal("show");
                                    $("#spin_id").hide();
                                    $("#resetPassModal").on('shown', function () {
                                        $("#spin_id").hide();
                                    });
                                });
                        } else {
                            bootbox.alert('عفوا هناك خطأ , برجاء اعادة المحولة فى وقت لاحق !!');
                        }
                    },
                    error: function () {
                        debugger;
                        bootbox.alert('عفوا هناك خطأ , برجاء اعادة المحاولة فى وقت لاحق !!');
                    },
                    complete: function () {
                        $("#spin_id").hide();
                    },
                })
            }
        },
        error: function () {
            debugger;
            bootbox.alert('عفوا هناك خطأ أدخل البريد الإلكترونى أولا و رجاء اعادة المحولة مجددا !!');
        }
    });
}

function redirectToHomePage() {
    debugger;
    if (readCookie("lang") == "En") {
        window.location.href = '/Home/indexEn';
    }
    else {
        window.location.href = '/Home/index';
    }
}

function logoutFunc() {
    debugger;
    $.ajax({
        type: 'POST',
        url: "/Security/Logout",

        success: function () {
            redirectToHomePage();
        },
        error: function () {
            alert("failure")
            bootbox.alert('عفوا هناك خطأ فى اسم المستخدم أو كلمة السر !!');
        },
    })
}

function resetPassFunc() {
    debugger;
    resetObj = {
        Username: $("#emailReset").val(),
        Password: $("#newPasswordReset").val(),
        ResetCode: $("#resetCode").val(),
        RememberMe: true,
        IsAdminSite: false
    }

    if ($("#resetPassForm").valid()) {

        $.ajax({
            type: 'POST',
            url: "/Security/ResetPassword",
            data: JSON.stringify(resetObj),
            contentType: "application/json",

            success: function (response) {
                debugger;
                if (response.status === 'success') {
                    $('#resetPassModal').modal('hide');
                    bootbox.alert('تم تعديل كلمة المرور بنجاح', function () {
                        $('#myModal').modal('show');
                        $("#spin_id").hide();
                        $("#myModal").on('shown', function () {
                            $("#spin_id").hide();
                        });
                    });
                } else {
                    bootbox.alert('عفوا, لم نتمكن من تعديل كلمة السر !!');
                }
            },
            error: function () {
                bootbox.alert('عفوا, لم نتمكن من تعديل كلمة السر !!');
            },
            complete: function () {
                $("#spin_id").hide();
            },
        })
    }
}


function loginFunc(){
    $("#spin_id").show();

    LoginObj = {
        UserName: $("#username").val(),
        Password: $("#password").val(),
        RememberMe: true,
        IsAdminSite: false
    }

    $.ajax({
        type: 'POST',
        url: "/Security/Login",
        data: JSON.stringify(LoginObj),
        contentType: "application/json",

        success: function (response) {
            if (response.status === 'success') {
                $('#myModal').modal('hide');
                window.location.reload();
            } else {
                bootbox.alert('عفوا هناك خطأ فى اسم المستخدم أو كلمة السر 1 !!');
            }
        },
        error: function () {
            bootbox.alert('عفوا هناك خطأ فى اسم المستخدم أو كلمة السر 1 !!');
        },
        complete: function () {
            $("#spin_id").hide();
        },
    })
}

$("#loginBtn").click(function () {
    loginFunc();   
})

$("#OpenModalBtn").click(function () {
    $('#myModal').modal('show');
    $("#spin_id").hide();
    $("#myModal").on('shown', function () {
        $("#spin_id").hide();
    });
})

$.validator.addMethod("pwcheck", function (value) {
    return /^[A-Za-z0-9\d=!\-@._*]*$/.test(value) // consists of only these
        && /[a-z]/.test(value) // has a lowercase letter
        && /\d/.test(value) // has a digit
}, "  يجب أن تحتوى كلمة المرور على حرف صغير وحرف كبير ورقم  ");


$("#resetPassForm").validate({

    rules: {
        newPasswordReset:
        {
            required: true, minlength: 6,
            pwcheck: true
        },
        confirmPasswordReset: {
            equalTo: "#newPasswordReset"
        }
    }
});












