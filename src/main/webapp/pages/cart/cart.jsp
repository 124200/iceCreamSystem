<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的购物车 | 小丁冷饮</title>

    <%-- 静态包含 base 标签、公共样式和 jQuery --%>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/storefront.css">
    <link type="text/css" rel="stylesheet" href="static/css/cart.css">
</head>
<body class="storefront-page cart-page">

<header id="header" class="store-header">
    <a class="store-brand" href="index.jsp" aria-label="返回小丁冷饮首页">
        <span class="store-brand-mark" aria-hidden="true">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">
                <path d="M6.8 9.5a5.2 5.2 0 0 1 10.4 0v.7H6.8v-.7Z"/>
                <path d="m7.1 10.2 4.9 9.2 4.9-9.2H7.1Z"/>
                <path d="M8.4 13h7.2M9.4 15.6h5.2"/>
            </svg>
        </span>
        <span class="store-brand-copy"><strong>XIAO DING ICE</strong><small>小丁冷饮 · 我的购物车</small></span>
    </a>
    <nav class="store-nav" aria-label="购物车导航">
        <c:if test="${not empty sessionScope.user}">
            <span class="user-greeting">嗨，<span class="um_span">${sessionScope.user.username}</span></span>
            <a href="orderServlet?action=orders">我的订单</a>
            <a href="userServlet?action=logout">退出登录</a>
        </c:if>
        <c:if test="${empty sessionScope.user}">
            <a href="pages/user/login.jsp">登录</a>
            <a href="pages/user/regist.jsp">注册会员</a>
        </c:if>
        <a class="nav-highlight" href="pages/cart/cart.jsp">购物车</a>
        <a href="index.jsp">继续选购</a>
    </nav>
</header>

<main id="main" class="store-main cart-main">
    <section class="cart-hero">
        <div class="cart-hero__copy">
            <p class="cart-hero__eyebrow">YOUR FROZEN PICKS</p>
            <h1>你的冰爽清单，<br><em>正在等待结算。</em></h1>
            <p class="cart-hero__description">确认喜欢的口味与数量，让这一份清凉准备出发。</p>
            <div class="cart-hero__stats">
                <span class="cart-stat">
                    <strong><c:choose><c:when test="${empty sessionScope.cart.items}">0</c:when><c:otherwise>${sessionScope.cart.totalCount}</c:otherwise></c:choose></strong>
                    <small>商品数量</small>
                </span>
                <span class="cart-stat">
                    <strong>¥<c:choose><c:when test="${empty sessionScope.cart.items}">0.00</c:when><c:otherwise>${sessionScope.cart.totalPrice}</c:otherwise></c:choose></strong>
                    <small>订单金额</small>
                </span>
                <span class="cart-stat"><strong>ICE</strong><small>新鲜冷链</small></span>
            </div>
        </div>
        <div class="cart-hero__visual" aria-hidden="true">
            <span class="cart-float cart-float--one"><img src="static/img/可爱多.webp" alt=""></span>
            <span class="cart-float cart-float--two"><img src="static/img/梦龙.webp" alt=""></span>
            <span class="cart-float cart-float--three"><img src="static/img/随芯脆.jpg" alt=""></span>
        </div>
    </section>

    <section class="cart-layout">
        <div class="cart-panel">
            <div class="cart-panel__head">
                <div class="cart-panel__title">
                    <strong>购物车商品</strong>
                    <small>调整数量后会自动更新订单金额</small>
                </div>
                <span class="cart-panel__count"><c:choose><c:when test="${empty sessionScope.cart.items}">0 件</c:when><c:otherwise>${sessionScope.cart.totalCount} 件</c:otherwise></c:choose></span>
            </div>

            <c:if test="${empty sessionScope.cart.items}">
                <div class="cart-empty">
                    <span class="cart-empty__icon" aria-hidden="true">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                            <path d="M6.8 9.5a5.2 5.2 0 0 1 10.4 0v.7H6.8v-.7Z"/>
                            <path d="m7.1 10.2 4.9 9.2 4.9-9.2H7.1Z"/>
                            <path d="M8.4 13h7.2M9.4 15.6h5.2"/>
                        </svg>
                    </span>
                    <h2>购物车还是空的</h2>
                    <p>去挑选一份喜欢的冰爽好味，让今天甜一点。</p>
                    <a href="index.jsp">去逛逛冰淇淋</a>
                </div>
            </c:if>

            <c:if test="${not empty sessionScope.cart.items}">
                <div class="cart-list">
                    <c:forEach items="${sessionScope.cart.items}" var="entry">
                        <c:set var="itemImage" value="static/img/ice.jpg"/>
                        <c:if test="${entry.value.name == '巧乐兹'}"><c:set var="itemImage" value="static/img/巧乐兹.webp"/></c:if>
                        <c:if test="${entry.value.name == '大脆筒'}"><c:set var="itemImage" value="static/img/大脆筒.webp"/></c:if>
                        <c:if test="${entry.value.name == '可爱多'}"><c:set var="itemImage" value="static/img/可爱多.webp"/></c:if>
                        <c:if test="${entry.value.name == '苦咖啡'}"><c:set var="itemImage" value="static/img/苦咖啡.jpeg"/></c:if>
                        <c:if test="${entry.value.name == '梦龙'}"><c:set var="itemImage" value="static/img/梦龙.webp"/></c:if>
                        <c:if test="${entry.value.name == '火炬'}"><c:set var="itemImage" value="static/img/火炬.jpg"/></c:if>
                        <c:if test="${entry.value.name == '随芯脆'}"><c:set var="itemImage" value="static/img/随芯脆.jpg"/></c:if>
                        <c:if test="${entry.value.name == '旋风杯'}"><c:set var="itemImage" value="static/img/旋风杯.jpg"/></c:if>
                        <c:if test="${entry.value.name == '三色杯'}"><c:set var="itemImage" value="static/img/三色杯.jpg"/></c:if>
                        <c:if test="${entry.value.name == '随便'}"><c:set var="itemImage" value="static/img/随便.jpg"/></c:if>

                        <article class="cart-item">
                            <div class="cart-item__image"><img src="${itemImage}" alt="${entry.value.name}"></div>
                            <div class="cart-item__info">
                                <h3 class="cart-item__name">${entry.value.name}</h3>
                                <div class="cart-item__meta"><span>冰爽好味</span><span>同城配送</span></div>
                                <div class="cart-item__unit">¥${entry.value.price}</div>
                            </div>
                            <div class="quantity-control" aria-label="${entry.value.name}数量">
                                <button class="quantity-step" type="button" data-step="-1" aria-label="减少数量">−</button>
                                <input class="updateCount" type="number" min="1" max="99" value="${entry.value.count}" data-book-id="${entry.value.id}" data-name="${entry.value.name}" aria-label="${entry.value.name}数量">
                                <button class="quantity-step" type="button" data-step="1" aria-label="增加数量">+</button>
                            </div>
                            <div class="cart-item__total"><small>小计</small>¥${entry.value.totalPrice}</div>
                            <a class="deleteItem cart-item__delete" data-name="${entry.value.name}" href="cartServlet?action=deleteItem&id=${entry.value.id}" aria-label="删除${entry.value.name}">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><path d="M4 7h16M9 7V4h6v3M7 7l1 13h8l1-13M10 11v5M14 11v5"/></svg>
                            </a>
                        </article>
                    </c:forEach>
                </div>
            </c:if>
        </div>

        <c:if test="${not empty sessionScope.cart.items}">
            <aside class="cart-summary" aria-label="订单结算">
                <div class="cart-summary__body">
                    <span class="cart-summary__eyebrow">ORDER SUMMARY</span>
                    <h2>结算清单</h2>
                    <div class="cart-summary__lines">
                        <div class="cart-summary__line"><span>商品状态</span><strong>已选好味</strong></div>
                        <div class="cart-summary__line"><span>商品总数</span><strong id="b_count">${sessionScope.cart.totalCount} 件</strong></div>
                        <div class="cart-summary__line"><span>配送方式</span><strong>同城冰爽配送</strong></div>
                    </div>
                    <div class="cart-summary__total">
                        <span>合计金额</span>
                        <strong>¥<span id="b_price">${sessionScope.cart.totalPrice}</span></strong>
                    </div>
                    <a class="cart-checkout" href="orderServlet?action=createOrder">
                        去结账
                        <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6"/></svg>
                    </a>
                    <div class="cart-summary__actions">
                        <a class="cart-secondary" href="index.jsp">继续选购</a>
                        <a class="cart-secondary cart-secondary--danger" id="clearCart" href="cartServlet?action=clear">清空购物车</a>
                    </div>
                </div>
            </aside>
        </c:if>
    </section>
</main>

<%@ include file="/pages/common/footer.jsp" %>

<script>
    (function ($) {
        $(function () {
            function updateCount(input, askBeforeUpdate) {
                var count = parseInt(input.val(), 10);
                var name = input.data("name");
                var bookId = input.data("book-id");
                var oldCount = parseInt(input.attr("value"), 10);

                if (isNaN(count) || count < 1) { count = 1; }
                if (count > 99) { count = 99; }
                input.val(count);

                if (count === oldCount) { return; }

                if (askBeforeUpdate && !confirm("确定将【" + name + "】的数量修改为 " + count + " 吗？")) {
                    input.val(oldCount);
                    return;
                }

                location.href = "${basePath}cartServlet?action=updateCount&count=" + count + "&id=" + bookId;
            }

            $(".quantity-step").click(function () {
                var input = $(this).siblings(".updateCount");
                var count = parseInt(input.val(), 10) || 1;
                input.val(count + parseInt($(this).data("step"), 10));
                updateCount(input, false);
            });

            $(".updateCount").change(function () {
                updateCount($(this), true);
            });

            $("a.deleteItem").click(function () {
                return confirm("确定要从购物车删除【" + $(this).data("name") + "】吗？");
            });

            $("#clearCart").click(function () {
                return confirm("确定要清空整个购物车吗？");
            });
        });
    }(jQuery));
</script>
</body>
</html>
