<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>会员注册 | 甜蜜冰坊</title>

    <%-- 静态包含 base 标签、公共样式和 jQuery --%>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/login.css">
    <link type="text/css" rel="stylesheet" href="static/css/register.css">
</head>
<body class="login-page register-page">
<div class="login-page__backdrop" aria-hidden="true"></div>
<div class="lux-aurora" aria-hidden="true"><span></span><span></span><span></span></div>

<main class="auth-shell" id="registerShell">
    <section class="auth-visual" aria-label="冰淇淋会员介绍">
        <div class="auth-brand auth-brand--ice">
            <span class="brand-mark" aria-hidden="true">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">
                    <path d="M6.8 9.5a5.2 5.2 0 0 1 10.4 0v.7H6.8v-.7Z"/>
                    <path d="m7.1 10.2 4.9 9.2 4.9-9.2H7.1Z"/>
                    <path d="M8.4 13h7.2M9.4 15.6h5.2"/>
                </svg>
            </span>
            <span class="brand-copy"><strong>ICE MOMENT</strong><small>甜蜜冰坊</small></span>
        </div>
        <div class="visual-scene" id="visualScene" aria-hidden="true">
            <span class="visual-orbit"></span>
            <span class="visual-orbit visual-orbit--inner"></span>
            <div class="ice-showcase">
                <div class="ice-product ice-product--main"><img src="static/img/旋风杯.jpg" alt=""></div>
                <div class="ice-product ice-product--left"><img src="static/img/火炬.jpg" alt=""></div>
                <div class="ice-product ice-product--right"><img src="static/img/随芯脆.jpg" alt=""></div>
                <span class="ice-spark ice-spark--one"></span><span class="ice-spark ice-spark--two"></span>
            </div>
        </div>
        <div class="auth-visual__content">
            <p class="auth-kicker">JOIN THE SWEET CLUB</p>
            <h1>加入冰爽计划，<br><em>解锁每一份甜。</em></h1>
            <p class="auth-description">注册会员，收藏喜欢的冰爽好味，享受更快捷的选购与专属会员体验。</p>
            <div class="auth-features">
                <span class="auth-feature">新人礼遇</span>
                <span class="auth-feature">会员积分</span>
                <span class="auth-feature">专属价格</span>
            </div>
        </div>
        <div class="auth-visual__footer">
            <a class="auth-back-link" href="index.jsp">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><path d="M19 12H5M11 18l-6-6 6-6"/></svg>
                返回甜品首页
            </a>
            <span>JOIN · TASTE · ENJOY</span>
        </div>
    </section>

    <section class="auth-panel" aria-label="会员注册">
        <form class="auth-card register-card" action="userServlet" method="post" id="registerForm">
            <p class="auth-card__eyebrow">CREATE MEMBER ACCOUNT</p>
            <h2>注册会员</h2>
            <p class="auth-card__subtitle">创建你的甜蜜账户，开启冰爽会员体验。</p>

            <div class="auth-message ${empty requestScope.msg ? '' : 'is-error'}" role="status">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true">
                    <circle cx="12" cy="12" r="9"></circle><path d="M12 11v5M12 8h.01"></path>
                </svg>
                <span class="errorMsg">${empty requestScope.msg ? "完善信息后即可加入小丁冷饮会员计划" : requestScope.msg}</span>
            </div>

            <div class="register-form">
                <input type="hidden" name="action" value="regist">

                <div class="auth-field auth-field--full">
                    <label for="username">用户名称</label>
                    <div class="auth-input-wrap">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><circle cx="12" cy="8" r="4"/><path d="M4.5 20c.8-4 3.3-6 7.5-6s6.7 2 7.5 6"/></svg>
                        <input class="auth-input" id="username" type="text" name="username" placeholder="5-12 位字母、数字或下划线" value="${requestScope.username}" autocomplete="username" required>
                    </div>
                </div>

                <div class="auth-field">
                    <label for="password">用户密码</label>
                    <div class="auth-input-wrap">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><rect x="5" y="10" width="14" height="10" rx="2"/><path d="M8 10V7a4 4 0 0 1 8 0v3M12 14v2"/></svg>
                        <input class="auth-input" id="password" type="password" name="password" placeholder="请输入密码" autocomplete="new-password" required>
                        <button class="password-toggle" type="button" data-target="password" aria-label="显示密码" aria-pressed="false">
                            <svg class="eye-on" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M2.5 12s3.5-6 9.5-6 9.5 6 9.5 6-3.5 6-9.5 6-9.5-6-9.5-6Z"/><circle cx="12" cy="12" r="2.5"/></svg>
                            <svg class="eye-off" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="m3 3 18 18M10.6 6.2A9.8 9.8 0 0 1 12 6c6 0 9.5 6 9.5 6a16.7 16.7 0 0 1-3.1 3.8M6.2 6.2C3.8 7.8 2.5 12 2.5 12s3.5 6 9.5 6a9.3 9.3 0 0 0 3.1-.5"/></svg>
                        </button>
                    </div>
                </div>

                <div class="auth-field">
                    <label for="repwd">确认密码</label>
                    <div class="auth-input-wrap">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><rect x="5" y="10" width="14" height="10" rx="2"/><path d="M8 10V7a4 4 0 0 1 8 0v3M12 14v2"/></svg>
                        <input class="auth-input" id="repwd" type="password" name="repwd" placeholder="再次输入密码" autocomplete="new-password" required>
                        <button class="password-toggle" type="button" data-target="repwd" aria-label="显示密码" aria-pressed="false">
                            <svg class="eye-on" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M2.5 12s3.5-6 9.5-6 9.5 6 9.5 6-3.5 6-9.5 6-9.5-6-9.5-6Z"/><circle cx="12" cy="12" r="2.5"/></svg>
                            <svg class="eye-off" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="m3 3 18 18M10.6 6.2A9.8 9.8 0 0 1 12 6c6 0 9.5 6 9.5 6a16.7 16.7 0 0 1-3.1 3.8M6.2 6.2C3.8 7.8 2.5 12 2.5 12s3.5 6 9.5 6a9.3 9.3 0 0 0 3.1-.5"/></svg>
                        </button>
                    </div>
                </div>

                <div class="auth-field auth-field--full">
                    <label for="email">电子邮箱</label>
                    <div class="auth-input-wrap">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m4 7 8 6 8-6"/></svg>
                        <input class="auth-input" id="email" type="email" name="email" placeholder="请输入常用邮箱" value="${requestScope.email}" autocomplete="email" required>
                    </div>
                </div>
                <div class="auth-field auth-field--full">
                    <label for="code">验证码</label>
                    <div class="register-captcha">
                        <div class="auth-input-wrap">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><path d="M4 7h16M4 12h10M4 17h7"/></svg>
                            <input class="auth-input" id="code" type="text" name="code" placeholder="输入右侧验证码" autocomplete="off" required>
                        </div>
                        <button class="captcha-button" id="code_img" type="button" aria-label="点击刷新验证码">
                            <img src="kaptcha.jpg" alt="验证码">
                        </button>
                    </div>
                </div>

                <button class="auth-submit register-submit" id="sub_btn" type="submit">
                    <span>完成注册</span>
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6"/></svg>
                </button>
                <p class="register-note">注册即表示你同意享受来自小丁冷饮的甜蜜会员体验</p>
            </div>

            <p class="auth-switch">已经注册过？<a href="pages/user/login.jsp">立即登录</a></p>
        </form>
        <p class="auth-copyright">© 2026 ICE MOMENT · MEMBER EXPERIENCE</p>
    </section>
</main>
<script>
    (function ($) {
        $(function () {
            document.body.classList.add("is-ready");

            function setMessage(text, type) {
                var box = $(".auth-message");
                box.removeClass("is-error is-success");
                if (type) { box.addClass("is-" + type); }
                $(".errorMsg").text(text);
            }

            $("#username").blur(function () {
                var username = $.trim($(this).val());
                if (!username) { return; }
                $.getJSON("${basePath}userServlet", {
                    action: "ajaxExistsUsername",
                    username: username
                }, function (data) {
                    if (data.existsUsername) {
                        setMessage("这个用户名已经被使用了，换一个试试吧。", "error");
                    } else {
                        setMessage("用户名可以使用，继续完成注册吧。", "success");
                    }
                }).fail(function () {
                    setMessage("暂时无法检查用户名，请稍后再试。", "error");
                });
            });

            $(".password-toggle").click(function () {
                var button = $(this);
                var input = $("#" + button.data("target"));
                var isVisible = input.attr("type") === "text";
                input.attr("type", isVisible ? "password" : "text");
                button.toggleClass("is-visible", !isVisible);
                button.attr("aria-pressed", String(!isVisible));
                button.attr("aria-label", isVisible ? "显示密码" : "隐藏密码");
                input.focus();
            });

            $("#code_img").click(function () {
                $(this).find("img").attr("src", "${basePath}kaptcha.jpg?d=" + new Date().getTime());
            });

            $("#registerForm").submit(function () {
                var username = $.trim($("#username").val());
                var password = $("#password").val();
                var repwd = $("#repwd").val();
                var email = $.trim($("#email").val());
                var code = $.trim($("#code").val());

                if (!/^\w{5,12}$/.test(username)) {
                    setMessage("用户名需为 5-12 位字母、数字或下划线。", "error");
                    return false;
                }
                if (!/^\w{5,12}$/.test(password)) {
                    setMessage("密码需为 5-12 位字母、数字或下划线。", "error");
                    return false;
                }
                if (repwd !== password) {
                    setMessage("两次输入的密码不一致。", "error");
                    return false;
                }
                if (!/^[a-z\d]+(\.[a-z\d]+)*@([\da-z](-[\da-z])?)+(\.{1,2}[a-z]+)+$/i.test(email)) {
                    setMessage("请输入有效的邮箱地址。", "error");
                    return false;
                }
                if (!code) {
                    setMessage("请输入右侧验证码。", "error");
                    return false;
                }

                setMessage("", null);
                var button = $("#sub_btn");
                button.addClass("is-loading");
                button.find("span").text("正在创建");
                return true;
            });
        });
    }(jQuery));
</script>
</body>
</html>
