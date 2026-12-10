/* =========================================================
   AuthNav — Hệ thống tài khoản thu gọn ở góc trên bên phải
   ----------------------------------------------------------
   Phong cách: tối giản chuẩn GitHub
     • Dropdown phẳng, viền mảnh 1px, bo góc nhẹ, shadow tinh tế
     • Icon nét mảnh (stroke) đơn sắc xám trung tính
     • Hover trung tính (không màu mè)
   Cách dùng trong mọi trang:
       <div id="authArea" class="relative flex items-center"></div>
       <script src="auth-nav.js"></script>
   ========================================================= */
(function () {
    'use strict';

    /* Icon stroke lấy từ bộ dùng chung stroke-icons.js (nét mảnh, đơn sắc)
       — nếu file chưa load thì chuỗi rỗng, không gây lỗi */
    function svgIcon(name, cls) {
        return window.StrokeIcons ? window.StrokeIcons.svg(name, cls) : '';
    }

    /* ------- Tiện ích ------- */
    function getUser() {
        try { return JSON.parse(localStorage.getItem('user') || 'null'); }
        catch (e) { return null; }
    }
    function displayName(u) {
        if (!u) return '';
        return String(u.FullName || u.Username || u.displayName || u.name || u.email || 'Học viên').trim();
    }
    function handleName(u) {
        if (!u) return '';
        return String(u.Username || u.username || u.email || '').trim();
    }
    function isAdmin(u) {
        return !!u && String(u.Role || '').toLowerCase() === 'admin';
    }
    function initial(name) {
        var clean = name.replace(/[^\p{L}\d _-]/gu, '').trim();
        var parts = clean.split(/\s+/);
        if (parts.length >= 2) return (parts[0][0] + parts[parts.length - 1][0]).toUpperCase();
        return (clean[0] || '?').toUpperCase();
    }
    function esc(s) {
        return String(s).replace(/[&<>"']/g, function (ch) {
            return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[ch];
        });
    }

    /* ------- Dựng menu ------- */
    function menuItem(iconName, label, itemClass, isButton, href) {
        var tag = isButton ? 'button type="button" data-authnav-logout' : 'a href="' + href + '"';
        return '<' + tag + ' data-authnav-item ' +
            'class="w-full flex items-center gap-2.5 px-3 py-2 text-left text-sm font-medium text-slate-600 hover:bg-slate-100 hover:text-slate-900 transition ' + (itemClass || '') + '">' +
            '<span class="shrink-0 text-slate-400">' + svgIcon(iconName, 'w-4 h-4') + '</span>' +
            '<span class="flex-1">' + esc(label) + '</span>' +
            (isButton ? '</button>' : '</a>');
    }

    function buildHtml(user) {
        /* Avatar đơn sắc — nền tối, chữ trắng (chuẩn GitHub) */
        var avatar = function (size) {
            if (user) {
                return '<span class="' + size + ' rounded-full bg-slate-800 text-white flex items-center justify-center font-semibold truncate ring-1 ring-slate-900/10">' +
                    esc(initial(displayName(user))) + '</span>';
            }
            return '<span class="' + size + ' rounded-full bg-white border border-slate-300 flex items-center justify-center text-slate-400">' +
                svgIcon('user', 'w-4 h-4') + '</span>';
        };

        if (user) {
            var name = displayName(user);
            var handle = handleName(user);
            return (
                '<button type="button" data-authnav-toggle aria-haspopup="true" aria-expanded="false" ' +
                    'title="Tài khoản: ' + esc(name) + '" ' +
                    'class="flex items-center gap-1 rounded-full pl-0.5 pr-1 py-0.5 border border-transparent hover:border-slate-300 hover:bg-slate-100 focus:outline-none focus-visible:ring-2 focus-visible:ring-slate-300 transition">' +
                    avatar('w-9 h-9') +
                    '<span class="hidden sm:block text-slate-400">' + svgIcon('chevron-down', 'w-3 h-3') + '</span>' +
                '</button>' +
                '<div data-authnav-menu class="hidden absolute right-0 top-full mt-2 w-60 rounded-xl border border-slate-200 bg-white shadow-lg shadow-slate-900/5 z-[70] overflow-hidden" role="menu">' +
                    '<div class="px-3.5 py-3 border-b border-slate-100">' +
                        '<p class="text-sm font-semibold text-slate-900 truncate">' + esc(name) + '</p>' +
                        '<div class="flex items-center gap-2 mt-0.5">' +
                            '<span class="text-xs text-slate-400 truncate">@' + esc(handle || 'người dùng') + '</span>' +
                            '<span class="ml-auto px-2 py-px rounded-full border border-slate-200 bg-white text-[10px] font-semibold text-slate-500">' +
                                esc(isAdmin(user) ? 'Admin' : 'Học viên') + '</span>' +
                        '</div>' +
                    '</div>' +
                    '<nav class="p-1">' +
                        menuItem('user', 'Trang cá nhân', '', false, 'profile.html') +
                        menuItem('settings', 'Cài đặt', '', false, 'profile.html#muc-tieu') +
                        (isAdmin(user) ? menuItem('briefcase', 'Quản lý', '', false, 'admin.html') : '') +
                    '</nav>' +
                    '<div class="border-t border-slate-100 p-1">' +
                        menuItem('log-out', 'Đăng xuất', '', true) +
                    '</div>' +
                '</div>'
            );
        }

        /* Chưa đăng nhập: icon tài khoản thu gọn → menu đăng nhập / đăng ký */
        return (
            '<button type="button" data-authnav-toggle aria-haspopup="true" aria-expanded="false" title="Tài khoản" ' +
                'class="w-9 h-9 rounded-full bg-white border border-slate-300 text-slate-500 flex items-center justify-center hover:text-slate-900 hover:bg-slate-50 focus:outline-none focus-visible:ring-2 focus-visible:ring-slate-300 transition">' +
                svgIcon('user', 'w-4 h-4') +
            '</button>' +
            '<div data-authnav-menu class="hidden absolute right-0 top-full mt-2 w-56 rounded-xl border border-slate-200 bg-white shadow-lg shadow-slate-900/5 z-[70] overflow-hidden" role="menu">' +
                '<div class="px-3.5 py-3 border-b border-slate-100">' +
                    '<p class="text-sm font-semibold text-slate-900">Bạn chưa đăng nhập</p>' +
                    '<p class="text-xs text-slate-400 mt-0.5">Đăng nhập để lưu lộ trình học.</p>' +
                '</div>' +
                '<nav class="p-1">' +
                    menuItem('log-in', 'Đăng nhập', '', false, 'login.html') +
                    menuItem('user-plus', 'Đăng ký miễn phí', '', false, 'register.html') +
                '</nav>' +
            '</div>'
        );
    }

    /* ------- Mount & sự kiện ------- */
    function closeAll() {
        document.querySelectorAll('[data-authnav-menu]').forEach(function (m) { m.classList.add('hidden'); });
        document.querySelectorAll('[data-authnav-toggle]').forEach(function (t) { t.setAttribute('aria-expanded', 'false'); });
    }

    function mount() {
        var containers = document.querySelectorAll('#authArea');
        if (!containers.length) return;
        var user = getUser();

        containers.forEach(function (area) {
            area.classList.add('relative');
            area.innerHTML = buildHtml(user);

            var toggle = area.querySelector('[data-authnav-toggle]');
            var menu = area.querySelector('[data-authnav-menu]');
            if (!toggle || !menu) return;

            toggle.addEventListener('click', function (e) {
                e.stopPropagation();
                var willOpen = menu.classList.contains('hidden');
                closeAll();
                if (willOpen) {
                    menu.classList.remove('hidden');
                    toggle.setAttribute('aria-expanded', 'true');
                }
            });

            var logout = menu.querySelector('[data-authnav-logout]');
            if (logout) {
                logout.addEventListener('click', function () {
                    localStorage.removeItem('user');
                    window.location.href = 'index.html';
                });
            }
        });

        document.addEventListener('click', function (e) {
            if (!e.target.closest('#authArea')) closeAll();
        });
        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape') closeAll();
        });
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', mount);
    } else {
        mount();
    }
})();
