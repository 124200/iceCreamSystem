<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑商品 | 小丁冷饮后台</title>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/admin.css">
</head>
<body class="admin-page">
<header id="header" class="admin-header">
    <span class="wel_word">编辑商品</span>
    <%@ include file="/pages/common/manager_menu.jsp" %>
</header>
<main id="main" class="admin-main">
    <section class="admin-hero">
        <div><p class="admin-hero__eyebrow">PRODUCT EDITOR</p><h1>${empty requestScope.book.id ? "添加新商品" : "编辑商品资料"}</h1><p>填写商品基础信息，提交后将立即更新到商城商品档案。</p></div>
        <div class="admin-hero__stats"><span class="admin-stat"><strong>FORM</strong><small>资料录入</small></span></div>
    </section>
    <section class="admin-panel">
        <div class="admin-panel__head"><div><strong>商品信息</strong><small>名称、品牌、价格、销量和库存</small></div><a class="admin-add" href="manager/bookServlet?action=page">返回商品列表</a></div>
        <form class="admin-form" action="manager/bookServlet" method="get">
            <input type="hidden" name="pageNo" value="${param.pageNo}">
            <input type="hidden" name="action" value="${empty book.id ? 'add' : 'update'}">
            <input type="hidden" name="id" value="${requestScope.book.id}">
            <div class="admin-field"><label for="name">商品名称</label><input id="name" name="name" type="text" value="${requestScope.book.name}" placeholder="例如：巧乐兹" required></div>
            <div class="admin-field"><label for="price">商品价格</label><input id="price" name="price" type="number" min="0" step="0.01" value="${requestScope.book.price}" placeholder="0.00" required></div>
            <div class="admin-field"><label for="author">品牌</label><input id="author" name="author" type="text" value="${requestScope.book.author}" placeholder="例如：伊利" required></div>
            <div class="admin-field"><label for="sales">销量</label><input id="sales" name="sales" type="number" min="0" value="${requestScope.book.sales}" placeholder="0"></div>
            <div class="admin-field"><label for="stock">库存</label><input id="stock" name="stock" type="number" min="0" value="${requestScope.book.stock}" placeholder="0"></div>
            <button class="admin-form__submit" type="submit">保存商品资料</button>
        </form>
    </section>
</main>
<%@ include file="/pages/common/footer.jsp" %>
</body>
</html>
