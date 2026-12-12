$(document).ready(function () {
    var lang = readCookie("lang");
    var passwordErrorMessage = '';
    var redirectPath = '';
    var emailDuplicationMessage = '';
    var successMessage = '';
    var failureMessage = '';

    switch (lang) {
        case 'En': {
            passwordErrorMessage = " Password must contain: Numbers, Small letters and Capital letters ";
            redirectPath = '/Home/IndexEn';
            emailDuplicationMessage = 'Sorry, this email is already registered !!';
            successMessage = 'Registration succeeded';
            failureMessage = 'Sorry, registration failed, please try again later !!';
            break;
        }
        case 'Ar': {
            passwordErrorMessage = "  يجب أن تحتوي كلمة المرور على: الأرقام والحروف الصغيرة والأحرف الكبيرة  ";
            redirectPath = '/Home/Index';
            emailDuplicationMessage = 'عفوا, هذا البريد الالكترونى مسجل مسبقا !!';
            successMessage = 'تم التسجيل بنجاح';
            failureMessage = 'عفوا, لم نتمكن من تسجيل بياناتك, من فضلك أعد المحاولة فى وقت لاحق !!';
            break;
        }
    }

    $("#submitBtnId").click(function () {
        debugger;
        if ($(this).closest("form").valid()) {

            $("#spin_id").show();
            var membershipType = $("#MembershipType option:selected").val();
            var parentIsHavingOtherFamilyDisabilities = $('input[name=ParentIsHavingOtherFamilyDisabilities]:checked').val();
            var specialistIsInFollowNews = $('input[name=SpecialistIsInFollowNews]:checked').val();
            var traineeIsInFollowNews = $('input[name=TraineeIsInFollowNews]:checked').val();

            var rfObj = {
                MemberFirstName: $("#MemberFirstName").val(),
                MemberLastName: $("#MemberLastName").val(),
                //MemberEmail: $("#MemberEmail").val(),
                MemberEmail: $("#MemberEmail").val(),
                MemberInsertedPassword: $("#MemberInsertedPassword").val(),
                MemberConfirmedPassword: $("#MemberConfirmedPassword").val(),
                MembershipType: $("#MembershipType").val(),
                //MemberPhoneNum: $("#MemberPhoneNum").val(),
                //MemberWhatsappNum: $("#MemberWhatsappNum").val(),

                //ParentFullName: $("#ParentFullName").val(),
                //ParentQualifications: $("#ParentQualifications").val(),
                //ParentOccupation: $("#ParentOccupation").val(),
                //ParentRelationWithChild: $("#ParentRelationWithChild").val(),
                //ParentNumberOfFamilyMembers: $("#ParentNumberOfFamilyMembers").val(),
                //ParentSocialCondition: $('input[name=ParentSocialCondition]:checked').val(),
                //ParentIsHavingOtherFamilyDisabilities: ((parentIsHavingOtherFamilyDisabilities == "true") ? true : false),
                //ParentRelationWithOtherFamitlyDisabilities: $("#ParentRelationWithOtherFamitlyDisabilities").val(),
                //ParentSupportQuestions: $("#ParentSupportQuestions").val(),
                //ParentSubjectSuggestions: $("#ParentSubjectSuggestions").val(),
                //ParentHowknewAboutUs: $("#ParentHowknewAboutUs").val(),

                //ChildFirstName: $("#ChildFirstName").val(),
                //ChildLastName: $("#ChildLastName").val(),
                //ChildGender: $('input[name=ChildGender]:checked').val(),
                //ChildDisabilityType: $("#ChildDisabilityType").val(),

                TraineeFullName: $("#TraineeFullName").val(),
                TraineeGovernorate: $("#TraineeGovernorate").val(),
                TraineeWorkField: $("#TraineeWorkField").val(),
                TraineeQualifications: $("#TraineeQualifications").val(),
                TraineeOccupation: $("#TraineeOccupation").val(),
                TraineeIsInFollowNews: ((traineeIsInFollowNews == "true") ? true : false),
                TraineeHowknewAboutUs: $("#TraineeHowknewAboutUs").val(),

                SpecialistFullName: $("#SpecialistFullName").val(),
                SpecialistGovernorate: $("#SpecialistGovernorate").val(),
                SpecialistWorkField: $("#SpecialistWorkField").val(),
                SpecialistQualifications: $("#SpecialistQualifications").val(),
                SpecialistOccupation: $("#SpecialistOccupation").val(),
                SpecialistIsInFollowNews: ((specialistIsInFollowNews == "true") ? true : false),
                SpecialistHowknewAboutUs: $("#SpecialistHowknewAboutUs").val(),
            };
            ajax_Submit("Membership", "Registration", rfObj, "", "spin_id", true, redirectPath, successMessage, failureMessage, true, false);
        }
    });

    $.validator.addMethod("pwcheck", function (value) {
        return /^[A-Za-z0-9\d=!\-@._*]*$/.test(value) // consists of only these
            && /[a-z]/.test(value) // has a lowercase letter
            && /\d/.test(value) // has a digit
    }, passwordErrorMessage);



    $("#Form1Id").validate({

        rules: {
            MemberInsertedPassword:
            {
                required: true, minlength: 6,
                pwcheck: true
            },
            MemberConfirmedPassword: {
                equalTo: "#MemberInsertedPassword"
            }
        }
    });

    $(".prev").on("click", function () {
        if ($(".page.active").index() > 0) {
            $(".page.active").removeClass("active").prev().addClass("active");
        }
    });

    $(".next").on("click", function () {
        //debugger;
        var checkCurrentFormValidation = $(this).closest("form").valid();

        if (checkCurrentFormValidation) {
            $(".page.active").removeClass("active").next().addClass("active");

        }
    });

    $("#MembershipType").change(function () {
        // debugger;
        var selectedVal = $("#MembershipType option:selected").val();

        switch (selectedVal) {
            case ('Parent'):
                $('.Parent').show();
                $('.Specialist').hide();
                $('.Trainee').hide();
                break;
            case ('Specialist'):
                $('.Specialist').show();
                $('.Parent').hide();
                $('.Trainee').hide();
                break;
            case ('Trainee'):
                $('.Trainee').show();
                $('.Specialist').hide();
                $('.Parent').hide();
                break;
            default:
                $('.Parent').hide();
                $('.Specialist').hide();
                $('.Trainee').hide();
        }
    });

    $("#MemberEmail").blur(function () {
        //debugger;
        var email = $('#MemberEmail').val();

        $.ajax({
            type: 'GET',
            url: "/Membership/IsExistingEmail/" + email,
            contentType: "application/json",
            success: function (response) {
                let responseStatus = response.exists;
                if (responseStatus == true) {
                    bootbox.alert(emailDuplicationMessage, function () { $(".next").prop("disabled", true) });
                }
                else {
                    $(".next").prop("disabled", false);
                }
            }
        });
    });
})
