var take = 0;

function loadMore() {
    debugger;
    take += 10;
    getArticleContentAr();
}

$(document).ready(() => {
    debugger;
    take = 5;
    getArticleContentAr();
})

function getArticleContentAr() {
    let articleId = $("#articleId").val();
    $("#articleDescAr").load('/Article/_GetArticleContentAr' + '/' + articleId + '/' + take);
}




