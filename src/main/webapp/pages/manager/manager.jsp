<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>会员管理 | 小丁冷饮后台</title>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/admin.css">
    <script>
        $(function () {
            $("a.deleteClass").click(function () {
                return confirm("确定要删除会员【" + $(this).data("name") + "】吗？");
            });
        });
    </script>
</head>
<body class="admin-page">
<header id="header" class="admin-header">
    <span class="wel_word">会员管理</span>
    <%@ include file="/pages/common/manager_menu.jsp" %>
</header>
<main id="main" class="admin-main">
    <section class="admin-hero">
        <div><p class="admin-hero__eyebrow">MEMBER CONTROL</p><h1>会员数据管理</h1><p>查看注册会员信息、维护账号资料，保持会员数据清晰有序。</p></div>
        <div class="admin-hero__stats"><span class="admin-stat"><strong>MEMBERS</strong><small>会员档案</small></span><span class="admin-stat"><strong>SAFE</strong><small>后台权限</small></span></div>
    </section>
    <section class="admin-panel">
        <div class="admin-panel__head"><div><strong>会员列表</strong><small>可修改或删除现有会员账户</small></div><span class="admin-panel__count">后台数据</span></div>
        <div class="admin-table-wrap">
            <table>
                <tr><td>用户名</td><td>密码</td><td>邮箱</td><td colspan="2">操作</td></tr>
                <c:forEach items="${requestScope.users}" var="user">
                    <tr>
                        <td>${user.username}</td><td>${user.password}</td><td>${user.email}</td>
                        <td><a href="userServlet?action=getUserById&id=${user.id}">修改资料</a></td>
                        <td><a class="deleteClass" data-name="${user.username}" href="userServlet?action=deleteUser&id=${user.id}">删除会员</a></td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </section>
</main>
<%@ include file="/pages/common/footer.jsp" %>
</body>
</html>
