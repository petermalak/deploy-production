var take = 0;

function loadMore() {
    debugger;
    take += 10;
    getArticleContentEn();
}

$(document).ready(() => {
    debugger;
    take = 5;
    getArticleContentEn();
})

function getArticleContentEn() {
    let articleId = $("#articleId").val();
    $("#articleDescEn").load('/Article/_GetArticleContentEn' + '/' + articleId + '/' + take);
}




