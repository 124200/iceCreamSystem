<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>登录成功 | 小丁冷饮</title>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/storefront.css">
    <link type="text/css" rel="stylesheet" href="static/css/account.css">
</head>
<body class="storefront-page account-page">
<header id="header" class="store-header">
    <a class="store-brand" href="index.jsp">
        <span class="store-brand-mark" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M6.8 9.5a5.2 5.2 0 0 1 10.4 0v.7H6.8v-.7Z"/><path d="m7.1 10.2 4.9 9.2 4.9-9.2H7.1Z"/><path d="M8.4 13h7.2M9.4 15.6h5.2"/></svg></span>
        <span class="store-brand-copy"><strong>XIAO DING ICE</strong><small>小丁冷饮  会员中心</small></span>
    </a>
    <nav class="store-nav">
        <span class="user-greeting">欢迎，<span class="um_span">${sessionScope.user.username}</span></span>
        <a href="orderServlet?action=orders">我的订单</a>
        <a href="pages/cart/cart.jsp">购物车</a>
        <a class="nav-highlight" href="index.jsp">去选购</a>
    </nav>
</header>
<main id="main" class="store-main account-main">
    <section class="account-hero">
        <div class="account-confetti" aria-hidden="true"><span></span><span></span><span></span><span></span></div>
        <div class="account-hero__copy">
            <p class="account-hero__eyebrow">WELCOME BACK</p>
            <h1>欢迎回来，<br><em>甜蜜正在继续。</em></h1>
            <p class="account-hero__description">登录成功，你的会员权益、购物车和订单都已准备好。今天想尝一点什么？</p>
        </div>
        <div class="account-success-card">
            <span class="account-success-icon" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="m5 12 4 4L19 6"/></svg></span>
            <h2>登录成功</h2>
            <p>欢迎回来，<span class="account-user-name">${sessionScope.user.username}</span>。愿今天的每一口都冰爽甜蜜。</p>
            <div class="account-actions">
                <a class="account-button account-button--primary" href="index.jsp">开始选购</a>
                <a class="account-button" href="orderServlet?action=orders">查看订单</a>
                <a class="account-button" href="userServlet?action=logout">退出登录</a>
            </div>
            <div class="account-benefits"><span class="account-benefit"><strong>会员专享</strong>甜蜜福利</span><span class="account-benefit"><strong>快捷下单</strong>快速结算</span><span class="account-benefit"><strong>订单追踪</strong>随时查看</span></div>
        </div>
    </section>
</main>
<%@ include file="/pages/common/footer.jsp" %>
</body>
</html>
