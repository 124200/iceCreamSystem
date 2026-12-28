<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单详情 | 小丁冷饮</title>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/storefront.css">
    <link type="text/css" rel="stylesheet" href="static/css/orders.css">
</head>
<body class="storefront-page orders-page">
<header id="header" class="store-header">
    <a class="store-brand" href="index.jsp">
        <span class="store-brand-mark" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M6.8 9.5a5.2 5.2 0 0 1 10.4 0v.7H6.8v-.7Z"/><path d="m7.1 10.2 4.9 9.2 4.9-9.2H7.1Z"/><path d="M8.4 13h7.2M9.4 15.6h5.2"/></svg></span>
        <span class="store-brand-copy"><strong>XIAO DING ICE</strong><small>小丁冷饮  订单详情</small></span>
    </a>
    <nav class="store-nav">
        <a class="nav-highlight" href="orderServlet?action=orders">返回订单</a>
        <a href="pages/cart/cart.jsp">购物车</a>
        <a href="index.jsp">继续选购</a>
    </nav>
</header>
<main id="main" class="store-main orders-main">
    <section class="orders-hero">
        <div class="orders-hero__copy">
            <p class="orders-hero__eyebrow">ORDER DETAIL</p>
            <h1>清凉正在路上，<br><em>每一件都值得期待。</em></h1>
            <p class="orders-hero__description">订单编号：<span class="order-id">${param.orderId}</span>。查看商品数量、单价与小计信息。</p>
        </div>
        <div class="orders-hero__visual" aria-hidden="true">
            <span class="orders-float orders-float--one"><img src="static/img/随芯脆.jpg" alt=""></span>
            <span class="orders-float orders-float--two"><img src="static/img/巧乐兹.webp" alt=""></span>
            <span class="orders-float orders-float--three"><img src="static/img/绿豆.webp" alt=""></span>
        </div>
    </section>
    <section class="orders-panel">
        <div class="orders-panel__head"><div><span class="orders-panel__eyebrow">DELIVERY JOURNEY</span><h2>配送进度</h2></div><span class="orders-panel__hint">订单已进入冰爽配送流程</span></div>
        <div class="order-progress">
            <div class="order-progress__step is-done"><span class="order-progress__dot">01</span><span>订单已提交</span></div>
            <div class="order-progress__step"><span class="order-progress__dot">02</span><span>冷链配送中</span></div>
            <div class="order-progress__step"><span class="order-progress__dot">03</span><span>等待送达</span></div>
        </div>
    </section>
    <section class="orders-panel">
        <div class="orders-panel__head"><div><span class="orders-panel__eyebrow">ORDER ITEMS</span><h2>商品明细</h2></div><a class="order-map" href="https://map.baidu.com/" target="_blank" rel="noopener">打开配送地图</a></div>
        <c:choose>
            <c:when test="${not empty requestScope.orderItems}">
                <div class="orders-table-wrap">
                    <table class="orders-table">
                        <tr><td>流水号</td><td>商品名称</td><td>数量</td><td>单价</td><td>总价</td><td>订单号</td></tr>
                        <c:forEach items="${requestScope.orderItems}" var="orderItem">
                            <tr>
                                <td>#${orderItem.id}</td>
                                <td><span class="order-id">${orderItem.name}</span></td>
                                <td>${orderItem.count}</td>
                                <td>${orderItem.price}</td>
                                <td><span class="order-price">${orderItem.totalPrice}</span></td>
                                <td>${orderItem.orderId}</td>
                            </tr>
                        </c:forEach>
                    </table>
                </div>
            </c:when>
            <c:otherwise><div class="orders-empty"><h2>暂无商品明细</h2><p>该订单暂时没有可展示的商品记录。</p><a href="orderServlet?action=orders">返回订单列表</a></div></c:otherwise>
        </c:choose>
    </section>
</main>
<%@ include file="/pages/common/footer.jsp" %>
</body>
</html>

