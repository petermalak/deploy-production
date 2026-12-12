function toArabic() {
    //debugger;
    var currentUrl = window.location.href;
    createEditCookie("lang", "Ar", 1000);
    window.location.href = currentUrl.replace("En", "");
}

function toEnglish() {
    //debugger;
    var currentUrl = window.location.href;
    createEditCookie("lang", "En", 1000);
    var urlControllerAction = window.location.pathname.split("/");
    var actionName = urlControllerAction[2];
    if (actionName == "") {
        window.location.href = currentUrl + "Home" + "/Index" + "En";
    }
    else {
        window.location.href = currentUrl.replace(actionName, actionName + "En");
    }
}

function alertCookiesDisabled() {
    bootbox.alert({
        //size: "small",
        message: "This site uses cookies, please enable cookies from your browser",
        callback: function () {
            if (!isCookiesEnabled()) {
                bootbox.alert({
                    //size: "small",
                    message: "This site uses cookies, please enable cookies from your browser",
                    callback: function () {
                        if (!isCookiesEnabled()) {
                            console.log("cookies disabled");
                            //alertCookiesDisabled();
                        }
                        else {
                            console.log("cookies enabled");
                        }
                    }
                })
            }
        }
    })
}

$(document).ready(function () {


    //var my_awesome_script = document.createElement('script');

    //my_awesome_script.setAttribute('src', 'http://example.com/site.js');

    //document.head.appendChild(my_awesome_script);

    //debugger;
    //var x = getCookie("lang");
    console.log(getCookie("lang"))

    if (!isCookiesEnabled()) {
        debugger;
        alertCookiesDisabled();
    }
    else {
        console.log("cookies enabled");
    }

    var currentUrl = window.location.href;
    var pathname = window.location.pathname;
    //var urlControllerAction = pathname.split("/");
    //var actionName = urlControllerAction[1];
    if (readCookie("lang") == "En") {
        if (pathname == "/" || pathname == "/Home/Index") {
            window.location.href = currentUrl + "Home" + "/Index" + "En";
        }
    }
    else if (pathname == "/Home/Index" && readCookie("lang") == "En") {
        window.location.href = "/Home/IndexEn"
    }
    else if
    (pathname == "/Home/IndexEn" && readCookie("lang") == "Ar") {
        window.location.href = "/Home/Index"
    }


})







