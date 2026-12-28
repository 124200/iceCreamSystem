<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>会员登录 | 甜蜜冰坊</title>

    <%-- 静态包含 base 标签、公共样式和 jQuery --%>
    <%@ include file="/pages/common/head.jsp" %>
    <link type="text/css" rel="stylesheet" href="static/css/login.css">
</head>
<body class="login-page">
<div class="login-page__backdrop" aria-hidden="true"></div>
<canvas class="visual-canvas" id="visualCanvas" aria-hidden="true"></canvas>
<div class="lux-aurora" aria-hidden="true">
    <span></span>
    <span></span>
    <span></span>
</div>
<div class="cursor-glow" id="cursorGlow" aria-hidden="true"></div>

<main class="auth-shell" id="authShell">
    <section class="auth-visual" aria-label="冰淇淋品牌介绍">
        <div class="auth-brand auth-brand--ice">
            <span class="brand-mark" aria-hidden="true">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">
                    <path d="M6.8 9.5a5.2 5.2 0 0 1 10.4 0v.7H6.8v-.7Z"/>
                    <path d="m7.1 10.2 4.9 9.2 4.9-9.2H7.1Z"/>
                    <path d="M8.4 13h7.2M9.4 15.6h5.2"/>
                </svg>
            </span>
            <span class="brand-copy">
                <strong>ICE MOMENT</strong>
                <small>甜蜜冰坊</small>
            </span>
        </div>

        <div class="visual-scene" id="visualScene" aria-hidden="true">
            <span class="visual-orbit"></span>
            <span class="visual-orbit visual-orbit--inner"></span>
            <div class="ice-showcase">
                <div class="ice-product ice-product--main">
                    <img src="static/img/旋风杯.jpg" alt="">
                </div>
                <div class="ice-product ice-product--left">
                    <img src="static/img/火炬.jpg" alt="">
                </div>
                <div class="ice-product ice-product--right">
                    <img src="static/img/随芯脆.jpg" alt="">
                </div>
                <span class="ice-spark ice-spark--one"></span>
                <span class="ice-spark ice-spark--two"></span>
            </div>
        </div><div class="auth-visual__content">
            <p class="auth-kicker">ARTISAN ICE CREAM</p>
            <h1>把夏天，<br><em>装进这一口清甜。</em></h1>
            <p class="auth-description">
                甄选人气冰淇淋与冰爽甜品，为每一次相聚留下清凉又甜蜜的味道。
            </p>
            <div class="auth-features" aria-label="会员特色">
                <span class="auth-feature">人气爆款</span>
                <span class="auth-feature">冰爽直达</span>
                <span class="auth-feature">会员专享</span>
            </div>
        </div>

        <div class="auth-visual__footer">
            <a class="auth-back-link" href="index.jsp">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true">
                    <path d="M19 12H5M11 18l-6-6 6-6"/>
                </svg>
                返回甜品首页
            </a>
            <span>SWEET · FROZEN · HAPPY</span>
        </div>
    </section>

    <section class="auth-panel" aria-label="会员登录">
        <div class="auth-card">
            <p class="auth-card__eyebrow">SWEET MEMBER CLUB</p>
            <h2>欢迎回来</h2>
            <p class="auth-card__subtitle">登录会员账户，解锁你的专属冰爽福利。</p>

            <div class="auth-message ${empty requestScope.msg ? '' : 'is-error'}" role="status">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true">
                    <circle cx="12" cy="12" r="9"></circle>
                    <path d="M12 11v5M12 8h.01"></path>
                </svg>
                <span class="errorMsg">
                    ${empty requestScope.msg ? "登录后即可继续选购与下单" : requestScope.msg}
                </span>
            </div>

            <form class="auth-form" action="userServlet" method="post" id="loginForm">
                <input type="hidden" name="action" value="login">

                <div class="auth-field">
                    <label for="username">用户名称</label>
                    <div class="auth-input-wrap">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true">
                            <circle cx="12" cy="8" r="4"></circle>
                            <path d="M4.5 20c.8-4 3.3-6 7.5-6s6.7 2 7.5 6"></path>
                        </svg>
                        <input class="auth-input"
                               id="username"
                               type="text"
                               name="username"
                               placeholder="请输入用户名"
                               value="${requestScope.username}"
                               autocomplete="username"
                               required
                               autofocus>
                    </div>
                </div>

                <div class="auth-field">
                    <label for="password">用户密码</label>
                    <div class="auth-input-wrap">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true">
                            <rect x="5" y="10" width="14" height="10" rx="2"></rect>
                            <path d="M8 10V7a4 4 0 0 1 8 0v3M12 14v2"></path>
                        </svg>
                        <input class="auth-input"
                               id="password"
                               type="password"
                               name="password"
                               placeholder="请输入密码"
                               autocomplete="current-password"
                               required>
                        <button class="password-toggle"
                                id="passwordToggle"
                                type="button"
                                aria-label="显示密码"
                                aria-pressed="false">
                            <svg class="eye-on" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true">
                                <path d="M2.5 12s3.5-6 9.5-6 9.5 6 9.5 6-3.5 6-9.5 6-9.5-6-9.5-6Z"></path>
                                <circle cx="12" cy="12" r="2.5"></circle>
                            </svg>
                            <svg class="eye-off" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true">
                                <path d="m3 3 18 18M10.6 6.2A9.8 9.8 0 0 1 12 6c6 0 9.5 6 9.5 6a16.7 16.7 0 0 1-3.1 3.8M6.2 6.2C3.8 7.8 2.5 12 2.5 12s3.5 6 9.5 6a9.3 9.3 0 0 0 3.1-.5"></path>
                                <path d="M9.9 9.9a3 3 0 0 0 4.2 4.2"></path>
                            </svg>
                        </button>
                    </div>
                </div>

                <button class="auth-submit" id="submitButton" type="submit">
                    <span>登录账户</span>
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" aria-hidden="true">
                        <path d="M5 12h14M13 6l6 6-6 6"></path>
                    </svg>
                </button>
            </form>

            <p class="auth-switch">
                还没有会员账户？
                <a href="pages/user/regist.jsp">立即注册</a>
            </p>
        </div>

        <p class="auth-copyright">© 2026 ICE MOMENT · SWEET EXPERIENCE</p>
    </section>
</main>

<script>
    (function () {
        var root = document.documentElement;
        var password = document.getElementById("password");
        var passwordToggle = document.getElementById("passwordToggle");
        var loginForm = document.getElementById("loginForm");
        var submitButton = document.getElementById("submitButton");
        var authShell = document.getElementById("authShell");
        var visualScene = document.getElementById("visualScene");
        var canvas = document.getElementById("visualCanvas");
        var reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
        var finePointer = window.matchMedia("(pointer: fine)").matches;

        document.body.classList.add("is-ready");

        passwordToggle.addEventListener("click", function () {
            var isVisible = password.type === "text";
            password.type = isVisible ? "password" : "text";
            passwordToggle.classList.toggle("is-visible", !isVisible);
            passwordToggle.setAttribute("aria-pressed", String(!isVisible));
            passwordToggle.setAttribute("aria-label", isVisible ? "显示密码" : "隐藏密码");
            password.focus();
        });

        loginForm.addEventListener("submit", function () {
            submitButton.classList.add("is-loading");
            submitButton.querySelector("span").textContent = "正在登录";
        });

        if (!reducedMotion && finePointer) {
            document.addEventListener("mousemove", function (event) {
                root.style.setProperty("--cursor-x", event.clientX + "px");
                root.style.setProperty("--cursor-y", event.clientY + "px");

                if (window.innerWidth > 980) {
                    var shellRect = authShell.getBoundingClientRect();
                    var x = (event.clientX - shellRect.left) / shellRect.width - 0.5;
                    var y = (event.clientY - shellRect.top) / shellRect.height - 0.5;
                    authShell.style.transform = "perspective(1600px) rotateX(" + (-y * 1.15) + "deg) rotateY(" + (x * 1.35) + "deg)";
                    visualScene.style.transform = "translate3d(" + (x * 18) + "px," + (y * 14) + "px,0)";
                }
            });

            authShell.addEventListener("mouseleave", function () {
                authShell.style.transform = "";
                visualScene.style.transform = "";
            });
        }

        if (canvas && !reducedMotion) {
            var context = canvas.getContext("2d");
            var particles = [];
            var animationFrame;
            var width = window.innerWidth;
            var height = window.innerHeight;

            function createParticle() {
                var isSweet = Math.random() > 0.58;
                return {
                    x: Math.random() * width,
                    y: Math.random() * height,
                    radius: Math.random() * 1.35 + 0.45,
                    vx: (Math.random() - 0.5) * 0.22,
                    vy: (Math.random() - 0.5) * 0.22,
                    alpha: Math.random() * 0.45 + 0.16,
                    color: isSweet ? "255, 184, 210" : "126, 229, 211"
                };
            }

            function resizeCanvas() {
                var ratio = Math.min(window.devicePixelRatio || 1, 2);
                width = window.innerWidth;
                height = window.innerHeight;
                canvas.width = width * ratio;
                canvas.height = height * ratio;
                canvas.style.width = width + "px";
                canvas.style.height = height + "px";
                context.setTransform(ratio, 0, 0, ratio, 0, 0);

                var count = width < 760 ? 28 : Math.min(72, Math.round(width / 20));
                particles = [];
                for (var i = 0; i < count; i += 1) {
                    particles.push(createParticle());
                }
            }

            function drawParticles() {
                context.clearRect(0, 0, width, height);

                for (var i = 0; i < particles.length; i += 1) {
                    var particle = particles[i];
                    particle.x += particle.vx;
                    particle.y += particle.vy;

                    if (particle.x < -10) particle.x = width + 10;
                    if (particle.x > width + 10) particle.x = -10;
                    if (particle.y < -10) particle.y = height + 10;
                    if (particle.y > height + 10) particle.y = -10;

                    context.beginPath();
                    context.arc(particle.x, particle.y, particle.radius, 0, Math.PI * 2);
                    context.fillStyle = "rgba(" + particle.color + "," + particle.alpha + ")";
                    context.fill();

                    for (var j = i + 1; j < particles.length; j += 1) {
                        var other = particles[j];
                        var dx = particle.x - other.x;
                        var dy = particle.y - other.y;
                        var distance = Math.sqrt(dx * dx + dy * dy);

                        if (distance < 118) {
                            context.beginPath();
                            context.moveTo(particle.x, particle.y);
                            context.lineTo(other.x, other.y);
                            context.strokeStyle = "rgba(105, 190, 162," + ((1 - distance / 118) * 0.09) + ")";
                            context.lineWidth = 0.6;
                            context.stroke();
                        }
                    }
                }

                animationFrame = window.requestAnimationFrame(drawParticles);
            }

            resizeCanvas();
            drawParticles();
            window.addEventListener("resize", resizeCanvas);

            document.addEventListener("visibilitychange", function () {
                if (document.hidden) {
                    window.cancelAnimationFrame(animationFrame);
                } else {
                    animationFrame = window.requestAnimationFrame(drawParticles);
                }
            });
        }
    }());
</script>
</body>
</html>

