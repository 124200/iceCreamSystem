(function () {
    "use strict";

    var body = document.body;
    var reduceMotion = window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    var finePointer = window.matchMedia && window.matchMedia("(pointer: fine)").matches;

    function onScroll() {
        body.classList.toggle("fx-scrolled", window.pageYOffset > 14);
    }

    window.addEventListener("scroll", onScroll, false);
    onScroll();

    if (!reduceMotion && "IntersectionObserver" in window) {
        var revealItems = document.querySelectorAll(".store-hero, .store-toolbar, .store-section-head, .b_list, .cart-hero, .cart-layout > *, .orders-hero, .orders-panel, .admin-hero, .admin-panel, .account-hero__copy, .account-success-card, .store-empty, .cart-empty, .orders-empty");
        var revealObserver = new IntersectionObserver(function (entries) {
            entries.forEach(function (entry) {
                if (entry.isIntersecting) {
                    entry.target.classList.add("fx-visible");
                    revealObserver.unobserve(entry.target);
                }
            });
        }, { threshold: 0.12, rootMargin: "0px 0px -28px 0px" });

        body.classList.add("fx-ready");
        Array.prototype.forEach.call(revealItems, function (element, index) {
            element.classList.add("fx-reveal");
            element.style.setProperty("--fx-delay", ((index % 6) * 55) + "ms");
            revealObserver.observe(element);
        });
    }

    if (!reduceMotion) {
        document.addEventListener("click", function (event) {
            var host = event.target.closest && event.target.closest("button, .store-button, .cart-checkout, .account-button, .order-link, .admin-add, .admin-nav a, .cart-secondary, .store-nav a");
            if (!host || host.disabled) { return; }

            var rect = host.getBoundingClientRect();
            var ripple = document.createElement("span");
            ripple.className = "fx-ripple";
            ripple.style.left = (event.clientX - rect.left) + "px";
            ripple.style.top = (event.clientY - rect.top) + "px";
            host.classList.add("fx-ripple-host");
            host.appendChild(ripple);
            window.setTimeout(function () { ripple.remove(); }, 700);
        }, false);
    }

    if (!reduceMotion && finePointer && window.innerWidth > 900) {
        var parallaxPairs = [
            [".store-hero", ".store-hero__showcase"],
            [".cart-hero", ".cart-hero__visual"],
            [".orders-hero", ".orders-hero__visual"]
        ];

        parallaxPairs.forEach(function (pair) {
            var area = document.querySelector(pair[0]);
            var target = document.querySelector(pair[1]);
            if (!area || !target) { return; }

            area.addEventListener("mousemove", function (event) {
                var rect = area.getBoundingClientRect();
                var x = (event.clientX - rect.left) / rect.width - 0.5;
                var y = (event.clientY - rect.top) / rect.height - 0.5;
                target.style.transform = "perspective(1100px) rotateX(" + (-y * 4) + "deg) rotateY(" + (x * 5) + "deg) translate3d(" + (x * 14) + "px," + (y * 10) + "px,0)";
            }, false);

            area.addEventListener("mouseleave", function () {
                target.style.transform = "";
            }, false);
        });
    }

    function toastStack() {
        var stack = document.querySelector(".fx-toast-stack");
        if (!stack) {
            stack = document.createElement("div");
            stack.className = "fx-toast-stack";
            body.appendChild(stack);
        }
        return stack;
    }

    function showToast(title, message) {
        var toast = document.createElement("div");
        toast.className = "fx-toast";
        toast.innerHTML = '<span class="fx-toast__icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="m5 12 4 4L19 6"/></svg></span><span><strong></strong><small></small></span>';
        toast.querySelector("strong").textContent = title || "操作成功";
        toast.querySelector("small").textContent = message || "";
        toastStack().appendChild(toast);
        window.setTimeout(function () {
            toast.classList.add("is-leaving");
            window.setTimeout(function () { toast.remove(); }, 320);
        }, 2600);
    }

    window.addEventListener("ice:toast", function (event) {
        var detail = event.detail || {};
        showToast(detail.title, detail.message);
    }, false);
}());
