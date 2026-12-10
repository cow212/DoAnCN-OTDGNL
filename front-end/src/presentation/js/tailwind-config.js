// Cấu hình Tailwind dùng chung: màu chính xanh (brand), màu nhấn cam (accent) cho nút hành động, phông Open Sans.
tailwind.config = {
    theme: {
        extend: {
            fontFamily: { sans: ['"Open Sans"', 'ui-sans-serif', 'system-ui'] },
            colors: {
                brand: { 50: '#fef2f2', 100: '#fee2e2', 200: '#fecaca', 300: '#fca5a5', 500: '#ef4444', 600: '#dc2626', 700: '#b91c1c', 800: '#991b1b' },
                accent: { 50: '#fff4ed', 100: '#ffe6d5', 200: '#ffcbaa', 300: '#fea574', 500: '#f26725', 600: '#e05716', 700: '#bd4711' }
            }
        }
    }
};
