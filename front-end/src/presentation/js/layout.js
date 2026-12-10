// Phần dùng chung của mọi trang: thanh menu, chân trang, nút hiện mật khẩu, hiệu ứng, bảng thành tích.
(function () {
    const OT = window.OT = {};

    OT.SUBJECTS = [
        ['Toán', 'TOÁN'], ['Ngữ văn', 'VĂN'], ['Tiếng Anh', 'ANH'], ['Vật lý', 'LÝ'],
        ['Hóa học', 'HÓA'], ['Sinh học', 'SINH'], ['Địa lý', 'ĐỊA'], ['Lịch sử', 'SỬ']
    ];
    // Các kỳ thi mà hệ thống có đề luyện (cột Exams.ExamType).
    OT.EXAMS = {
        SPT: { menu: 'ĐGNL Sư phạm', ten: 'Đánh giá năng lực Trường ĐH Sư phạm Hà Nội', tat: 'SPT' },
        HSA: { menu: 'ĐGNL Hà Nội', ten: 'Đánh giá năng lực ĐHQG Hà Nội', tat: 'HSA' },
        VACT: { menu: 'ĐGNL TP.HCM', ten: 'Đánh giá năng lực ĐHQG TP.HCM', tat: 'V-ACT' },
        TSA: { menu: 'ĐGTD Bách khoa', ten: 'Đánh giá tư duy ĐH Bách khoa Hà Nội', tat: 'TSA' },
        CD: { menu: 'Chuyên đề', ten: 'Luyện đề theo môn', tat: 'Chuyên đề' }
    };
    OT.QUESTION_TYPES = { TN: 'Trắc nghiệm', DS: 'Đúng / Sai', NG: 'Trả lời ngắn', TL: 'Tự luận' };
    OT.money = v => Number(v).toLocaleString('vi-VN') + ' đ';
    OT.num = v => Number(v || 0).toLocaleString('vi-VN', { maximumFractionDigits: 2 });
    OT.abbr = function (subject) {
        const s = OT.SUBJECTS.find(x => x[0] === subject);
        return s ? s[1] : 'ĐGNL';
    };
    OT.esc = function (text) {
        return String(text == null ? '' : text).replace(/[&<>"']/g, ch => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[ch]));
    };
    OT.user = function () {
        try { return JSON.parse(localStorage.getItem('user') || 'null'); } catch (e) { return null; }
    };
    OT.isAdmin = function () {
        const u = OT.user();
        return !!u && String(u.Role || '').toLowerCase() === 'admin';
    };
    OT.logout = function () {
        localStorage.removeItem('user');
        window.location.href = 'index.html';
    };

    // Gom câu hỏi thành bộ đề theo mã đề.
    OT.groupSets = function (questions) {
        const groups = new Map();
        for (const q of questions) {
            const code = (q.ExamCode || '').trim() || 'Bộ đề chung';
            if (!groups.has(code)) groups.set(code, { code, subject: (q.SubjectCategory || '').trim() || 'Chung', count: 0 });
            groups.get(code).count++;
        }
        return [...groups.values()];
    };

    // Gọi API: tự gắn token của người đang đăng nhập. Token hết hạn (401) thì đăng xuất và mời đăng nhập lại.
    // Địa chỉ API: cùng máy đang phục vụ giao diện, cổng 8000. Mở trang từ điện thoại trong cùng mạng LAN
    // (http://192.168.x.x:5500) thì cũng gọi đúng máy chủ, không phải sửa mã. Có thể đặt window.OT_API_BASE để chỉ định khác.
    OT.API = window.OT_API_BASE || (/^https?:$/.test(location.protocol) && location.hostname
        ? location.protocol + '//' + location.hostname + ':8000/api' : 'http://localhost:8000/api');
    OT.authHeaders = function (extra) {
        const u = OT.user();
        return Object.assign({}, extra || {}, u && u.AccessToken ? { 'Authorization': 'Bearer ' + u.AccessToken } : {});
    };
    // Lỗi do FastAPI trả dạng {"detail": "..."} (hoặc danh sách lỗi kiểm tra dữ liệu): chỉ lấy câu thông báo.
    OT.errorText = function (text) {
        try {
            const d = JSON.parse(text).detail;
            if (typeof d === 'string') return d;
            if (Array.isArray(d)) return d.map(x => x.msg || '').filter(Boolean).join('; ');
        } catch (e) { /* không phải JSON: giữ nguyên chuỗi */ }
        return text;
    };

    OT.api = async function (path, options) {
        const opt = Object.assign({}, options || {});
        opt.headers = OT.authHeaders(opt.headers);
        const res = await fetch(OT.API + path, opt);
        if (res.status === 401 && OT.user()) {
            localStorage.removeItem('user');
            alert('Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại.');
            window.location.href = 'login.html';
            throw new Error('Phiên đăng nhập đã hết hạn.');
        }
        if (!res.ok) throw new Error(OT.errorText(await res.text()) || ('Lỗi máy chủ ' + res.status));
        return res.status === 204 ? null : res.json();
    };

    // Gọi API không cần token (đăng nhập, đăng ký, đổi mật khẩu). Máy chủ trả JSON hoặc một chuỗi thông báo.
    OT.authRequest = async function (endpoint, method, data) {
        const options = { method: method || 'GET', headers: { 'Content-Type': 'application/json' } };
        if (data) options.body = JSON.stringify(data);
        const response = await fetch(OT.API + '/' + endpoint, options);
        if (!response.ok) throw new Error(OT.errorText(await response.text()) || 'Đã có lỗi xảy ra từ máy chủ.');
        const contentType = response.headers.get('content-type');
        return contentType && contentType.includes('application/json') ? response.json() : response.text();
    };

    // Gửi dữ liệu dạng JSON kèm token (POST, PUT, DELETE).
    OT.sendJson = function (path, method, body) {
        return OT.api(path, { method, headers: { 'Content-Type': 'application/json' }, body: body ? JSON.stringify(body) : undefined });
    };

    // Cửa vào chung của các trang quản trị: chưa đăng nhập thì sang trang đăng nhập, không phải admin thì báo từ chối
    // trong ô #deniedBox, đúng quyền thì chạy onAllowed. Quyền thật vẫn do máy chủ kiểm tra ở từng API.
    OT.requireAdmin = function (onAllowed) {
        if (!OT.user()) { window.location.href = 'login.html'; return; }
        if (OT.isAdmin()) { onAllowed(); return; }
        const box = document.getElementById('deniedBox');
        box.className = 'bg-red-50 border border-red-200 text-red-700 rounded-2xl p-6 text-center';
        box.innerHTML = `<p class="font-bold">Bạn không có quyền admin.</p>
            <p class="text-sm mt-1">Vui lòng đăng nhập bằng tài khoản admin.</p>
            <a href="login.html" class="inline-block mt-3 px-4 py-2 rounded-lg text-sm font-bold text-white bg-brand-600 hover:bg-brand-700 transition">Đăng nhập</a>`;
    };

    // Hiện thông báo trong một ô: đổi nội dung và màu chữ theo loại ('success', 'error', còn lại là đang xử lý),
    // giữ nguyên các lớp trình bày (canh lề, cỡ chữ) đã đặt sẵn trong HTML.
    const MESSAGE_COLORS = { success: 'text-emerald-600', error: 'text-red-600', info: 'text-brand-600' };
    OT.setMessage = function (el, text, type) {
        if (!el) return;
        el.textContent = text;
        el.classList.remove('text-slate-500', ...Object.values(MESSAGE_COLORS));
        el.classList.add('font-medium', MESSAGE_COLORS[type] || MESSAGE_COLORS.info);
    };

    // Ảnh minh họa câu hỏi (Cloudinary). Chỉ nhận đường dẫn https để tránh chèn mã lạ.
    // Ảnh trên Cloudinary có địa chỉ https://; ảnh lưu trên máy chủ là /uploads/... nên ghép với địa chỉ back-end.
    OT.imageSrc = function (url) {
        if (/^https:\/\//i.test(url || '')) return url;
        if (/^\/uploads\/cau-hoi\/[0-9a-f]{32}\.(png|jpg|gif|webp)$/.test(url || '')) return OT.API.replace(/\/api$/, '') + url;
        return '';
    };
    OT.imageHtml = function (url, maxHeight) {
        const src = OT.imageSrc(url);
        if (!src) return '';
        return `<img src="${OT.esc(src)}" alt="Hình minh họa câu hỏi" loading="lazy" class="mb-3 ${maxHeight} w-auto max-w-full rounded-xl border border-slate-200 bg-white">`;
    };

    // Lịch sử làm bài lưu trong CSDL (bảng ExamResults); trang Kho đề dùng để hiện điểm cao nhất mỗi bộ đề.
    let history = [];
    OT.loadHistory = async function () {
        if (!OT.user()) return [];
        try { history = await OT.api('/Exam/history'); } catch (e) { history = []; }
        return history;
    };
    OT.bestOf = function (code) {
        const mine = history.filter(x => x.ExamCode === code);
        if (!mine.length) return null;
        const best = mine.reduce((a, b) => (b.ScorePercentage > a.ScorePercentage ? b : a));
        return { score: best.ScorePercentage, times: mine.length };
    };
    OT.fmtTime = function (iso) {
        if (!iso) return '';
        const d = new Date(iso);
        return d.toLocaleDateString('vi-VN') + ' ' + d.toLocaleTimeString('vi-VN', { hour: '2-digit', minute: '2-digit' });
    };
    OT.fmtDuration = function (s) {
        if (!s) return '–';
        return Math.floor(s / 60) + ' phút ' + String(s % 60).padStart(2, '0') + ' giây';
    };

    // Ảnh bìa bộ đề: tờ đề và ký hiệu riêng của từng môn, vẽ bằng SVG do nhóm tự làm.
    const COVER = {
        'Toán': ['#fee2e2', '#b91c1c', '∑'], 'Ngữ văn': ['#fee2e2', '#b91c1c', 'Văn'], 'Tiếng Anh': ['#ede9fe', '#6d28d9', 'Aa'], 'Vật lý': ['#cffafe', '#0e7490', 'Lý'],
        'Hóa học': ['#fef3c7', '#b45309', 'Hóa'], 'Sinh học': ['#d1fae5', '#047857', 'Sinh'], 'Địa lý': ['#fee2e2', '#b91c1c', 'Địa'], 'Lịch sử': ['#ffedd5', '#c2410c', 'Sử'],
        'Tổng hợp': ['#ffe6d5', '#bd4711', 'ĐGNL']
    };
    // Ảnh bìa theo môn: ảnh học sinh, sinh viên Việt Nam (Pexels, xem assets/img/NGUON_ANH.md).
    // Ảnh lỗi thì tự gỡ, còn lại hình vẽ SVG bên dưới.
    const anh = (...t) => t.map(x => 'sv-' + x + '.jpg');
    OT.SUBJECT_IMG = {
        'Toán': anh('lam-bai-trong-lop', 'tu-hoc', 'ban-hoc-lop', 'may-tinh'),
        'Ngữ văn': anh('ao-dai-so-tay', 'ao-dai-cua-so', 'doc-so-tay', 'doc-sach-thu-vien'),
        'Tiếng Anh': anh('hoc-tieng-anh', 'doi-ban-doc-sach', 'doi-ban-bang-phan', 'trao-doi-lop-hoc'),
        'Vật lý': anh('tu-hoc', 'ban-hoc-lop', 'trao-doi-lop-hoc', 'lam-bai-trong-lop'),
        'Hóa học': anh('may-tinh', 'doi-ban-bang-phan', 'hanh-lang-truong', 'doi-ban-doc-sach'),
        'Sinh học': anh('doi-ban-san-truong', 'nhom-ao-dai', 'truoc-cong-truong', 'ban-be-lang-son'),
        'Địa lý': anh('ban-be-lang-son', 'hanh-lang-truong', 'cong-truong-xe-may', 'tot-nghiep-thpt-tam-nong'),
        'Lịch sử': anh('nhan-khen-thuong', 'ao-dai-bang-xanh', 'doc-sach-thu-vien', 'hieu-sach'),
        'Tổng hợp': anh('tung-mu-tot-nghiep', 'ba-ban-tot-nghiep', 'dai-hoc-uel', 'le-tot-nghiep-hn')
    };
    // Một môn có thể có nhiều ảnh: thẻ thứ n lấy ảnh thứ n (quay vòng), nhờ vậy các thẻ cùng môn không giống hệt nhau.
    OT.subjectImage = function (subject, n) {
        const list = [].concat(OT.SUBJECT_IMG[subject] || []);
        return list.length ? '../assets/img/' + list[(n || 0) % list.length] : '';
    };
    OT.cover = function (subject, n) {
        const c = COVER[subject] || ['#f1f5f9', '#475569', 'Đề'];
        const img = OT.subjectImage(subject, n);
        const pos = ['50% 50%', '25% 40%', '75% 55%', '50% 20%', '50% 80%'][(n || 0) % 5];
        const photo = img ? `<img src="${img}" alt="Ảnh minh họa môn ${OT.esc(subject)}" style="object-position:${pos}" loading="lazy" onerror="this.remove()"><span class="set-chip" style="color:${c[1]}">${OT.esc(subject === 'Tổng hợp' ? 'TỔNG HỢP' : OT.abbr(subject))}</span>` : '';
        return `<div class="set-img${img ? ' set-photo' : ''}" style="background:${c[0]}">${photo}<svg viewBox="0 0 160 120" role="img" aria-label="Môn ${OT.esc(subject)}">
            <rect x="34" y="10" width="92" height="104" rx="8" fill="#fff" stroke="${c[1]}" stroke-width="3"/>
            <text x="80" y="58" text-anchor="middle" font-family="Poppins, sans-serif" font-weight="700" font-size="28" fill="${c[1]}">${OT.esc(c[2])}</text>
            <path d="M50 76h60M50 88h60M50 100h36" stroke="${c[1]}" stroke-width="4" stroke-linecap="round" opacity=".45"/>
            <circle cx="126" cy="96" r="16" fill="${c[1]}"/><path d="M119 96l5 5 9-10" stroke="#fff" stroke-width="3.5" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
        </svg></div>`;
    };

    const LOGO = '<span class="inline-flex w-10 h-10 items-center justify-center rounded-xl bg-brand-600 text-white shadow-sm"><svg viewBox="0 0 24 24" class="w-6 h-6" fill="currentColor"><path d="M12 2l9 6-9 6-9-6 9-6zm0 8.5l9 5.5-9 6-9-5.5 9-5.5z"/></svg></span>';

    // Menu: mỗi kỳ thi có một danh sách thả xuống.
    function menuItems() {
        const exam = k => ({
            id: k.toLowerCase(), ten: OT.EXAMS[k].menu, con: [
                ['Giới thiệu kỳ thi', 'ky-thi.html?loai=' + k],
                ['Thi thử miễn phí', 'ky-thi.html?loai=' + k + '#thi-thu'],
                ['Đề luyện ' + OT.EXAMS[k].tat, 'kho-de-thi.html?loai=' + k, true],
                ['Sách ôn thi', 'sach.html?loai=' + k]
            ]
        });
        const items = [
            { id: 'index', ten: 'Trang chủ', href: 'index.html' },
            exam('HSA'), exam('VACT'), exam('TSA'), exam('SPT'),
            { id: 'kho', ten: 'Kho đề', href: 'kho-de-thi.html', auth: true },
            { id: 'sach', ten: 'Sách', href: 'sach.html' },
            { id: 'them', ten: 'Thêm', con: [['Bảng thành tích', 'index.html#bang-thanh-tich'], ['Tin tức ôn thi', 'index.html#tin-tuc']] }
        ];
        if (OT.user()) items[items.length - 1].con.push(['Lịch sử làm bài', 'lich-su.html']);
        if (OT.isAdmin()) items.push({ id: 'admin', ten: 'Quản trị', href: 'admin.html' });
        return items;
    }

    // Thanh tab chung của các trang quản trị: câu hỏi, bộ đề, người dùng.
    OT.renderAdminTabs = function () {
        const host = document.getElementById('adminTabs');
        if (!host || !OT.isAdmin()) return;
        const page = document.body.getAttribute('data-admin-tab') || '';
        host.innerHTML = [['cau-hoi', 'Câu hỏi', 'admin.html'], ['de-thi', 'Bộ đề', 'de-thi.html'], ['cham-bai', 'Chấm tự luận', 'cham-bai.html'], ['lien-he', 'Tư vấn & thi thử', 'lien-he.html'], ['nguoi-dung', 'Người dùng', 'nguoi-dung.html']].map(t =>
            `<a href="${t[2]}" class="px-4 py-2 rounded-full text-sm font-semibold transition ${t[0] === page ? 'bg-brand-600 text-white' : 'bg-white text-slate-700 border border-slate-200 hover:text-brand-600'}">${t[1]}</a>`).join('');
        host.className = 'flex flex-wrap gap-2 mb-6';
    };

    OT.renderHeader = function () {
        const host = document.getElementById('siteHeader');
        if (!host) return;
        const page = document.body.getAttribute('data-page') || '';
        const loai = (new URLSearchParams(location.search).get('loai') || '').toLowerCase();
        const u = OT.user();
        const name = u ? (u.FullName || u.Username || '') : '';
        const auth = a => a ? ' data-require-auth' : '';
        const isActive = it => it.id === page || (it.id === loai && page === 'ky-thi');
        const chevron = '<svg viewBox="0 0 20 20" class="w-3.5 h-3.5 opacity-60" fill="currentColor"><path d="M5.5 7.5L10 12l4.5-4.5z"/></svg>';
        const desktop = it => {
            const cls = `flex items-center gap-1 px-2.5 py-2 rounded-lg transition ${isActive(it) ? 'text-brand-600 font-bold' : 'text-slate-800 hover:text-brand-600'}`;
            if (!it.con) return `<a href="${it.href}"${auth(it.auth)} class="${cls}">${it.ten}</a>`;
            return `<div class="nav-drop"><button type="button" class="${cls}" aria-haspopup="true">${it.ten}${chevron}</button>
                <div class="nav-panel">${it.con.map(c => `<a href="${c[1]}"${auth(c[2])}>${c[0]}</a>`).join('')}</div></div>`;
        };
        const mobile = it => !it.con
            ? `<a href="${it.href}"${auth(it.auth)} class="block px-3 py-2 rounded-lg ${isActive(it) ? 'text-brand-600 font-bold' : ''}">${it.ten}</a>`
            : `<details${isActive(it) ? ' open' : ''}><summary class="px-3 py-2 rounded-lg cursor-pointer ${isActive(it) ? 'text-brand-600 font-bold' : ''}">${it.ten}</summary>
                <div class="pl-4">${it.con.map(c => `<a href="${c[1]}"${auth(c[2])} class="block px-3 py-1.5 text-slate-600">${c[0]}</a>`).join('')}</div></details>`;
        const right = u ? `
            <div id="headerUserBox" class="flex items-center gap-2">
                <a href="profile.html" class="flex items-center gap-2 group" title="Trang cá nhân">
                    <span class="hidden sm:inline-flex w-9 h-9 items-center justify-center rounded-full bg-brand-100 text-brand-700 font-bold text-sm group-hover:bg-brand-600 group-hover:text-white transition" title="${OT.esc(name)}">${OT.esc(name.trim().charAt(0).toUpperCase())}</span>
                    <b id="headerUserName" class="hidden 2xl:inline text-sm text-slate-700 group-hover:text-brand-600 max-w-[9rem] truncate">${OT.esc(name)}</b>
                </a>
                <button id="headerLogoutBtn" type="button" class="px-4 py-2 rounded-full text-sm font-semibold text-brand-600 border border-brand-200 hover:bg-brand-50 transition whitespace-nowrap">Đăng xuất</button>
            </div>` : `
            <a id="headerRegisterBtn" href="register.html" class="hidden sm:inline-block px-4 py-2 rounded-full text-sm font-semibold text-brand-600 border border-brand-300 hover:bg-brand-50 transition whitespace-nowrap">Đăng ký</a>
            <a id="headerLoginBtn" href="login.html" class="px-4 py-2 rounded-full text-sm font-semibold text-white bg-accent-500 hover:bg-accent-600 shadow-sm transition whitespace-nowrap">Đăng nhập</a>`;
        host.className = 'sticky top-0 z-50';
        host.innerHTML = `
        <header class="bg-white/95 backdrop-blur border-b border-slate-200 shadow-sm">
            <div class="max-w-[84rem] mx-auto px-4 sm:px-6 h-[72px] flex items-center justify-between gap-3">
                <div class="flex items-center gap-1 sm:gap-4 min-w-0">
                    <button id="menuBtn" type="button" aria-label="Mở menu" aria-expanded="false" class="xl:hidden p-2 -ml-2 rounded-lg text-brand-600 hover:bg-brand-50">
                        <svg viewBox="0 0 24 24" class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M4 7h16M4 12h16M4 17h16"/></svg>
                    </button>
                    <a href="index.html" class="flex items-center gap-2 whitespace-nowrap">${LOGO}<span class="hidden min-[420px]:block leading-tight"><b class="block text-lg font-extrabold text-brand-700">Ôn Thi ĐGNL</b><span class="block text-[11px] font-bold text-accent-600 uppercase tracking-wide">Luyện đề miễn phí</span></span></a>
                    <nav class="hidden xl:flex items-center text-[13.5px] font-semibold whitespace-nowrap">${menuItems().map(desktop).join('')}</nav>
                </div>
                <div class="flex items-center gap-2 shrink-0">${right}</div>
            </div>
            <nav id="mobileMenu" class="hidden xl:hidden border-t border-slate-100 bg-white px-4 py-2 text-sm font-semibold flex-col max-h-[70vh] overflow-y-auto">${menuItems().map(mobile).join('')}</nav>
        </header>`;
        document.getElementById('menuBtn').addEventListener('click', function () {
            const m = document.getElementById('mobileMenu');
            const open = m.classList.toggle('hidden') === false;
            m.classList.toggle('flex', open);
            this.setAttribute('aria-expanded', String(open));
        });
        const out = document.getElementById('headerLogoutBtn');
        if (out) out.addEventListener('click', OT.logout);
        // Chưa đăng nhập thì vào kho đề sẽ chuyển sang trang đăng nhập (bắt sự kiện ở cấp tài liệu nên áp dụng
        // cả cho thẻ được vẽ sau bằng JavaScript).
        if (!OT._authClick) {
            OT._authClick = true;
            document.addEventListener('click', e => {
                const el = e.target.closest && e.target.closest('[data-require-auth]');
                if (el && !OT.user()) { e.preventDefault(); window.location.href = 'login.html'; }
            });
        }
    };

    OT.renderFooter = function () {
        const host = document.getElementById('siteFooter');
        if (!host) return;
        const cot = (ten, ds) => `<div><h4 class="font-bold text-brand-800 mb-3 uppercase text-[13px]">${ten}</h4><ul class="space-y-2">${ds.map(d =>
            `<li>${d[1] ? `<a class="hover:text-brand-600 transition" href="${d[1]}">${d[0]}</a>` : d[0]}</li>`).join('')}</ul></div>`;
        host.innerHTML = `
        <footer class="bg-[#fef2f2] border-t border-brand-200 text-sm text-slate-700 mt-0">
            <div class="max-w-[84rem] mx-auto px-4 sm:px-6 py-12 grid sm:grid-cols-2 lg:grid-cols-[1.4fr_1fr_1.1fr_1fr] gap-8">
                <div>
                    <div class="flex items-center gap-3 mb-3">${LOGO}<div class="font-extrabold text-brand-800 leading-snug">ÔN THI ĐGNL<br><span class="text-accent-600 text-xs">LUYỆN ĐỀ MIỄN PHÍ</span></div></div>
                    <p class="leading-relaxed max-w-sm">Hệ thống ôn thi Đánh giá năng lực, Đánh giá tư duy: luyện đề không thu phí, chấm điểm ngay, AI hỗ trợ chấm tự luận. Đồ án chuyên ngành của Nhóm 40, Khoa Công nghệ Thông tin, Trường Đại học Đà Lạt.</p>
                </div>
                ${cot('Kỳ thi', ['HSA', 'VACT', 'TSA', 'SPT'].map(k => [OT.EXAMS[k].ten, 'ky-thi.html?loai=' + k]).concat([['Sách ôn thi', 'sach.html']]))}
                ${cot('Thi thử miễn phí theo môn', [['Toán', 'TOAN'], ['Ngữ văn', 'NGUVAN'], ['Tiếng Anh', 'TIENGANH'], ['Vật lý', 'VATLY'], ['Hóa học', 'HOAHOC'], ['Sinh học', 'SINH'], ['Lịch sử', 'LICHSU'], ['Địa lý', 'DIALY']].map(m => ['Đề mẫu SPT môn ' + m[0], 'ky-thi.html?loai=SPT&de=SPT-' + m[1] + '-MAU01#thi-thu']))}
                ${cot('Nhóm thực hiện', [['Giảng viên hướng dẫn: Lê Gia Công'], ['Nhóm trưởng: Đặng Nam Huy'], ['Thành viên: Kiều Hà Linh, Y-ba'], ['Trang chủ', 'index.html'], ['Kho đề thi', 'kho-de-thi.html']])}
            </div>
            <div class="border-t border-brand-200 py-4 px-4 text-center text-xs text-slate-500">© 2026 Nhóm 40 – Sản phẩm phục vụ học tập, không thu phí. Ảnh minh họa: Pexels (nguồn trong assets/img/NGUON_ANH.md). Đề luyện do nhóm biên soạn, không phải đề thi chính thức.</div>
        </footer>`;
    };

    // Nút nổi "Đăng ký nhận tư vấn" (miễn phí): mở hộp thoại, gửi tới API /contact.
    OT.renderConsult = function () {
        if (document.body.hasAttribute('data-no-consult') || document.getElementById('consultBtn')) return;
        const wrap = document.createElement('div');
        wrap.innerHTML = `
        <button id="consultBtn" type="button" class="consult-btn"><svg viewBox="0 0 24 24" class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 5h16v11H8l-4 4z"/></svg><span>Đăng ký nhận tư vấn</span></button>
        <div id="consultBox" class="modal-bg hidden" role="dialog" aria-modal="true" aria-labelledby="consultTitle">
            <form id="consultForm" class="modal-card" novalidate>
                <div class="flex items-start justify-between gap-3 mb-1"><h3 id="consultTitle" class="text-lg font-extrabold text-brand-800 uppercase">Đăng ký nhận tư vấn ôn thi</h3><button type="button" id="consultClose" aria-label="Đóng" class="text-2xl leading-none text-slate-400 hover:text-slate-700">×</button></div>
                <p class="text-sm text-slate-500 mb-4">Miễn phí. Thông tin chỉ lưu trong hệ thống của nhóm để liên hệ tư vấn.</p>
                <div class="space-y-3">
                    <input id="cName" class="field" placeholder="Họ và tên *" maxlength="200" autocomplete="name">
                    <input id="cPhone" class="field" placeholder="Số điện thoại *" inputmode="tel" maxlength="20" autocomplete="tel">
                    <select id="cExam" class="field"><option value="">Kỳ thi quan tâm</option>${['HSA', 'VACT', 'TSA', 'SPT'].map(k => `<option value="${k}">${OT.EXAMS[k].ten}</option>`).join('')}</select>
                    <textarea id="cNote" class="field" rows="3" maxlength="500" placeholder="Nội dung cần tư vấn (không bắt buộc)"></textarea>
                </div>
                <p id="cMsg" class="text-sm min-h-[20px] mt-2"></p>
                <button type="submit" class="btn-orange w-full mt-1">Gửi đăng ký</button>
            </form>
        </div>`;
        document.body.appendChild(wrap);
        const box = document.getElementById('consultBox');
        const show = on => { box.classList.toggle('hidden', !on); if (on) document.getElementById('cName').focus(); };
        OT.openConsult = () => show(true);
        document.getElementById('consultBtn').addEventListener('click', () => show(true));
        document.getElementById('consultClose').addEventListener('click', () => show(false));
        box.addEventListener('click', e => { if (e.target === box) show(false); });
        document.addEventListener('keydown', e => { if (e.key === 'Escape') show(false); });
        document.getElementById('consultForm').addEventListener('submit', async e => {
            e.preventDefault();
            const msg = document.getElementById('cMsg');
            const v = id => document.getElementById(id).value.trim();
            OT.setMessage(msg, 'Đang gửi...', 'info');
            try {
                const r = await OT.authRequest('contact', 'POST', { fullName: v('cName'), phone: v('cPhone'), examType: v('cExam'), note: v('cNote') });
                OT.setMessage(msg, r.Message, 'success');
                e.target.reset();
            } catch (err) { OT.setMessage(msg, err.message || 'Chưa gửi được, vui lòng thử lại.', 'error'); }
        });
    };

    // ----- Sách ôn thi (giới thiệu sách của các đơn vị khác, giá ghi nhận từ trang bán) -----
    let bookData = null;
    OT.loadBooks = async function () {
        if (!bookData) bookData = await (await fetch('../data/sach.json')).json();
        return bookData;
    };
    OT.bookCard = function (b) {
        const off = b.giaGoc && b.giaGoc > b.gia ? Math.round((1 - b.gia / b.giaGoc) * 100) : 0;
        const state = b.tinhTrang ? `<span class="book-state ${b.tinhTrang === 'Còn hàng' ? 'ok' : ''}">${OT.esc(b.tinhTrang)}</span>` : '';
        return `<a class="book-card" href="${OT.esc(b.lienKet)}" target="_blank" rel="noopener noreferrer" title="Xem tại ${OT.esc(b.noiBan)}">
            <div class="book-cover"><span class="book-fallback">${OT.esc((OT.EXAMS[b.kyThi] || {}).tat || 'ĐGNL')}</span>
                <img src="${OT.esc(b.anh)}" alt="Bìa sách ${OT.esc(b.ten)}" loading="lazy" referrerpolicy="no-referrer" onerror="this.remove()">
                ${off ? `<span class="book-off">−${off}%</span>` : ''}</div>
            <p class="book-title">${OT.esc(b.ten)}</p>
            <p class="book-price"><b>${OT.money(b.gia)}</b>${off ? `<s>${OT.money(b.giaGoc)}</s>` : ''}</p>
            <p class="book-from">${OT.esc(b.noiBan)}${b.nxb ? ' · ' + OT.esc(b.nxb) : ''} ${state}</p>
        </a>`;
    };
    // Kệ sách cuộn ngang có hai nút mũi tên.
    OT.bookShelf = async function (host, loai) {
        if (!host) return;
        try {
            const data = await OT.loadBooks();
            let list = data.sach.filter(b => !loai || b.kyThi === loai);
            // Trang chủ: xen kẽ các kỳ thi cho đa dạng.
            if (!loai) {
                const g = ['HSA', 'TSA', 'SPT', 'VACT'].map(k => list.filter(b => b.kyThi === k));
                list = [];
                for (let i = 0; g.some(x => x[i]); i++) g.forEach(x => x[i] && list.push(x[i]));
            }
            host.innerHTML = `
                <div class="flex flex-wrap items-end justify-between gap-2 mb-4">
                    <h2 class="section-title">Sách ôn thi đánh giá năng lực, đánh giá tư duy</h2>
                    <a href="sach.html${loai ? '?loai=' + loai : ''}" class="text-sm font-semibold text-brand-600 hover:underline">Xem tất cả</a>
                </div>
                <div class="relative">
                    <button type="button" class="shelf-btn left-0" data-dir="-1" aria-label="Sách trước">‹</button>
                    <div class="book-shelf no-scrollbar">${list.map(OT.bookCard).join('')}</div>
                    <button type="button" class="shelf-btn right-0" data-dir="1" aria-label="Sách sau">›</button>
                </div>
                <p class="text-xs text-slate-500 mt-3">Giá ghi nhận ngày ${OT.esc(data.ngayGhiNhan)} tại trang bán, có thể đã thay đổi. Nhóm chỉ giới thiệu, không bán sách; luyện đề trên web này hoàn toàn miễn phí.</p>`;
            const shelf = host.querySelector('.book-shelf');
            host.querySelectorAll('.shelf-btn').forEach(btn => btn.addEventListener('click', () =>
                shelf.scrollBy({ left: Number(btn.dataset.dir) * shelf.clientWidth * 0.8, behavior: 'smooth' })));
        } catch (e) { host.innerHTML = ''; }
    };

    // Nút con mắt: hiện hoặc che mật khẩu trong ô nhập.
    OT.addPasswordToggles = function () {
        document.querySelectorAll('input[data-password]').forEach(input => {
            const wrap = document.createElement('div');
            wrap.className = 'relative';
            input.parentNode.insertBefore(wrap, input);
            wrap.appendChild(input);
            input.classList.add('!pr-12');
            const btn = document.createElement('button');
            btn.type = 'button';
            btn.className = 'pw-toggle absolute inset-y-0 right-0 px-3.5 text-slate-400 hover:text-brand-600 transition';
            btn.setAttribute('aria-label', 'Hiện mật khẩu');
            btn.setAttribute('aria-pressed', 'false');
            const icon = (off) => `<svg viewBox="0 0 24 24" class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2 12s3.6-7 10-7 10 7 10 7-3.6 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/>${off ? '<path d="M3 3l18 18"/>' : ''}</svg>`;
            btn.innerHTML = icon(false);
            btn.addEventListener('click', () => {
                const show = input.type === 'password';
                input.type = show ? 'text' : 'password';
                btn.innerHTML = icon(show);
                btn.setAttribute('aria-pressed', String(show));
                btn.setAttribute('aria-label', show ? 'Che mật khẩu' : 'Hiện mật khẩu');
            });
            wrap.appendChild(btn);
        });
    };

    // Hiện dần khi cuộn: phần đang nằm trong màn hình đầu tiên giữ nguyên, không bị mờ lúc mở trang.
    OT.initReveal = function () {
        if (!('IntersectionObserver' in window)) return;
        const io = new IntersectionObserver(entries => {
            entries.forEach(en => {
                if (en.isIntersecting) { en.target.classList.add('reveal-in'); io.unobserve(en.target); }
            });
        }, { threshold: 0.08 });
        document.querySelectorAll('[data-reveal]').forEach(el => {
            if (el.getBoundingClientRect().top < window.innerHeight) return;
            el.classList.add('reveal-ready');
            io.observe(el);
        });
    };

    // Số đếm dần tới giá trị thật lấy từ API.
    OT.countUp = function (el, value) {
        const reduce = window.matchMedia && matchMedia('(prefers-reduced-motion: reduce)').matches;
        if (reduce) { el.textContent = value; return; }
        const t0 = performance.now(), dur = 800;
        (function tick(t) {
            const k = Math.min((t - t0) / dur, 1);
            el.textContent = Math.round(value * k);
            if (k < 1) requestAnimationFrame(tick);
        })(t0);
    };

    OT.renderHeader();
    OT.renderAdminTabs();
    OT.renderFooter();
    OT.renderConsult();
    document.addEventListener('DOMContentLoaded', OT.addPasswordToggles);
    document.addEventListener('DOMContentLoaded', OT.initReveal);
})();
