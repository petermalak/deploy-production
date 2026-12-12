
(function (factory) {
    if (typeof define === "function" && define.amd) {
        define(["jquery", "../jquery.validate"], factory);
    } else if (typeof module === "object" && module.exports) {
        module.exports = factory(require("jquery"));
    } else {
        factory(jQuery);
    }
}


    
    (function ($) {
        //debugger;
        var lang = readCookie("lang");
        /*
         * Translated default messages for the jQuery validation plugin.
         * Locale: AR (Arabic; العربية)
         */
        if (lang == 'Ar') {
          //  debugger;
        $.extend($.validator.messages, {
            required: "required - هذه الخانة إلزامية",
            remote: "يرجى تصحيح القيمة المدخلة للمتابعة",
            email: "رجاء إدخال عنوان بريد إلكتروني صحيح",
            url: "رجاء إدخال عنوان موقع إلكتروني صحيح",
            date: "رجاء إدخال تاريخ صحيح",
            dateISO: "رجاء إدخال تاريخ صحيح (ISO)",
            number: "رجاء إدخال عدد بطريقة صحيحة",
            digits: "رجاء إدخال أرقام فقط",
            creditcard: "رجاء إدخال رقم بطاقة ائتمان صحيح",
            equalTo: "رجاء تكرار القيمة المدخلة سابقا",
            extension: "رجاء إدخال ملف من نوع مناسب",
            maxlength: $.validator.format("الحد الأقصى لعدد العناصر المدخلة هو {0}"),
            minlength: $.validator.format("الحد الأدنى لعدد العناصر المدخلة هو {0}"),
            rangelength: $.validator.format("عدد العناصر المدخلة يجب أن يكون بين {0} و {1}"),
            range: $.validator.format("رجاء إدخال عدد قيمته بين {0} و {1}"),
            max: $.validator.format("رجاء إدخال عدد أقل من أو يساوي {0}"),
            min: $.validator.format("رجاء إدخال عدد أكبر من أو يساوي {0}")
        });
        return $;
    }}
    ));

