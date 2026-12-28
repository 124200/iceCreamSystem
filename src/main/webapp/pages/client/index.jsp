<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>小丁冷饮 | 冰爽速配</title>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/storefront.css">
    <script type="text/javascript">
        $(function () {
            $("button.addToCart:not([disabled])").click(function () {
                var button = $(this);
                var bookId = button.data("book-id");
                if (button.hasClass("is-loading")) { return; }
                button.addClass("is-loading");
                button.find("span").text("加入中...");
                $.getJSON("${basePath}cartServlet", { action: "ajaxAddItem", id: bookId }, function (data) {
                    $("#cartTotalCount").text("您的购物车中有 " + data.totalCount + " 件商品");
                    $("#cartLastName").text(data.lastName);
                    if (window.CustomEvent) {
                        window.dispatchEvent(new CustomEvent("ice:toast", { detail: { title: "已加入购物车", message: data.lastName + " / 共 " + data.totalCount + " 件" } }));
                    }
                    button.find("span").text("已加入");
                }).fail(function () {
                    button.find("span").text("加入失败");
                }).always(function () {
                    window.setTimeout(function () {
                        button.removeClass("is-loading");
                        button.find("span").text("加入购物车");
                    }, 900);
                });
            });
        });
    </script>
</head>
<body class="storefront-page">
<header id="header" class="store-header">
    <a class="store-brand" href="index.jsp" aria-label="小丁冷饮首页">
        <span class="store-brand-mark" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M6.8 9.5a5.2 5.2 0 0 1 10.4 0v.7H6.8v-.7Z"/><path d="m7.1 10.2 4.9 9.2 4.9-9.2H7.1Z"/><path d="M8.4 13h7.2M9.4 15.6h5.2"/></svg></span>
        <span class="store-brand-copy"><strong>XIAO DING ICE</strong><small>小丁冷饮  冰爽速配</small></span>
    </a>
    <nav class="store-nav" aria-label="商城导航">
        <c:if test="${empty sessionScope.user}">
            <a class="nav-highlight" href="pages/user/login.jsp">登录</a>
            <a href="pages/user/regist.jsp">注册会员</a>
        </c:if>
        <c:if test="${not empty sessionScope.user}">
            <span class="user-greeting">嗨，<span class="um_span">${sessionScope.user.username}</span></span>
            <a href="orderServlet?action=orders">我的订单</a>
            <a href="userServlet?action=logout">退出登录</a>
        </c:if>
        <a href="pages/cart/cart.jsp">购物车</a>
        <a href="manager/userServlet?action=selectAllUser">商家后台</a>
    </nav>
</header>
<main id="main" class="store-main">
    <section class="store-hero">
        <div class="store-hero__copy">
            <p class="store-hero__kicker">SAME-CITY ICE DELIVERY</p>
            <h1>把炎热留在门外，<br><em>把甜蜜送到手边。</em></h1>
            <p class="store-hero__description">从经典脆筒到人气雪糕，严选每一份冰凉香甜。轻松选购，把夏日快乐带回家。</p>
            <div class="store-hero__actions">
                <a class="store-button store-button--primary" href="#products">立即选购<svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6"/></svg></a>
                <c:if test="${empty sessionScope.user}"><a class="store-button" href="pages/user/regist.jsp">加入会员</a></c:if>
            </div>
            <div class="store-hero__ticker"><span>同城速配</span><span>新鲜冷链</span><span>会员专享</span></div>
        </div>
        <div class="store-hero__showcase" aria-hidden="true">
            <div class="hero-product hero-product--left"><span class="hero-product__tag">经典脆筒</span><img src="static/img/可爱多.webp" alt=""></div>
            <div class="hero-product hero-product--main"><span class="hero-product__tag">人气推荐</span><img src="static/img/梦龙.webp" alt=""></div>
            <div class="hero-product hero-product--right"><span class="hero-product__tag">浓郁可可</span><img src="static/img/巧乐兹.webp" alt=""></div>
        </div>
    </section>
    <section class="store-toolbar" aria-label="商品筛选与购物车状态">
        <form class="price-filter" action="client/bookServlet" method="get">
            <input type="hidden" name="action" value="pageByPrice">
            <label class="price-filter__label" for="min">价格筛选</label>
            <span class="price-field"><input id="min" type="number" min="0" step="0.1" name="min" value="${param.min}" placeholder="最低价"></span>
            <span class="price-filter__separator"></span>
            <span class="price-field"><input id="max" type="number" min="0" step="0.1" name="max" value="${param.max}" placeholder="最高价"></span>
            <button class="store-filter-button" type="submit">查询好味</button>
        </form>
        <div class="store-cart-status">
            <span class="cart-icon" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M3 4h2l2.2 10.2a2 2 0 0 0 2 1.6h7.7a2 2 0 0 0 1.9-1.4L20.5 8H6"/><circle cx="9.5" cy="19.5" r="1.2"/><circle cx="17.5" cy="19.5" r="1.2"/></svg></span>
            <div>
                <c:if test="${empty sessionScope.cart.items}"><span id="cartTotalCount">购物车还是空的</span><small id="cartLastName">选一份喜欢的冰爽吧</small></c:if>
                <c:if test="${not empty sessionScope.cart.items}"><span id="cartTotalCount">您的购物车中有 ${sessionScope.cart.totalCount} 件商品</span><small>刚刚加入：<span id="cartLastName">${sessionScope.lastName}</span></small></c:if>
            </div>
        </div>
    </section>
    <section id="products" class="store-section-head" aria-labelledby="productsTitle">
        <div class="store-section-head__copy"><span class="store-section-head__eyebrow">FROZEN FAVORITES</span><h2 id="productsTitle">今日冰爽推荐</h2></div>
        <span class="store-section-head__count">共 ${requestScope.page.pageTotalCount} 款在售</span>
    </section>
    <section id="book" class="store-grid" aria-label="冰淇淋商品列表">
        <c:choose>
            <c:when test="${not empty requestScope.page.items}">
                <c:forEach items="${requestScope.page.items}" var="book">
                    <article class="b_list">
                        <div class="img_div"><img class="book_img" alt="${book.name}" src="${book.imgPath}"></div>
                        <div class="book_info">
                            <div class="book_name"><span class="sp1">商品名称:</span><span class="sp2">${book.name}</span></div>
                            <div class="book_author"><span class="sp1">品牌:</span><span class="sp2">${book.author}</span></div>
                            <div class="book_price"><span class="sp1">价格:</span><span class="sp2">${book.price}</span></div>
                            <div class="book_sales"><span class="sp1">销量:</span><span class="sp2">${book.sales}</span></div>
                            <div class="book_amount"><span class="sp1">库存:</span><span class="sp2">${book.stock}</span></div>
                            <div class="book_add">
                                <c:choose>
                                    <c:when test="${book.stock > 0}"><button type="button" data-book-id="${book.id}" class="addToCart"><span>加入购物车</span><svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6"/></svg></button></c:when>
                                    <c:otherwise><button type="button" class="addToCart" disabled>暂时售罄</button></c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </c:when>
            <c:otherwise><div class="store-empty">暂时没有符合条件的冰淇淋，换个价格范围试试吧。</div></c:otherwise>
        </c:choose>
    </section>
    <%@ include file="/pages/common/page_nav.jsp" %>
</main>
<%@ include file="/pages/common/footer.jsp" %>
</body>
</html>
