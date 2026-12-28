<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>注册成功 | 小丁冷饮</title>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/storefront.css">
    <link type="text/css" rel="stylesheet" href="static/css/account.css">
</head>
<body class="storefront-page account-page">
<header id="header" class="store-header">
    <a class="store-brand" href="index.jsp">
        <span class="store-brand-mark" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M6.8 9.5a5.2 5.2 0 0 1 10.4 0v.7H6.8v-.7Z"/><path d="m7.1 10.2 4.9 9.2 4.9-9.2H7.1Z"/><path d="M8.4 13h7.2M9.4 15.6h5.2"/></svg></span>
        <span class="store-brand-copy"><strong>XIAO DING ICE</strong><small>小丁冷饮  欢迎加入</small></span>
    </a>
    <nav class="store-nav">
        <a href="pages/user/login.jsp">会员登录</a>
        <a href="pages/cart/cart.jsp">购物车</a>
        <a class="nav-highlight" href="index.jsp">返回商城</a>
    </nav>
</header>
<main id="main" class="store-main account-main">
    <section class="account-hero">
        <div class="account-confetti" aria-hidden="true"><span></span><span></span><span></span><span></span></div>
        <div class="account-hero__copy">
            <p class="account-hero__eyebrow">JOIN THE SWEET CLUB</p>
            <h1>欢迎加入，<br><em>从这一口甜开始。</em></h1>
            <p class="account-hero__description">注册成功，你已经正式成为小丁冷饮会员。接下来，去挑选今天最想尝的冰爽好味吧。</p>
        </div>
        <div class="account-success-card">
            <span class="account-success-icon" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="m5 12 4 4L19 6"/></svg></span>
            <h2>注册成功</h2>
            <p>欢迎成为新会员，</p>
            <p><span class="account-user-name">${empty sessionScope.user.username ? "甜蜜新朋友" : sessionScope.user.username}</span>，专属冰爽体验已经开启。</p>
            <div class="account-actions">
                <a class="account-button account-button--primary" href="index.jsp">去逛逛商城</a>
                <a class="account-button" href="pages/user/login.jsp">立即登录</a>
            </div>
            <div class="account-benefits"><span class="account-benefit"><strong>新人礼遇</strong>甜蜜开启</span><span class="account-benefit"><strong>会员权益</strong>持续解锁</span><span class="account-benefit"><strong>冰爽好味</strong>随时选购</span></div>
        </div>
    </section>
</main>
<%@ include file="/pages/common/footer.jsp" %>
</body>
</html>
