<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Tư vấn thiết kế - CHẠM.</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
    </style>
</head>
<body class="bg-gray-50 flex min-h-screen text-gray-800">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="consultations" />
    </jsp:include>

    <main class="flex-1 p-8 overflow-y-auto">
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/header.jsp">
            <jsp:param name="title" value="Tư vấn thiết kế" />
            <jsp:param name="subtitle" value="Lắng nghe ý tưởng và quản lý lịch hẹn không gian nội thất của khách hàng" />
        </jsp:include>

        <jsp:include page="/WEB-INF/jsp/admin/layout/search-filter.jsp">
            <jsp:param name="searchAction" value="/admin/consultations" />
            <jsp:param name="searchPlaceholder" value="Tìm kiếm tên, số điện thoại, loại hoặc trạng thái" />
        </jsp:include>

        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
            <c:choose>
                <c:when test="${empty consultations}">
                    <div class="p-16 text-center">
                        <div class="w-16 h-16 bg-gray-50 border border-gray-100 rounded-2xl flex items-center justify-center mx-auto mb-4">
                            <i class="fas fa-folder-open text-gray-300 text-xl"></i>
                        </div>
                        <h3 class="text-sm font-bold text-gray-800">Hộp thư trống</h3>
                        <p class="text-xs text-gray-400 mt-1 max-w-xs mx-auto">Hiện tại hệ thống chưa tiếp nhận bất kỳ yêu cầu tư vấn thiết kế nội thất nào từ phía khách hàng.</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="overflow-x-auto">
                        <table class="w-full text-left border-collapse">
                            <thead>
                                <tr class="bg-gray-50/70 border-b border-gray-100 text-[11px] font-bold text-gray-400 uppercase tracking-wider">
                                    <th class="p-4 pl-6">Ngày gửi</th>
                                    <th class="p-4">Khách hàng</th>
                                    <th class="p-4">Số điện thoại</th>
                                    <th class="p-4">Loại không gian</th>
                                    <th class="p-4">Nội dung tóm tắt</th>
                                    <th class="p-4 text-center">Trạng thái</th>
                                    <th class="p-4 pr-6 text-right">Hành động</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-gray-100 text-sm">
                                <c:forEach var="item" items="${consultations}">
                                    <tr class="hover:bg-amber-50/10 transition-colors">
                                        <td class="p-4 pl-6 text-gray-500 font-medium">
                                            <fmt:formatDate value="${item.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                                        </td>
                                        <td class="p-4">
                                            <span class="font-bold text-gray-900 block">${item.name}</span>
                                        </td>
                                        <td class="p-4">
                                            <span class="text-gray-700 font-semibold font-mono bg-gray-100/70 px-2 py-0.5 rounded-lg text-xs border border-gray-200/40">${item.phone}</span>
                                        </td>
                                        <td class="p-4">
                                            <span class="inline-flex items-center gap-1.5 text-xs font-semibold text-amber-700 bg-amber-50 px-2.5 py-1 rounded-xl border border-amber-100">
                                                <i class="fas fa-vector-square text-[10px]"></i> ${item.type}
                                            </span>
                                        </td>
                                        <td class="p-4 text-gray-500 max-w-xs truncate font-medium" title="${item.message}">
                                            ${item.message}
                                        </td>
                                        <td class="p-4 text-center">
                                            <c:choose>
                                                <c:when test="${item.status == 'Chưa xử lý'}">
                                                    <span class="inline-flex items-center gap-1 bg-red-50 text-red-700 text-xs font-bold px-3 py-1 rounded-full border border-red-100">
                                                        <i class="fas fa-clock text-[10px]"></i> ${item.status}
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="inline-flex items-center gap-1 bg-emerald-50 text-emerald-700 text-xs font-bold px-3 py-1 rounded-full border border-emerald-100">
                                                        <i class="fas fa-check-circle text-[10px]"></i> ${item.status}
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="p-4 pr-6 text-right">
                                            <div class="inline-flex items-center gap-2">
                                                <button onclick="showModal('${item.name}', '${item.phone}', '${item.type}', '${item.message.replace("'", "\\'")}', '${item.status}')" class="inline-flex items-center gap-1 text-xs font-bold text-gray-700 bg-gray-100 border border-gray-200 px-3 py-1.5 rounded-xl hover:bg-gray-200 hover:text-gray-900 transition shadow-sm">
                                                    <i class="far fa-eye"></i> Xem dữ liệu
                                                </button>
                                                <c:if test="${item.status == 'Chưa xử lý'}">
                                                    <a href="/admin/consultations/update-status/${item.id}?status=Đã liên hệ" class="inline-flex items-center gap-1 text-xs font-bold text-white bg-blue-600 border border-blue-700/30 px-3 py-1.5 rounded-xl hover:bg-blue-700 transition shadow-sm shadow-blue-100">
                                                        <i class="fas fa-phone-alt text-[9px]"></i> Đã liên hệ
                                                    </a>
                                                </c:if>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <jsp:include page="/WEB-INF/jsp/admin/layout/pagination.jsp">
                        <jsp:param name="pageUrl" value="/admin/consultations" />
                    </jsp:include>
                </c:otherwise>
            </c:choose>
        </div>
    </main>

    <div id="detailModal" class="fixed inset-0 bg-gray-900/40 backdrop-blur-sm hidden items-center justify-center z-50 transition-all">
        <div class="bg-white rounded-2xl shadow-xl border border-gray-100 w-full max-w-lg mx-4 overflow-hidden transform scale-100 transition-transform">
            <div class="flex justify-between items-center px-6 py-4 border-b border-gray-100 bg-gray-50/80">
                <div class="flex items-center gap-2">
                    <i class="fas fa-info-circle text-amber-500"></i>
                    <h3 class="text-base font-bold text-gray-900">Chi tiết yêu cầu tư vấn</h3>
                </div>
                <button onclick="closeModal()" class="w-8 h-8 rounded-full bg-white border border-gray-200 text-gray-400 hover:text-gray-700 hover:shadow-sm flex items-center justify-center transition">
                    <i class="fas fa-times text-sm"></i>
                </button>
            </div>
            <div class="p-6 space-y-4 text-sm">
                <div class="grid grid-cols-2 gap-4">
                    <div>
                        <label class="block text-xs font-semibold text-gray-400 uppercase tracking-wider mb-1">Khách hàng</label>
                        <div id="modalName" class="text-gray-900 font-bold text-base"></div>
                    </div>
                    <div>
                        <label class="block text-xs font-semibold text-gray-400 uppercase tracking-wider mb-1">Số điện thoại</label>
                        <div id="modalPhone" class="text-gray-900 font-mono font-bold text-base"></div>
                    </div>
                </div>
                
                <div class="grid grid-cols-2 gap-4 pt-2 border-t border-gray-50">
                    <div>
                        <label class="block text-xs font-semibold text-gray-400 uppercase tracking-wider mb-1">Loại không gian</label>
                        <div id="modalType" class="inline-flex text-xs font-bold text-amber-700 bg-amber-50 px-2 py-0.5 rounded-lg border border-amber-100"></div>
                    </div>
                    <div>
                        <label class="block text-xs font-semibold text-gray-400 uppercase tracking-wider mb-1">Trạng thái</label>
                        <div id="modalStatus" class="font-bold text-xs mt-0.5"></div>
                    </div>
                </div>
                
                <div class="pt-3 border-t border-gray-100">
                    <label class="block text-xs font-semibold text-gray-400 uppercase tracking-wider mb-1.5">Ý tưởng & Nội dung chi tiết</label>
                    <div id="modalMessage" class="text-gray-700 bg-gray-50 p-4 rounded-xl border border-gray-200/70 text-xs leading-relaxed font-medium whitespace-pre-wrap max-h-48 overflow-y-auto"></div>
                </div>
            </div>
            <div class="px-6 py-3.5 border-t border-gray-100 bg-gray-50/50 flex justify-end">
                <button onclick="closeModal()" class="bg-gray-900 text-white text-xs font-bold px-4 py-2 rounded-xl hover:bg-gray-800 transition shadow-sm">Đóng cửa sổ</button>
            </div>
        </div>
    </div>

    <script>
        function showModal(name, phone, type, message, status) {
            document.getElementById('modalName').textContent = name;
            document.getElementById('modalPhone').textContent = phone;
            document.getElementById('modalType').textContent = type;
            document.getElementById('modalMessage').textContent = message;
            
            const statusEl = document.getElementById('modalStatus');
            statusEl.textContent = status;
            if (status === 'Chưa xử lý') {
                statusEl.className = 'inline-flex items-center gap-1 bg-red-50 text-red-700 text-xs font-bold px-2.5 py-0.5 rounded-lg border border-red-100';
            } else {
                statusEl.className = 'inline-flex items-center gap-1 bg-emerald-50 text-emerald-700 text-xs font-bold px-2.5 py-0.5 rounded-lg border border-emerald-100';
            }
            
            document.getElementById('detailModal').classList.remove('hidden');
            document.getElementById('detailModal').classList.add('flex');
        }

        function closeModal() {
            document.getElementById('detailModal').classList.add('hidden');
            document.getElementById('detailModal').classList.remove('flex');
        }
    </script>
</body>
</html>