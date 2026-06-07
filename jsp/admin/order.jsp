<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Đơn hàng - CHẠM.</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght=300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
        .status-badge { display: inline-flex; align-items: center; gap: 4px; font-size: 11px; font-weight: 700; padding: 4px 8px; border-radius: 6px; white-space: nowrap; }
        th { font-size: 12px; font-weight: 600; color: #6b7280; padding: 12px 14px; white-space: nowrap; }
        td { padding: 12px 14px; font-size: 13px; vertical-align: middle; }
        tr:hover td { background: #f9fafb; }
        .action-btn { display: inline-flex; align-items: center; gap: 4px; font-size: 11px; font-weight: 600; padding: 6px 12px; border-radius: 8px; transition: all .15s; white-space: nowrap; }
        input[type=checkbox] { width: 15px; height: 15px; cursor: pointer; accent-color: #111; }
        .pagination-btn { display: inline-flex; align-items: center; justify-content: center; width: 30px; height: 30px; border-radius: 6px; font-size: 13px; font-weight: 500; cursor: pointer; }
        .pagination-btn.active { background: #111; color: #fff; }
        .pagination-btn:not(.active):hover { background: #f3f4f6; }
    </style>
</head>
<body class="bg-gray-50 flex min-h-screen">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="orders" />
    </jsp:include>

    <main class="flex-1 p-6 overflow-y-auto">

        <jsp:include page="/WEB-INF/jsp/admin/layout/header.jsp">
            <jsp:param name="title" value="Quản Lý Đơn Hàng" />
            <jsp:param name="subtitle" value="Quản lý trạng thái giao dịch, vận chuyển và duyệt hóa đơn." />
        </jsp:include>

        <%-- ── TOOLBAR ── --%>
        <div class="flex flex-wrap items-center gap-2 mb-4">

            <%-- Lọc trạng thái (Đồng bộ với các badge thực tế) --%>
            <select id="filterStatus" onchange="applyFilter()"
                class="border border-gray-200 rounded-lg text-sm px-3 py-2 bg-white focus:outline-none focus:ring-2 focus:ring-gray-300">
                <option value="">Tất cả</option>
                <option value="Chờ thanh toán ">Chờ thanh toán</option>
                <option value="Đã thanh toán Online">Đã thanh toán Online</option>
                <option value="Thành công">Thành công</option>
            </select>

            <%-- Tìm kiếm --%>
            <div class="flex items-center border border-gray-200 rounded-lg bg-white px-3 py-2 gap-2 flex-1 min-w-[180px] max-w-xs">
                <i class="fas fa-search text-gray-400 text-xs"></i>
                <input id="searchInput" type="text" placeholder="Tìm kiếm đơn hàng..."
                    class="text-sm outline-none w-full" oninput="applyFilter()">
            </div>

            <button onclick="applyFilter()"
                class="action-btn bg-gray-900 text-white hover:bg-gray-700">
                <i class="fas fa-search text-[10px]"></i> Tìm
            </button>

            <%-- Spacer --%>
            <div class="flex-1"></div>

        </div>

        <%-- ── TABLE ── --%>
        <div class="bg-white rounded-2xl border border-gray-100 shadow-sm overflow-hidden">
            <div class="overflow-x-auto">
                <table class="w-full border-collapse" id="orderTable">
                    <thead>
                        <tr class="bg-gray-50 border-b border-gray-100">
                            <th class="px-3 py-3 text-center w-8">
                                <input type="checkbox" id="checkAll" onclick="toggleAll(this)">
                            </th>
                            <th class="text-left">Mã đơn</th>
                            <th class="text-left">Khách hàng</th>
                            <th class="text-left">Sản phẩm</th>
                            <th class="text-left">Trạng thái</th>
                            <th class="text-left">Ngày tạo</th>
                            <th class="text-right">Tổng tiền (VNĐ)</th>
                            <th class="text-left">Ghi chú</th>
                            <th class="text-left">TT thanh toán</th>
                            <th class="text-right">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody id="orderBody" class="divide-y divide-gray-50">
                        <c:forEach var="order" items="${orders}" varStatus="st">
                            <%-- Thiết lập biến hiển thị trạng thái thân thiện chuẩn UI --%>
                            <c:set var="displayStatus" value="${order.status}" />
                            <c:choose>
                                <c:when test="${order.status == 'DELIVERED' || order.status == 'Thành công'}"><c:set var="displayStatus" value="Thành công" /></c:when>
                                <c:when test="${order.status == 'PAID_ONLINE' || order.status == 'Đã thanh toán Online'}"><c:set var="displayStatus" value="Đã thanh toán Online" /></c:when>
                                <c:when test="${order.status == 'PENDING' || order.status == 'Chờ thanh toán'}"><c:set var="displayStatus" value="Chờ thanh toán" /></c:when>
                            </c:choose>

                            <tr class="order-row transition-colors"
                                data-status="${displayStatus}"
                                data-search="${order.id} ${order.user.fullName} ${order.user.phone}">

                                <%-- Checkbox --%>
                                <td class="text-center">
                                    <input type="checkbox" class="row-check" value="${order.id}">
                                </td>

                                <%-- Mã đơn --%>
                                <td class="font-bold text-gray-900">${order.id}</td>

                                <%-- Khách hàng --%>
                                <td>
                                    <div class="font-bold text-gray-800 leading-tight">${order.user.fullName}</div>
                                    <div class="text-gray-400 text-[11px] font-medium mt-0.5">${order.user.phone}</div>
                                </td>

                                <%-- Sản phẩm --%>
                                <td class="max-w-[180px]">
                                    <c:forEach var="detail" items="${order.orderDetails}">
                                        <div class="text-gray-700 leading-snug text-[12px]">
                                            ${detail.quantity} x ${detail.product.name}
                                        </div>
                                    </c:forEach>
                                </td>

                                <%-- Trạng thái (Đã sửa theo UI mẫu) --%>
                                <td>
                                    <c:choose>
                                        <c:when test="${displayStatus == 'Thành công'}">
                                            <span class="status-badge bg-emerald-50 text-emerald-600">
                                                <i class="fas fa-user-check text-[9px]"></i> Thành công
                                            </span>
                                        </c:when>
                                        <c:when test="${displayStatus == 'Đã thanh toán Online'}">
                                            <span class="status-badge bg-gray-100 text-gray-700">
                                                Đã thanh toán Online
                                            </span>
                                        </c:when>
                                        <c:when test="${displayStatus == 'Chờ thanh toán'}">
                                            <span class="status-badge bg-blue-50 text-blue-700">
                                                Chờ thanh toán
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge bg-gray-100 text-gray-600">${displayStatus}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <%-- Ngày tạo --%>
                                <td class="text-gray-500 whitespace-nowrap text-[12px]">
                                    <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy" /><br>
                                    <span class="text-[11px] text-gray-400"><fmt:formatDate value="${order.orderDate}" pattern="HH:mm" /></span>
                                </td>

                                <%-- Tổng tiền (Màu cam đậm giống thiết kế) --%>
                                <td class="text-right font-bold text-amber-500 whitespace-nowrap">
                                    <fmt:formatNumber value="${order.totalAmount}" type="number" pattern="###,###"/>
                                </td>

                                <%-- Ghi chú --%>
                                <td class="text-gray-400 text-[12px]">
                                    <c:choose>
                                        <c:when test="${not empty order.trackingNumber}"><span class="font-mono text-blue-600">${order.trackingNumber}</span></c:when>
                                        <c:otherwise><span>-</span></c:otherwise>
                                    </c:choose>
                                </td>

                                <%-- TT thanh toán --%>
                                <td>
                                    <c:choose>
                                        <c:when test="${order.paymentMethod == 'cod' || order.paymentMethod == 'COD'}">
                                            <span class="status-badge bg-orange-50 text-orange-600 font-bold">COD</span>
                                        </c:when>
                                        <c:when test="${order.paymentMethod == 'bank' || order.paymentMethod == 'Chuyển khoản'}">
                                            <span class="status-badge bg-blue-50 text-blue-600 font-bold">Chuyển khoản</span>
                                        </c:when>
                                        <c:when test="${order.paymentMethod == 'online' || order.paymentMethod == 'vnpay'}">
                                            <span class="text-gray-300 font-medium text-[12px]">online</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-gray-400 font-medium text-[12px]">Chưa thanh toán</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <%-- Thao tác --%>
                                <td class="text-right whitespace-nowrap">
                                    <a href="/admin/orders/${order.id}"
                                       class="action-btn bg-gray-950 text-white hover:bg-gray-800 shadow-sm">
                                        <i class="fas fa-eye text-[10px]"></i> Chi tiết
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <c:if test="${empty orders}">
                <div class="text-center py-12 text-gray-400">
                    <i class="fas fa-folder-open text-3xl block mb-2 opacity-40"></i>
                    Không tìm thấy đơn hàng nào.
                </div>
            </c:if>
        </div>

        <%-- ── PHÂN TRANG + ĐẾM ── --%>
        <div class="flex items-center justify-between mt-4 text-sm text-gray-500">
            <div id="pageInfo">Hiển thị <span id="showCount" class="font-medium text-gray-700">0</span> / <span id="totalCount" class="font-medium text-gray-700">0</span> đơn hàng</div>
            <div class="flex items-center gap-1" id="paginationContainer"></div>
            <div class="flex items-center gap-2">
                <span>Hiển thị</span>
                <select id="pageSize" onchange="applyFilter()" class="border border-gray-200 rounded-lg text-sm px-2 py-1 bg-white">
                    <option value="20" selected>20</option>
                    <option value="50">50</option>
                    <option value="100">100</option>
                </select>
                <span>/ trang</span>
            </div>
        </div>
    </main>

    <script>
        let currentPage = 1;

        function getVisibleRows() {
            const status = document.getElementById('filterStatus').value.toLowerCase();
            const search = document.getElementById('searchInput').value.toLowerCase();
            return Array.from(document.querySelectorAll('.order-row')).filter(row => {
                const matchStatus = !status || row.dataset.status.toLowerCase() === status;
                const matchSearch = !search || row.dataset.search.toLowerCase().includes(search);
                return matchStatus && matchSearch;
            });
        }

        function applyFilter() {
            currentPage = 1;
            renderPage();
        }

        function renderPage() {
            const pageSize = parseInt(document.getElementById('pageSize').value);
            const allRows = Array.from(document.querySelectorAll('.order-row'));
            const visible = getVisibleRows();
            const total = visible.length;
            const totalPages = Math.max(1, Math.ceil(total / pageSize));

            if (currentPage > totalPages) currentPage = totalPages;

            const start = (currentPage - 1) * pageSize;
            const end = start + pageSize;

            allRows.forEach(r => r.style.display = 'none');
            visible.forEach((r, i) => {
                r.style.display = (i >= start && i < end) ? '' : 'none';
            });

            // Sửa lỗi hiển thị bộ đếm đếm dòng
            const currentShowing = total === 0 ? 0 : Math.min(pageSize, total - start);
            document.getElementById('showCount').textContent = currentShowing;
            document.getElementById('totalCount').textContent = total;

            // Render nút phân trang
            const container = document.getElementById('paginationContainer');
            container.innerHTML = '';
            
            if(totalPages <= 1) return; // Không cần hiện nút nếu chỉ có 1 trang

            const pages = [];
            if (totalPages <= 7) {
                for (let i = 1; i <= totalPages; i++) pages.push(i);
            } else {
                pages.push(1);
                if (currentPage > 3) pages.push('...');
                for (let i = Math.max(2, currentPage-1); i <= Math.min(totalPages-1, currentPage+1); i++) pages.push(i);
                if (currentPage < totalPages - 2) pages.push('...');
                pages.push(totalPages);
            }

            // Button Prev
            const prev = document.createElement('button');
            prev.className = 'pagination-btn text-gray-400 hover:bg-gray-100';
            prev.innerHTML = '<i class="fas fa-chevron-left text-[10px]"></i>';
            prev.onclick = () => { if (currentPage > 1) { currentPage--; renderPage(); } };
            container.appendChild(prev);

            pages.forEach(p => {
                const btn = document.createElement('button');
                if (p === '...') {
                    btn.className = 'pagination-btn text-gray-400 cursor-default';
                    btn.textContent = '...';
                } else {
                    btn.className = 'pagination-btn ' + (p === currentPage ? 'active' : 'text-gray-600 hover:bg-gray-100');
                    btn.textContent = p;
                    btn.onclick = () => { currentPage = p; renderPage(); };
                }
                container.appendChild(btn);
            });

            // Button Next
            const next = document.createElement('button');
            next.className = 'pagination-btn text-gray-400 hover:bg-gray-100';
            next.innerHTML = '<i class="fas fa-chevron-right text-[10px]"></i>';
            next.onclick = () => { if (currentPage < totalPages) { currentPage++; renderPage(); } };
            container.appendChild(next);
        }

        function toggleAll(master) {
            document.querySelectorAll('.row-check').forEach(cb => cb.checked = master.checked);
        }

        function exportCSV() {
            const rows = getVisibleRows();
            const lines = [['Mã đơn','Khách hàng','Trạng thái','Ngày tạo','Tổng tiền','TT thanh toán']];
            rows.forEach(r => {
                const cells = r.querySelectorAll('td');
                lines.push([
                    cells[1]?.innerText.trim(),
                    cells[2]?.innerText.trim().replace(/\n/g,' '),
                    cells[4]?.innerText.trim(),
                    cells[5]?.innerText.trim().replace(/\n/g,' '),
                    cells[6]?.innerText.trim(),
                    cells[8]?.innerText.trim(),
                ]);
            });
            const csv = lines.map(l => l.map(v => '"'+(v||'').replace(/"/g,'""')+'"').join(',')).join('\n');
            const a = document.createElement('a');
            a.href = 'data:text/csv;charset=utf-8,\uFEFF' + encodeURIComponent(csv);
            a.download = 'don-hang.csv';
            a.click();
        }

        // Khởi chạy hệ thống sau khi load DOM
        document.addEventListener("DOMContentLoaded", function() {
            renderPage();
        });
    </script>
</body>
</html>