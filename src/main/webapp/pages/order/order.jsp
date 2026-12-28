<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的订单 | 小丁冷饮</title>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/storefront.css">
    <link type="text/css" rel="stylesheet" href="static/css/orders.css">
</head>
<body class="storefront-page orders-page">
<header id="header" class="store-header">
    <a class="store-brand" href="index.jsp">
        <span class="store-brand-mark" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M6.8 9.5a5.2 5.2 0 0 1 10.4 0v.7H6.8v-.7Z"/><path d="m7.1 10.2 4.9 9.2 4.9-9.2H7.1Z"/><path d="M8.4 13h7.2M9.4 15.6h5.2"/></svg></span>
        <span class="store-brand-copy"><strong>XIAO DING ICE</strong><small>小丁冷饮  我的订单</small></span>
    </a>
    <nav class="store-nav">
        <span class="user-greeting">欢迎，<span class="um_span">${sessionScope.user.username}</span></span>
        <a class="nav-highlight" href="orderServlet?action=orders">我的订单</a>
        <a href="pages/cart/cart.jsp">购物车</a>
        <a href="index.jsp">继续选购</a>
    </nav>
</header>
<main id="main" class="store-main orders-main">
    <section class="orders-hero">
        <div class="orders-hero__copy">
            <p class="orders-hero__eyebrow">MY FROZEN ORDERS</p>
            <h1>每一份清凉，<br><em>都记得来时的路。</em></h1>
            <p class="orders-hero__description">查看订单进度、金额和商品明细，随时掌握你的冰爽配送。</p>
        </div>
        <div class="orders-hero__visual" aria-hidden="true">
            <span class="orders-float orders-float--one"><img src="static/img/可爱多.webp" alt=""></span>
            <span class="orders-float orders-float--two"><img src="static/img/梦龙.webp" alt=""></span>
            <span class="orders-float orders-float--three"><img src="static/img/随便.jpg" alt=""></span>
        </div>
    </section>
    <section class="orders-panel">
        <div class="orders-panel__head">
            <div><span class="orders-panel__eyebrow">ORDER HISTORY</span><h2>订单记录</h2></div>
            <span class="orders-panel__hint">点击查看详情，核对商品与金额</span>
        </div>
        <c:choose>
            <c:when test="${not empty requestScope.orders}">
                <div class="orders-table-wrap">
                    <table class="orders-table">
                        <tr><td>订单号</td><td>下单日期</td><td>订单金额</td><td>配送状态</td><td>用户编号</td><td>操作</td></tr>
                        <c:forEach items="${requestScope.orders}" var="order">
                            <tr>
                                <td><span class="order-id">${order.orderId}</span></td>
                                <td>${order.createTime}</td>
                                <td><span class="order-price">${order.price}</span></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${order.status == 0}"><span class="order-status order-status--pending">待发货</span></c:when>
                                        <c:when test="${order.status == 1}"><span class="order-status order-status--shipping">配送中</span></c:when>
                                        <c:otherwise><span class="order-status order-status--done">已完成</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>#${order.userId}</td>
                                <td><a class="order-link" href="orderServlet?action=orderItems&orderId=${order.orderId}">查看详情</a></td>
                            </tr>
                        </c:forEach>
                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <div class="orders-empty">
                    <span class="orders-empty__icon" aria-hidden="true"><svg width="42" height="42" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M6.8 9.5a5.2 5.2 0 0 1 10.4 0v.7H6.8v-.7Z"/><path d="m7.1 10.2 4.9 9.2 4.9-9.2H7.1Z"/></svg></span>
                    <h2>还没有订单</h2>
                    <p>去挑选一份冰爽好味，你的第一张订单正在等你。</p>
                    <a href="index.jsp">去逛逛商城</a>
                </div>
            </c:otherwise>
        </c:choose>
    </section>
</main>
<%@ include file="/pages/common/footer.jsp" %>
</body>
</html>
