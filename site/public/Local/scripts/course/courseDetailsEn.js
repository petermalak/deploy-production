$(document).ready(function () {
    //  debugger;



    $("#materialsOpen").click(function () {
        $('#materialsModal').modal('show');
    })

    $("#registerBtn").click(function () {
        debugger;
        var CourseId = $("#CourseId").val();
        var successMessage = " Your training application has been successfully registered and the webmaster will reply to you soon ";
        var errorMessage = "Sorry, you cannot register for the training, please try again later"
        bootbox.confirm({
            //size: "small",
            message: " ? Are you sure you want to attend this course ",
            callback: function (result) {
                if (result) {
                    $("#spin_id").show();
                    ajax_Submit("Course", "Register", CourseId, "", "spin_id", true, "/Course/GetCoursesListEn", successMessage, errorMessage, true, false);
                    // alert("Submitted successfully");
                }
                else {
                }
            }
        })
    })
})