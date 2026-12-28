<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单管理 | 小丁冷饮后台</title>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/admin.css">
</head>
<body class="admin-page">
<header id="header" class="admin-header">
    <span class="wel_word">订单管理</span>
    <%@ include file="/pages/common/manager_menu.jsp" %>
</header>
<main id="main" class="admin-main">
    <section class="admin-hero">
        <div><p class="admin-hero__eyebrow">ORDER CONTROL</p><h1>订单配送管理</h1><p>查看订单金额与配送状态，快速掌握冰爽订单的流转情况。</p></div>
        <div class="admin-hero__stats"><span class="admin-stat"><strong>ORDERS</strong><small>订单总览</small></span><span class="admin-stat"><strong>DELIVERY</strong><small>配送管理</small></span></div>
    </section>
    <section class="admin-panel">
        <div class="admin-panel__head"><div><strong>订单列表</strong><small>配送状态与订单详情</small></div><span class="admin-panel__count">订单中心</span></div>
        <div class="admin-table-wrap">
            <table>
                <tr><td>日期</td><td>金额</td><td>详情</td><td>配送状态</td></tr>
                <tr><td>2015.04.23</td><td>90.00</td><td><a href="#">查看详情</a></td><td><a href="#">点击发货</a></td></tr>
                <tr><td>2015.04.20</td><td>20.00</td><td><a href="#">查看详情</a></td><td>已发货</td></tr>
                <tr><td>2014.01.23</td><td>190.00</td><td><a href="#">查看详情</a></td><td>等待收货</td></tr>
            </table>
        </div>
    </section>
</main>
<%@ include file="/pages/common/footer.jsp" %>
</body>
</html>
