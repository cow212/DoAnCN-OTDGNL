// Thêm chức năng import đề thi từ file CSV, JSON, Excel, PDF trong modal "Tải đề thi".
(function () {
    const importModal = document.getElementById('importModal');
    const importFile = document.getElementById('importFile');
    const importPreview = document.getElementById('importPreview');
    const importMsg = document.getElementById('importMsg');
    const openImportBtn = document.getElementById('openImportBtn');
    const closeImportModal = document.getElementById('closeImportModal');
    const cancelImport = document.getElementById('cancelImport');
    const startImport = document.getElementById('startImport');

    if (!importModal || !openImportBtn) return;

    const importCodeBox = document.getElementById('importCodeBox');
    const importExamCode = document.getElementById('importExamCode');

    let parsedQuestions = [];
    let laPdf = false;
    let boQuaPdf = 0;

    function setImportMessage(text, type) { OT.setMessage(importMsg, text, type); }

    function openImport() {
        importModal.classList.remove('hidden');
        importModal.classList.add('flex');
    }

    function closeImport() {
        importModal.classList.add('hidden');
        importModal.classList.remove('flex');
        parsedQuestions = [];
        laPdf = false;
        if (importCodeBox) importCodeBox.classList.add('hidden');
        if (importFile) importFile.value = '';
        if (importPreview) importPreview.textContent = 'Chưa có file nào được chọn.';
        if (importMsg) importMsg.textContent = '';
    }

    function findField(raw, name) {
        const key = Object.keys(raw).find(k => k.toLowerCase() === name.toLowerCase());
        return key ? raw[key] : '';
    }

    function normalizeQuestion(raw) {
        const type = String(findField(raw, 'QuestionType') || 'TN').trim().toUpperCase();
        const answer = String(findField(raw, 'CorrectAnswer') || '').trim();
        const points = Number(String(findField(raw, 'Points') || '').replace(',', '.'));
        return {
            QuestionType: type,
            Points: points > 0 ? points : 1,
            KeyPoints: String(findField(raw, 'KeyPoints') || '').trim(),
            Content: String(findField(raw, 'Content') || '').trim(),
            OptionA: String(findField(raw, 'OptionA') || '').trim(),
            OptionB: String(findField(raw, 'OptionB') || '').trim(),
            OptionC: String(findField(raw, 'OptionC') || '').trim(),
            OptionD: String(findField(raw, 'OptionD') || '').trim(),
            CorrectAnswer: type === 'TN' || type === 'DS' ? answer.toUpperCase() : answer,
            SubjectCategory: String(findField(raw, 'SubjectCategory') || 'Khác').trim().replace(/^Khac$/i, 'Khác'),
            Explanation: String(findField(raw, 'Explanation') || '').trim(),
            ExamCode: String(findField(raw, 'ExamCode') || '').trim()
        };
    }

    // Kiểm tra sơ bộ; máy chủ kiểm tra lại đầy đủ trước khi lưu.
    function isValidQuestion(q) {
        const type = q.QuestionType || 'TN';
        const options = q.OptionA && q.OptionB && q.OptionC && q.OptionD;
        if (!q.Content) return false;
        if (type === 'DS') return !!(options && q.CorrectAnswer);
        if (type === 'NG') return !!q.CorrectAnswer;
        if (type === 'TL') return true;
        return !!options && ['A', 'B', 'C', 'D'].includes(q.CorrectAnswer);
    }

    function renderPreview(items) {
        if (!items.length) {
            importPreview.textContent = 'Không có dữ liệu hợp lệ.';
            return;
        }
        const preview = items.slice(0, 5).map((q, i) =>
            '#' + (i + 1) + ': ' + q.Content + ' | Đáp án: ' + q.CorrectAnswer + ' | Môn: ' + q.SubjectCategory
        ).join('\n');
        importPreview.textContent = 'Tổng ' + items.length + ' câu. Xem trước ' + Math.min(5, items.length) + ' câu:\n\n' + preview;
    }

    // Xem trước đề PDF: hiện đủ từng câu để kiểm tra, câu chưa có đáp án thì admin tự chọn.
    function renderPdfPreview() {
        const esc = window.OT.esc;
        importPreview.innerHTML = parsedQuestions.map((q, i) => `
            <div class="py-2 border-b border-slate-200 last:border-0">
                <p class="font-semibold text-slate-800 mb-1">Câu ${q.So}: ${esc(q.Content)}</p>
                <p>A. ${esc(q.OptionA)}</p><p>B. ${esc(q.OptionB)}</p><p>C. ${esc(q.OptionC)}</p><p>D. ${esc(q.OptionD)}</p>
                <label class="inline-flex items-center gap-2 mt-1 font-semibold ${q.CorrectAnswer ? 'text-emerald-700' : 'text-red-600'}">Đáp án đúng:
                    <select data-pdf-answer="${i}" class="px-2 py-1 rounded-lg border border-slate-300 bg-white text-slate-800">
                        ${['', 'A', 'B', 'C', 'D'].map(x => `<option value="${x}"${x === q.CorrectAnswer ? ' selected' : ''}>${x || 'Chọn'}</option>`).join('')}
                    </select>
                </label>
            </div>`).join('');
    }

    function capNhatThongBaoPdf(boQua) {
        const thieu = parsedQuestions.filter(q => !q.CorrectAnswer).length;
        let t = 'Đọc được ' + parsedQuestions.length + ' câu trắc nghiệm.';
        if (thieu) t += ' Còn ' + thieu + ' câu chưa có đáp án, hãy chọn ở phần xem trước; câu thiếu đáp án sẽ không được tải lên.';
        if (boQua) t += ' Bỏ qua ' + boQua + ' câu không đủ 4 đáp án A, B, C, D.';
        setImportMessage(t, thieu ? 'error' : 'success');
    }

    // Đọc cả tệp theo từng ký tự: ô đặt trong dấu ngoặc kép được chứa dấu phẩy và xuống dòng
    // (ý chấm tự luận có nhiều dòng). Dấu ngoặc kép nằm giữa ô không bọc ngoặc được giữ như chữ thường.
    function readCsvRows(text) {
        const s = text.replace(/^\uFEFF/, '').replace(/\r\n?/g, '\n');
        const rows = [];
        let row = [], cell = '', quoted = false;
        const endCell = () => { row.push(cell.trim()); cell = ''; };
        const endRow = () => { endCell(); if (row.some(c => c !== '')) rows.push(row); row = []; };
        for (let i = 0; i < s.length; i++) {
            const ch = s[i];
            if (quoted) {
                if (ch !== '"') cell += ch;
                else if (s[i + 1] === '"') { cell += '"'; i++; }
                else quoted = false;
            } else if (ch === '"' && !cell.trim()) { quoted = true; cell = ''; }
            else if (ch === ',') endCell();
            else if (ch === '\n') endRow();
            else cell += ch;
        }
        if (quoted) throw new Error('File CSV có dấu ngoặc kép chưa đóng.');
        endRow();
        return rows;
    }

    function parseCsv(text) {
        const [headers, ...lines] = readCsvRows(text);
        if (!headers) return [];
        return lines.map(cols => Object.fromEntries(headers.map((h, i) => [h, cols[i] || ''])));
    }

    window.openImport = openImport;
    openImportBtn.addEventListener('click', openImport);
    closeImportModal.addEventListener('click', closeImport);
    cancelImport.addEventListener('click', closeImport);
    importModal.addEventListener('click', (e) => { if (e.target === importModal) closeImport(); });

    importFile.addEventListener('change', async (e) => {
        const file = e.target.files[0];
        if (!file) return;
        setImportMessage('Đang đọc file...', 'info');
        try {
            const ext = file.name.split('.').pop().toLowerCase();
            let rawRows = [];
            laPdf = ext === 'pdf';
            importCodeBox.classList.toggle('hidden', !laPdf);
            if (laPdf) {
                const kq = await window.PdfDe.doc(file);
                parsedQuestions = kq.cau;
                boQuaPdf = kq.boQua;
                importExamCode.value = file.name.replace(/\.pdf$/i, '');
                renderPdfPreview();
                capNhatThongBaoPdf(boQuaPdf);
                return;
            }
            if (ext === 'json') {
                const text = await file.text();
                rawRows = JSON.parse(text);
                if (!Array.isArray(rawRows)) throw new Error('File JSON phải là mảng [...]');
            } else if (ext === 'csv') {
                const text = await file.text();
                rawRows = parseCsv(text);
            } else if (ext === 'xlsx' || ext === 'xls') {
                if (!window.XLSX) throw new Error('Chưa tải xong thư viện Excel.');
                const buffer = await file.arrayBuffer();
                const workbook = window.XLSX.read(buffer);
                const sheetName = workbook.SheetNames[0];
                rawRows = window.XLSX.utils.sheet_to_json(workbook.Sheets[sheetName]);
            } else {
                throw new Error('Chỉ hỗ trợ CSV, JSON, XLSX, XLS, PDF.');
            }

            parsedQuestions = rawRows.map(normalizeQuestion);
            renderPreview(parsedQuestions);
            const validCount = parsedQuestions.filter(isValidQuestion).length;
            setImportMessage('Đã đọc ' + parsedQuestions.length + ' câu, hợp lệ ' + validCount + ' câu.', validCount > 0 ? 'success' : 'error');
        } catch (err) {
            parsedQuestions = [];
            importPreview.textContent = 'Không đọc được file.';
            setImportMessage(err.message || 'Đọc file thất bại.', 'error');
        }
    });

    importPreview.addEventListener('change', (e) => {
        const i = e.target.getAttribute && e.target.getAttribute('data-pdf-answer');
        if (i === null || i === undefined) return;
        parsedQuestions[+i].CorrectAnswer = e.target.value;
        renderPdfPreview();
        capNhatThongBaoPdf(boQuaPdf);
    });

    startImport.addEventListener('click', async () => {
        if (!parsedQuestions.length) {
            setImportMessage('Chưa có dữ liệu để tải lên.', 'error');
            return;
        }

        const importSubjectSelect = document.getElementById("importSubject");
        const selectedSubject = importSubjectSelect ? importSubjectSelect.value.trim() : "";
        if (laPdf && !selectedSubject) {
            setImportMessage('File PDF không có thông tin môn, hãy chọn môn áp dụng.', 'error');
            return;
        }
        if (laPdf && !importExamCode.value.trim()) {
            setImportMessage('Hãy nhập mã đề cho file PDF.', 'error');
            return;
        }
        const sourceQuestions = parsedQuestions.map(q => {
            const { So, ...cau } = q;
            if (selectedSubject) cau.SubjectCategory = selectedSubject;
            if (laPdf) cau.ExamCode = importExamCode.value.trim();
            return cau;
        });
        const validQuestions = sourceQuestions.filter(isValidQuestion);
        if (!validQuestions.length) {
            setImportMessage('Không có câu hỏi hợp lệ để tải lên.', 'error');
            return;
        }

        if (startImport.disabled) return;
        const skipped = sourceQuestions.length - validQuestions.length;
        // Gửi cả lô trong MỘT yêu cầu: máy chủ lưu trong một giao dịch, có câu sai thì không lưu câu nào
        // (trước đây gửi từng câu, lỗi giữa chừng thì chỉ lưu được một phần).
        setImportMessage('Đang tải lên ' + validQuestions.length + ' câu hỏi...', 'info');
        startImport.disabled = true;
        try {
            const r = await OT.api('/Questions/bulk', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(validQuestions)
            });
            // Đã lưu thì bỏ dữ liệu đang giữ: bấm "Tải đề lên" lần nữa không tạo bản trùng.
            parsedQuestions = [];
            if (importFile) importFile.value = '';
            setImportMessage('Hoàn tất: đã lưu ' + r.Created + ' câu hỏi.'
                + (skipped ? ' Bỏ qua ' + skipped + ' câu thiếu dữ liệu.' : '') + ' Muốn tải tiếp hãy chọn tệp khác.', 'success');
        } catch (err) {
            setImportMessage(err.message || 'Tải đề thất bại, chưa lưu câu nào.', 'error');
        } finally {
            startImport.disabled = false;
        }
        if (typeof window.loadQuestions === 'function') window.loadQuestions();
    });
})();
