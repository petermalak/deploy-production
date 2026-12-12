$(document).ready(function () {
    //  debugger;
    $("#spin_id").hide();
    $("#materialsOpen").click(function () {
        $('#materialsModal').modal('show');
    })


    $("#registerBtn").click(function () {
        debugger;

        var CourseId = $("#CourseId").val();
        var successMessage = "تم تسجيل طلب الاشتراك فى التدريب بنجاح و سوف يقوم مسئول الموقع بالرد عليك فى أقرب وقت";
        var errorMessage = "عفوا, لا يمكن تسجيل اشتراكك فى التدريب, يرجى اعادة المحاولة فى وقت لاحق";
        //var obj = { "CourseId": CourseId };
        bootbox.confirm({
            //size: "small",
            message: "هل أنت متأكد أنك تريد الاشتراك فى التدريب ؟",
            callback: function (result) {
                if (result) {
                    $("#spin_id").show();
                    ajax_Submit("Course", "Register", CourseId, "", "spin_id", true, "/Course/GetCoursesList", successMessage, errorMessage, true, false);
                }
            }
        })
    })
})


