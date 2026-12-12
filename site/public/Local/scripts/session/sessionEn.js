$(document).ready(function () {

    $('#StartTime').timepicker({
        timeFormat: 'h:mm p',
        interval: 60,
        minTime: '9:00AM',
        maxTime: '1:00PM',
        //defaultTime: '11',
        //startTime: '10:00',
        dynamic: false,
        dropdown: true,
        scrollbar: true
    });

    ///////// Day Month Year Dropdowns////////
    const monthNames = ["January", "February", "March", "April", "May", "June",
        "July", "August", "September", "October", "November", "December"
    ];
    var qntYears = 1;
    var selectYear = $("#year");
    var selectMonth = $("#month");
    var selectDay = $("#day");
    var currentYear = new Date().getFullYear();
    $("#displayedYear").val(currentYear);

    for (var y = currentYear; y <= currentYear + qntYears; y++) {
        //let date = new Date(currentYear)
        var yearElem = document.createElement("option");
        yearElem.value = y;
        yearElem.textContent = y;
        selectYear.append(yearElem);
        //currentYear++;
    }

    for (var m = 0; m < 12; m++) {
        let monthNum = new Date(2018, m).getMonth()
        let month = monthNames[monthNum];
        var monthElem = document.createElement("option");
        monthElem.value = monthNum;
        monthElem.textContent = month;
        selectMonth.append(monthElem);
    }

    var d = new Date();
    var month = d.getMonth();
    var year = d.getFullYear();
    var day = d.getDate();

    selectYear.val(year);
    selectYear.on("change", AdjustDays);
    selectMonth.val(month);
    selectMonth.on("change", AdjustDays);

    AdjustDays();
    selectDay.val(day)

    function AdjustDays() {
        //  debugger;
        var year = selectYear.val();
        var month = parseInt(selectMonth.val()) + 1;
        selectDay.empty();
        //var chosenMonth = parseInt(selectMonth.val());
        var monthString = month.toString();
        if (month < 10) {
            monthString = ("0" + month).toString();
        }

        //get the last day, so the number of days in that month
        var days = new Date(year, month, 0).getDate();

        //lets create the days of that month
        for (var d = 1; d <= days; d++) {
            var dString = d.toString();
            if (d < 10) {
                dString = ("0" + d).toString();
            }

            var dateString = year + "-" + monthString + "-" + dString;
            var dateParts = dateString.split('-');
            var mydate = new Date(dateParts[0], dateParts[1] - 1, dateParts[2]);

            var options = { weekday: 'long' };
            var dayOfWeek = (new Intl.DateTimeFormat('en-US', options).format(mydate));
            if (dayOfWeek == "Friday" || dayOfWeek == "Sunday") {
                //  debugger;
                continue;
            }
            var dayElem = document.createElement("option");
            dayElem.value = d;
            dayElem.textContent = d;
            selectDay.append(dayElem);
        }
    }
    ///////// end Day Month Year Dropdowns////////

    $("#sessionFormBtn").click(function () {
        debugger;

        var rfObj = {
            Day: $("#day option:selected").val(),
            Month: (Number($("#month option:selected").val()) + 1).toString(),
            Year: $("#year option:selected").val(),
            StartTime: $("#StartTime").val(),
            ContactName: $("#ContactName").val(),
            ContactNumber: $("#ContactNumber").val(),
            FirstName: $("#FirstName").val(),
            LastName: $("#LastName").vale(),
            BirthDate: $("#BirthDate").val(),
            //ContactEmail: $("#ContactEmail").val(),         
            ParentToAdminNote: $("#ParentToAdminNote").val()
        }
        var successMessage = "Your request has been registered successfully, and the site administration will respond to you as soon as possible";
        var failureMessage = "Sorry, we were unable to send your request, please try again later"

        var dateString = rfObj['Year'] + "-" + rfObj['Month'] + "-" + rfObj['Day'];
        var dateParts = dateString.split('-');
        var mydate = new Date(dateParts[0], dateParts[1] - 1, dateParts[2]);
        if (mydate >= new Date().setHours(0, 0, 0, 0)) {
            if ($(this).closest("form").valid()) {
                ajax_Submit("Session", "SessionRequest", rfObj, "", "spin_id", true, '/Home/IndexEn', successMessage, failureMessage);
            }
        }
        else {
            bootbox.alert("Sorry, it is not possible to choose an appointment with an old date");
        }
    })
})
