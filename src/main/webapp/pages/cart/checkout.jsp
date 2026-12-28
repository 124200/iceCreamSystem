<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>下单成功 | 小丁冷饮</title>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/storefront.css">
    <link type="text/css" rel="stylesheet" href="static/css/checkout.css">
</head>
<body class="storefront-page checkout-page">
<header id="header" class="store-header">
    <a class="store-brand" href="index.jsp" aria-label="返回小丁冷饮首页">
        <span class="store-brand-mark" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M6.8 9.5a5.2 5.2 0 0 1 10.4 0v.7H6.8v-.7Z"/><path d="m7.1 10.2 4.9 9.2 4.9-9.2H7.1Z"/><path d="M8.4 13h7.2M9.4 15.6h5.2"/></svg></span>
        <span class="store-brand-copy"><strong>XIAO DING ICE</strong><small>小丁冷饮  下单成功</small></span>
    </a>
    <nav class="store-nav">
        <c:if test="${not empty sessionScope.user}"><span class="user-greeting">欢迎，<span class="um_span">${sessionScope.user.username}</span></span></c:if>
        <a href="orderServlet?action=orders">我的订单</a>
        <a href="pages/cart/cart.jsp">购物车</a>
        <a class="nav-highlight" href="index.jsp">继续选购</a>
    </nav>
</header>
<main id="main" class="store-main checkout-main">
    <section class="checkout-shell">
        <div class="checkout-head">
            <p class="checkout-eyebrow">ORDER CONFIRMED</p>
            <h1>订单已经收到，<br><em>清凉正在准备出发。</em></h1>
            <p>结算完成，我们已经记录你的冰爽好味。接下来会进入订单处理与配送流程，请耐心等待。</p>
        </div>
        <div class="checkout-layout">
            <div class="checkout-card">
                <div class="checkout-success">
                    <span class="checkout-success__icon" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="m4.5 12.5 4.5 4.5L19.5 6.5"/></svg></span>
                    <div><h2>下单成功</h2><p>订单已创建，可在我的订单中随时查看进度。</p></div>
                </div>
                <div class="checkout-order-id">
                    <span>订单编号</span>
                    <strong>${empty sessionScope.orderId ? "订单已记录" : sessionScope.orderId}</strong>
                </div>
                <div class="checkout-progress">
                    <div class="checkout-step is-done"><span class="checkout-step__dot">01</span><span>下单完成</span></div>
                    <div class="checkout-step"><span class="checkout-step__dot">02</span><span>订单处理</span></div>
                    <div class="checkout-step"><span class="checkout-step__dot">03</span><span>冰爽配送</span></div>
                </div>
                <div class="checkout-actions">
                    <c:if test="${not empty sessionScope.orderId}"><a class="checkout-action checkout-action--primary" href="orderServlet?action=orderItems&orderId=${sessionScope.orderId}">查看订单详情</a></c:if>
                    <a class="checkout-action" href="orderServlet?action=orders">我的订单</a>
                    <a class="checkout-action" href="index.jsp">继续选购</a>
                </div>
            </div>
            <aside class="checkout-card checkout-products">
                <h2>即将出发的冰爽</h2>
                <p>经典脆筒、人气雪糕和冰爽甜品正在等待打包。</p>
                <div class="checkout-visual" aria-hidden="true">
                    <span class="checkout-visual__card checkout-visual__card--one"><img src="static/img/可爱多.webp" alt=""></span>
                    <span class="checkout-visual__card checkout-visual__card--two"><img src="static/img/梦龙.webp" alt=""></span>
                    <span class="checkout-visual__card checkout-visual__card--three"><img src="static/img/随芯脆.jpg" alt=""></span>
                    <span class="checkout-spark checkout-spark--one"></span>
                    <span class="checkout-spark checkout-spark--two"></span>
                </div>
            </aside>
        </div>
    </section>
</main>
<%@ include file="/pages/common/footer.jsp" %>
</body>
</html>
