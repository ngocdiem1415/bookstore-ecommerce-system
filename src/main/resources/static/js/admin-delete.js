window.adminDelete = async function(apiUrl, confirmMessage) {
    if (!confirmMessage) confirmMessage = 'Bạn có chắc muốn xóa mục này?';
    if (!confirm(confirmMessage)) return;
    try {
        const res = await fetch(apiUrl, { method: 'DELETE' });
        const data = await res.json().catch(()=>({}));
        if (!res.ok) {
            alert(data.error || 'Xóa thất bại');
            return;
        }
        alert(data.message || 'Đã xóa');
        const parts = apiUrl.split('/').filter(Boolean);
        const idx = parts.indexOf('admin');
        let resource = parts[idx+1] || '';
        if (!isNaN(Number(resource))) resource = parts[idx+2] || '';
        if (resource) window.location.href = '/admin/' + resource;
        else window.location.reload();
    } catch (err) {
        console.error(err);
        alert('Lỗi mạng hoặc máy chủ');
    }
};
