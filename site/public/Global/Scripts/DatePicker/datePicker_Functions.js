


function datePicker_Display_Ar_InitialDate(DatePickerField_id = "") {
    var datePickerField_id = '#' + DatePickerField_id;

    $(datePickerField_id).datepicker({


        defaultDate: "22-02-1999",
        // Arabic Properties
        closeText: 'إغلاق',
        prevText: '&#x3C السابق',
        nextText: 'التالي&#x3E',
        currentText: 'اليوم',
        monthNames: ['يناير', 'فبراير', 'مارس', 'ابريل', 'مايو', 'يونيو',
            'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'],
        monthNamesShort: ['يناير', 'فبراير', 'مارس', 'ابريل', 'مايو', 'يونيو',
            'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'],
        dayNames: ['الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'],
        dayNamesShort: ['الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'],
        dayNamesMin: ['ح', 'ن', 'ث', 'ر', 'خ', 'ج', 'س'],
        weekHeader: 'أسبوع',
        firstDay: 6,
        isRTL: true,

        //General Properties
        autoclose: true,
        changeYear: true,
        changeMonth: true,
        dateFormat: "dd/mm/yy",
        altFormat: "ddmmyy",
        altField: "#alt-date",

    })
}

function datePicker_Display_En_InitialDate(DatePickerField_id = "") {
    var datePickerField_id = '#' + DatePickerField_id;

    $(datePickerField_id).datepicker({


        defaultDate: "22-02-1999",

        //General Properties
        autoclose: true,
        changeYear: true,
        changeMonth: true,
        dateFormat: "dd/mm/yy",
        altFormat: "ddmmyy",
        altField: "#alt-date",

    })
}

function datePicker_Display_Ar(DatePickerField_id = "") {
    //debugger;
    var datePickerField_id = '#' + DatePickerField_id;

    $(datePickerField_id).datepicker({

        // Arabic Properties
        closeText: 'إغلاق',
        prevText: '&#x3C السابق',
        nextText: 'التالي&#x3E',
        currentText: 'اليوم',
        monthNames: ['يناير', 'فبراير', 'مارس', 'ابريل', 'مايو', 'يونيو',
            'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'],
        monthNamesShort: ['يناير', 'فبراير', 'مارس', 'ابريل', 'مايو', 'يونيو',
            'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'],
        dayNames: ['الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'],
        dayNamesShort: ['الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'],
        dayNamesMin: ['ح', 'ن', 'ث', 'ر', 'خ', 'ج', 'س'],
        weekHeader: 'أسبوع',
        firstDay: 6,
        isRTL: true,

        //General Properties
        autoclose: true,
        changeYear: true,
        changeMonth: true,
        dateFormat: "dd/mm/yy",
        altFormat: "ddmmyy",
        altField: "#alt-date",

    })
}

function datePicker_Display_En(DatePickerField_id = "") {
    var datePickerField_id = '#' + DatePickerField_id;

    $(datePickerField_id).datepicker({

        //General Properties
        autoclose: true,
        changeYear: true,
        changeMonth: true,
        dateFormat: "dd/mm/yy",
        altFormat: "ddmmyy",
        altField: "#alt-date",

    })
}