/* =========================================================
   PasswordEye — nút con mắt hiện/ẩn mật khẩu (tối giản chuẩn GitHub)
   Cách dùng: bọc input trong div.relative rồi thêm nút:
     <button type="button" data-eye="idInput" title="Hiện mật khẩu">
        <span data-eye-on>  [svg con mắt]  </span>
        <span data-eye-off class="hidden"> [svg mắt gạch chéo] </span>
     </button>
   Chỉ cần <script src="password-eye.js"></script> cuối trang.
========================================================= */
(function () {
    'use strict';

    function toggle(btn) {
        var input = document.getElementById(btn.getAttribute('data-eye'));
        if (!input) return;
        var show = input.type === 'password';
        input.type = show ? 'text' : 'password';

        var label = show ? 'Ẩn mật khẩu' : 'Hiện mật khẩu';
        btn.setAttribute('title', label);
        btn.setAttribute('aria-label', label);

        var onIcon = btn.querySelector('[data-eye-on]');
        var offIcon = btn.querySelector('[data-eye-off]');
        if (onIcon) onIcon.classList.toggle('hidden', show);    // đang hiện -> đổi sang mắt bị che
        if (offIcon) offIcon.classList.toggle('hidden', !show);
    }

    function mount() {
        document.querySelectorAll('button[data-eye]').forEach(function (btn) {
            if (btn.dataset.pweyeBound) return;
            btn.dataset.pweyeBound = '1';
            btn.addEventListener('click', function (e) {
                e.preventDefault();
                toggle(btn);
            });
        });
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', mount);
    } else {
        mount();
    }
})();
