// Hiển thị kết quả từng câu (4 dạng) và khung AI chấm bài. Dùng chung cho trang làm bài và trang xem lại.
(function () {
    const esc = OT.esc;
    const KEYS = ['A', 'B', 'C', 'D'];
    const LY = ['a', 'b', 'c', 'd'];
    const TF = { D: 'Đúng', S: 'Sai' };

    function state(d) {
        const type = d.type || 'TN';
        const diem = `${OT.num(d.earnedPoints)}/${OT.num(d.points)} điểm`;
        if (type === 'TL') {
            if (!d.textAnswer) return ['Bỏ trống', 'blank'];
            if (d.gradedByTeacher) return ['Giáo viên chấm: ' + diem, d.isCorrect ? 'ok' : 'part'];
            if (d.aiPoints != null) return ['AI chấm: ' + diem, d.isCorrect ? 'ok' : 'part'];
            return ['Chờ chấm', 'wait'];
        }
        if (!d.selectedAnswer) return ['Bỏ trống', 'blank'];
        if (d.isCorrect) return ['Đúng', 'ok'];
        if (type === 'DS' && d.earnedPoints > 0) return ['Đúng một phần: ' + diem, 'part'];
        return ['Sai', 'bad'];
    }
    OT.detailState = state;
    const BOX = { ok: 'border-emerald-200 bg-emerald-50', bad: 'border-red-200 bg-red-50', blank: 'border-slate-200 bg-slate-50', part: 'border-amber-200 bg-amber-50', wait: 'border-brand-200 bg-brand-50' };
    const TXT = { ok: 'text-emerald-700', bad: 'text-red-600', blank: 'text-slate-500', part: 'text-amber-700', wait: 'text-brand-700' };

    function body(d) {
        const type = d.type || 'TN';
        const options = d.options || {};
        if (type === 'DS') {
            const mine = d.selectedAnswer || '----';
            return `<div class="space-y-1.5 text-sm">${KEYS.map((k, i) => {
                const chon = TF[mine[i]] || 'Chưa chọn', dung = TF[(d.correctAnswer || '')[i]] || '';
                const ok = mine[i] === (d.correctAnswer || '')[i];
                return `<div class="ds-row bg-white ${ok ? '!border-emerald-300' : '!border-red-200'}"><span>${LY[i]}) ${esc(options[k] || '')}</span><span class="text-xs">Bạn chọn: <b>${chon}</b> · Đáp án: <b>${dung}</b></span></div>`;
            }).join('')}</div>`;
        }
        if (type === 'NG') {
            return `<p class="text-sm">Bạn trả lời: <b>${esc(d.selectedAnswer || 'Chưa trả lời')}</b> • Đáp án đúng: <b>${esc(String(d.correctAnswer || '').split(';').join(' / '))}</b></p>`;
        }
        if (type === 'TL') {
            let html = `<p class="text-xs font-bold text-slate-500">Bài làm của bạn</p><p class="text-sm bg-white border border-slate-200 rounded-lg p-3 pre-line break-words">${esc(d.textAnswer || '(bỏ trống)')}</p>`;
            if (d.aiComment) html += `<div class="mt-2 text-sm bg-white border border-brand-200 rounded-lg p-3"><b class="text-brand-700">Nhận xét của AI (${OT.num(d.aiPoints)}/${OT.num(d.points)} điểm)</b><p class="pre-line">${esc(d.aiComment)}</p></div>`;
            if (d.feedback && (d.gradedByTeacher || !d.aiComment)) html += `<div class="mt-2 text-sm bg-white border border-slate-200 rounded-lg p-3"><b>${d.gradedByTeacher ? 'Nhận xét của giáo viên' : 'Gợi ý của hệ thống'}</b><p class="pre-line">${esc(d.feedback)}</p></div>`;
            return html;
        }
        const list = KEYS.filter(k => options[k]).map(k => {
            const cls = k === d.correctAnswer ? 'border-emerald-300 bg-emerald-50' : k === d.selectedAnswer ? 'border-red-300 bg-red-50' : 'border-slate-200 bg-white';
            return `<li class="px-3 py-2 rounded-lg border ${cls}">${k}. ${esc(options[k])}${k === d.selectedAnswer ? ' <b class="text-xs">(bạn chọn)</b>' : ''}</li>`;
        }).join('');
        return `${list ? `<ul class="space-y-1.5 text-sm mb-2">${list}</ul>` : ''}<p class="text-xs text-slate-600">Bạn chọn: <span class="font-bold">${esc(d.selectedAnswer || 'Chưa chọn')}</span> • Đáp án đúng: <span class="font-bold">${esc(d.correctAnswer)}</span></p>`;
    }

    OT.detailCard = function (d, i) {
        const [label, kind] = state(d);
        return `<div id="kq-${i + 1}" class="rounded-xl border ${BOX[kind]} p-4">
            <div class="flex items-center justify-between gap-3 mb-2">
                <span class="font-bold text-slate-800">Câu ${i + 1} <span class="type-chip">${OT.QUESTION_TYPES[d.type || 'TN']}</span></span>
                <span class="text-xs font-bold ${TXT[kind]}">${label}</span>
            </div>
            <p class="text-sm text-slate-800 mb-2 pre-line">${esc(d.content || '')}</p>
            ${OT.imageHtml(d.imageUrl, 'max-h-72')}
            ${body(d)}
            ${d.explanation ? `<p class="text-xs text-slate-600 mt-2 pre-line"><b>${(d.type === 'TL') ? 'Lời giải tham khảo' : 'Lời giải'}:</b> ${esc(d.explanation)}</p>` : ''}
        </div>`;
    };

    function reviewHtml(r, model) {
        const list = (ten, ds, mau) => ds && ds.length ? `<div class="bg-white rounded-xl border border-slate-200 p-3"><b class="${mau}">${ten}</b><ul class="list-disc pl-5 mt-1 space-y-1">${ds.map(x => `<li>${esc(x)}</li>`).join('')}</ul></div>` : '';
        return `<h3 class="font-extrabold text-brand-800">Nhận xét của AI về bài làm</h3>
            <p class="text-sm mt-1 pre-line">${esc(r.summary || '')}</p>
            <div class="grid md:grid-cols-3 gap-3 mt-3 text-sm">${list('Điểm mạnh', r.strengths, 'text-emerald-700')}${list('Cần cải thiện', r.weaknesses, 'text-red-600')}${list('Lời khuyên ôn tập', r.advice, 'text-brand-700')}</div>
            <p class="text-xs text-slate-500 mt-3">AI (${esc(model || '')}) có thể chấm sai; điểm tự luận do AI cho sẽ được thay bằng điểm của giáo viên nếu giáo viên chấm lại.</p>`;
    }

    // host: khung hiển thị; resultId: lượt làm đã lưu; opt: { pending, review, model, auto, onGraded }
    OT.aiPanel = async function (host, resultId, opt) {
        if (!host) return;
        host.classList.remove('hidden');
        host.classList.add('ai-panel');
        const done = () => opt.review && !opt.pending;
        if (done()) { host.innerHTML = reviewHtml(opt.review, opt.model); return; }
        let status = null;
        try { status = await OT.api('/ai/status'); } catch (e) { /* máy chủ cũ hoặc mất kết nối */ }
        if (!status || !status.Configured) {
            host.innerHTML = `<h3 class="font-extrabold text-brand-800">AI chấm bài</h3><p class="text-sm mt-1">AI chưa được bật trên máy chủ (quản trị viên cần điền khóa API vào tệp .env).${opt.pending ? ' Bài tự luận đang chờ giáo viên chấm; bên dưới là gợi ý theo ý chấm.' : ''}</p>`;
            return;
        }
        host.innerHTML = `<div class="flex flex-wrap items-center justify-between gap-3"><div><h3 class="font-extrabold text-brand-800">AI chấm bài</h3><p class="text-sm">${opt.pending ? `Còn <b>${opt.pending}</b> câu tự luận chờ chấm.` : 'Nhờ AI nhận xét điểm mạnh, điểm yếu và gợi ý ôn tập.'}</p></div><button type="button" class="btn-orange text-sm !py-2.5">AI chấm bài và nhận xét</button></div><p class="ai-msg text-sm mt-2"></p>`;
        const btn = host.querySelector('button'), msg = host.querySelector('.ai-msg');
        const run = async () => {
            btn.disabled = true;
            OT.setMessage(msg, 'AI đang đọc và chấm bài, có thể mất khoảng một phút...', 'info');
            try {
                const r = await OT.api('/ai/grade/' + resultId, { method: 'POST' });
                host.innerHTML = reviewHtml(r.AiReview || {}, r.AiModel);
                if (opt.onGraded) opt.onGraded(r);
            } catch (err) {
                btn.disabled = false;
                OT.setMessage(msg, err.message || 'AI chưa chấm được, vui lòng thử lại.', 'error');
            }
        };
        btn.addEventListener('click', run);
        if (opt.auto && opt.pending) run();
    };
})();
