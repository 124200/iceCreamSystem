<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>商品管理 | 小丁冷饮后台</title>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/admin.css">
    <script>
        $(function () {
            $("a.deleteClass").click(function () {
                return confirm("确定要删除商品【" + $(this).data("name") + "】吗？");
            });
        });
    </script>
</head>
<body class="admin-page">
<header id="header" class="admin-header">
    <span class="wel_word">商品管理</span>
    <%@ include file="/pages/common/manager_menu.jsp" %>
</header>
<main id="main" class="admin-main">
    <section class="admin-hero">
        <div><p class="admin-hero__eyebrow">PRODUCT CONTROL</p><h1>冰淇淋商品管理</h1><p>维护商品名称、品牌、价格、销量和库存，确保商城展示准确。</p></div>
        <div class="admin-hero__stats"><span class="admin-stat"><strong>PRODUCTS</strong><small>商品档案</small></span><span class="admin-stat"><strong>STOCK</strong><small>库存管理</small></span></div>
    </section>
    <section class="admin-panel">
        <div class="admin-panel__head"><div><strong>商品列表</strong><small>可编辑价格、品牌、销量和库存</small></div><a class="admin-add" href="pages/manager/book_edit.jsp?pageNo=${requestScope.page.pageTotal}">添加商品</a></div>
        <div class="admin-table-wrap">
            <table>
                <tr><td>名称</td><td>价格</td><td>品牌</td><td>销量</td><td>库存</td><td colspan="2">操作</td></tr>
                <c:forEach items="${requestScope.page.items}" var="book">
                    <tr>
                        <td>${book.name}</td><td>${book.price}</td><td>${book.author}</td><td>${book.sales}</td><td>${book.stock}</td>
                        <td><a href="manager/bookServlet?action=getBook&id=${book.id}&pageNo=${requestScope.page.pageNo}">修改商品</a></td>
                        <td><a class="deleteClass" data-name="${book.name}" href="manager/bookServlet?action=delete&id=${book.id}&pageNo=${requestScope.page.pageNo}">删除商品</a></td>
                    </tr>
                </c:forEach>
            </table>
        </div>
        <%@ include file="/pages/common/page_nav.jsp" %>
    </section>
</main>
<%@ include file="/pages/common/footer.jsp" %>
</body>
</html>
