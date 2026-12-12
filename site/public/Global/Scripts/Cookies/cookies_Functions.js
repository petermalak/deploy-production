function createEditCookie(name, value, days) {
    if (days) {
        var date = new Date();
        date.setTime(date.getTime() + (days * 24 * 60 * 60 * 1000));
        var expires = "; expires=" + date.toGMTString();
    }
    else var expires = "";
    document.cookie = name + "=" + value + expires + "; path=/";
}

function readCookie(name) {
    var nameEQ = name + "=";
    var ca = document.cookie.split(';');
    for (var i = 0; i < ca.length; i++) {
        var c = ca[i];
        while (c.charAt(0) == ' ') c = c.substring(1, c.length);
        if (c.indexOf(nameEQ) == 0) return c.substring(nameEQ.length, c.length);
    }
    return null;
}



function eraseCookie(name) {
    createCookie(name, "", -1);
}


function isCookiesEnabled() {
    var isCookiesEnabled = (navigator.cookieEnabled) ? true : false;
    if (typeof navigator.cookieEnabled == "undefined" && !isCookiesEnabled) {
        document.cookie = "myTestCookie";
        isCookiesEnabled = (document.cookie.indexOf("myTestCookie") != -1) ? true : false;
    }
    return isCookiesEnabled;
}

function getCookie(name) {
    var value = "; " + document.cookie;
    var parts = value.split("; " + name + "=");
    if (parts.length == 2) return parts.pop().split(";").shift();
}

// Now, calling functions
//-----------------------//

//setCookie('ppkcookie', 'testcookie', 7);

//var x = getCookie('ppkcookie');
//if (x) {
//    [do something with x]
//}

//Sources:
   //stackoverflow.com/questions/14573223/set-cookie-and-get-cookie-with-javascript
   //quirksmode.org/js/cookies.html
