<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑会员 | 小丁冷饮后台</title>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/admin.css">
</head>
<body class="admin-page">
<header id="header" class="admin-header">
    <span class="wel_word">编辑会员</span>
    <%@ include file="/pages/common/manager_menu.jsp" %>
</header>
<main id="main" class="admin-main">
    <section class="admin-hero">
        <div><p class="admin-hero__eyebrow">MEMBER EDITOR</p><h1>编辑会员资料</h1><p>维护会员用户名、密码和邮箱信息，提交后立即生效。</p></div>
        <div class="admin-hero__stats"><span class="admin-stat"><strong>MEMBER</strong><small>账号资料</small></span></div>
    </section>
    <section class="admin-panel">
        <div class="admin-panel__head"><div><strong>会员信息</strong><small>修改后请确认资料准确</small></div><a class="admin-add" href="manager/userServlet?action=selectAllUser">返回会员列表</a></div>
        <form class="admin-form" action="userServlet" method="get">
            <input type="hidden" name="action" value="updateUser">
            <input type="hidden" name="id" value="${requestScope.user.id}">
            <div class="admin-field"><label for="username">用户名</label><input id="username" name="username" type="text" value="${requestScope.user.username}" required></div>
            <div class="admin-field"><label for="password">密码</label><input id="password" name="password" type="text" value="${requestScope.user.password}" required></div>
            <div class="admin-field"><label for="email">电子邮箱</label><input id="email" name="email" type="email" value="${requestScope.user.email}" required></div>
            <button class="admin-form__submit" type="submit">保存会员资料</button>
        </form>
    </section>
</main>
<%@ include file="/pages/common/footer.jsp" %>
</body>
</html>
