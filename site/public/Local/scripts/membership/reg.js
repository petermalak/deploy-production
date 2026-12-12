function validateAndSubmitRegistration() {
    // Get form values in object
    var rfObj = {
        MembershipType: $("#MembershipType").val(),
        MemberFirstName: $("#MemberFirstName").val(),
        MemberLastName: $("#MemberLastName").val(),
        MemberPhoneNum: $("#MemberPhoneNum").val(),
        MemberWhatsappNum: $("#MemberWhatsappNum").val(),
        MemberEmail: $("#MemberEmail").val(),
        MemberInsertedPassword: $("#MemberInsertedPassword").val(),
        MemberConfirmPassword: $("#MemberConfirmPassword").val(),
        BirthDate: $("#BirthDate").val()
    };

    // Validation checks
    const isValid = validateForm(
        rfObj.MembershipType,
        rfObj.MemberFirstName,
        rfObj.MemberLastName,
        rfObj.MemberPhoneNum,
        rfObj.MemberWhatsappNum,
        rfObj.MemberEmail,
        rfObj.MemberInsertedPassword,
        rfObj.MemberConfirmPassword,
        rfObj.BirthDate
    );

    if (isValid) {
        submitRegistration(rfObj);
    }
}

// Validation logic
function validateForm(membershipType, firstName, lastName, phoneNum, whatsappNum, email, password, confirmPassword, birthDate) {
    // Check if any required field is empty
    if (!membershipType || !firstName || !lastName || !phoneNum || !email || !password || !confirmPassword || !birthDate) {
        alert('من فضلك أدخل كافة البيانات المطلوبة');
        return false;
    }

    // Password and Confirm Password match validation
    if (password !== confirmPassword) {
        alert('كلمة المرور وتأكيد كلمة المرور غير متطابقين');
        return false;
    }

    // Email validation
    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailPattern.test(email)) {
        alert('من فضلك أدخل بريد إلكتروني صحيح');
        return false;
    }

    // Password validation (minimum 6 characters)
    if (password.length < 6) {
        alert('كلمة المرور يجب أن تكون 6 أحرف على الأقل');
        return false;
    }

    // Birth date validation (must be in the past)
    const birthDateObj = new Date(birthDate);
    const today = new Date();
    if (birthDateObj >= today) {
        alert('من فضلك أدخل تاريخ ميلاد صحيح');
        return false;
    }

    return true;
}

// Submit to C# controller
async function submitRegistration(data) {
    try {
        const response = await fetch('/Membership/Registration', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify(data)
        });

        if (response.ok) {
            const result = await response.json();
            console.log('Registration successful:', result);
            alert('تم تسجيل العضوية بنجاح. يمكنك الآن حجز جلسات لذويك أو أقربائك و غيرها من المميزات');
            window.location.href = '/Home/Index';
        } else {
            alert('خطأ فى إدخال البيانات من فضلك حاول مرة أخرى.');
        }
    } catch (error) {
        console.error('Error:', error);
        alert('خطأ فى إدخال البيانات من فضلك حاول مرة أخرى.');
    }
}