<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Sản phẩm bán chậm - CHẠM.</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
    </style>
</head>
<body class="bg-gray-50 flex min-h-screen text-gray-800">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="slow-products" />
    </jsp:include>

    <main class="flex-1 p-8 overflow-y-auto">
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/header.jsp">
            <jsp:param name="title" value="Sản phẩm bán chậm" />
            <jsp:param name="subtitle" value="Phân tích các mặt hàng nội thất có tốc độ tiêu thụ thấp để lên kế hoạch kích cầu hoặc xả kho." />
        </jsp:include>

        <!-- Search Form -->
        <form action="/admin/slow-products" method="GET" class="mb-6 flex gap-2 max-w-4xl">
            <div class="relative flex-1">
                <input type="text" name="keyword" value="${param.keyword}" 
                       placeholder="Tìm kiếm sản phẩm bán chậm..." 
                       class="w-full pl-10 pr-4 py-2.5 rounded-xl border border-gray-200 focus:outline-none focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 transition-all">
                <i class="fas fa-search absolute left-3.5 top-3.5 text-gray-400"></i>
            </div>
            <button type="submit" class="px-6 py-2.5 bg-[#0c101a] text-white rounded-xl hover:bg-gray-800 transition-colors font-medium">
                Tìm kiếm
            </button>
        </form>

        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden mt-6">
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-gray-50/70 border-b border-gray-100 text-[11px] font-bold text-gray-400 uppercase tracking-wider">
                            <th class="p-4 pl-6 w-20">ID</th>
                            <th class="p-4 w-24">Hình ảnh</th>
                            <th class="p-4">Tên sản phẩm nội thất</th>
                            <th class="p-4 text-center">Tồn kho hiện tại</th>
                            <th class="p-4 text-center">Số lượng đã bán</th>
                            <th class="p-4 text-right">Đơn giá</th>
                            <th class="p-4 pr-6 text-right">Tổng doanh thu thu về</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-100 text-sm font-medium text-gray-600">
                        <c:forEach var="entry" items="${slowProducts}" varStatus="status">
                            <tr class="hover:bg-amber-50/10 transition-colors">
                                <td class="p-4 pl-6 font-mono text-xs text-gray-400">${entry.key.id}</td>
                                <td class="p-4">
                                    <div class="w-14 h-14 rounded-xl overflow-hidden border border-gray-100 bg-gray-50 shadow-inner flex items-center justify-center">
                                        <img src="${entry.key.image}" alt="${entry.key.name}" class="w-full h-full object-cover transform hover:scale-105 transition-transform duration-300">
                                    </div>
                                </td>
                                <td class="p-4">
                                    <span class="text-gray-900 font-bold block text-base">${entry.key.name}</span>
                                    <span class="text-[11px] text-gray-400 font-medium block mt-0.5">Sản phẩm hệ thống</span>
                                </td>
                                <td class="p-4 text-center">
                                    <c:choose>
                                        <c:when test="${entry.key.stock > 0}">
                                            <span class="inline-flex items-center gap-1 bg-emerald-50 text-emerald-700 text-xs font-bold px-2.5 py-1 rounded-lg border border-emerald-100">
                                                ${entry.key.stock} sản phẩm
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="inline-flex items-center gap-1 bg-red-50 text-red-600 text-xs font-bold px-2.5 py-1 rounded-lg border border-red-100">
                                                Hết hàng (0)
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="p-4 text-center">
                                    <span class="inline-flex items-center justify-center font-bold font-mono bg-rose-50 text-rose-600 border border-rose-100/70 h-7 min-w-[28px] px-2 rounded-lg text-xs">
                                        ${entry.value}
                                    </span>
                                </td>
                                <td class="p-4 text-right font-bold text-gray-900">
                                    <c:choose>
                                        <c:when test="${entry.key.isOnSale()}">
                                            <span class="text-xs text-gray-400 line-through mr-2">
                                                <fmt:formatNumber value="${entry.key.beforeSalePrice}" type="number" pattern="###,###"/> đ
                                            </span><br>
                                            <span class="text-red-600"><fmt:formatNumber value="${entry.key.price}" type="number" pattern="###,###"/> đ</span>
                                            <span class="inline-block ml-2 text-red-600 bg-red-50 px-1.5 py-0.5 rounded text-xs font-bold">-${entry.key.getDiscountPercent()}%</span>
                                        </c:when>
                                        <c:otherwise>
                                            <fmt:formatNumber value="${entry.key.price}" type="number" pattern="###,###"/> <span class="text-xs font-normal text-gray-400">đ</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="p-4 pr-6 text-right font-extrabold text-amber-600 text-base">
                                    <fmt:formatNumber value="${entry.key.price * entry.value}" type="number" pattern="###,###"/> <span class="text-xs font-bold text-amber-500/70">đ</span>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            
            <c:if test="${empty slowProducts}">
                <div class="text-center py-12 text-gray-400">
                    <i class="fas fa-chart-bar text-3xl block mb-2 opacity-40"></i> Không tìm thấy dữ liệu thống kê sản phẩm bán chậm.
                </div>
            </c:if>
        </div>

        <!-- Pagination -->
        <c:if test="${totalPages > 1}">
            <div class="mt-6 flex items-center justify-center gap-1.5">
                <%-- Nút << (Về đầu) và < (Lùi 1) --%>
                <a href="?page=1&keyword=${param.keyword}" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-200 hover:bg-gray-100"><i class="fas fa-angles-left text-xs"></i></a>
                <a href="?page=${currentPage > 1 ? currentPage - 1 : 1}&keyword=${param.keyword}" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-200 hover:bg-gray-100"><i class="fas fa-angle-left text-xs"></i></a>

                <%-- Logic hiển thị --%>
                <c:forEach begin="1" end="${totalPages}" var="i">
                    <%-- Chỉ hiển thị nếu: Là trang đầu/cuối, hoặc nằm trong khoảng 2 trang xung quanh trang hiện tại --%>
                    <c:if test="${i == 1 || i == totalPages || (i >= currentPage - 1 && i <= currentPage + 1)}">
                        <a href="?page=${i}&keyword=${param.keyword}" 
                           class="w-9 h-9 flex items-center justify-center rounded-lg border ${currentPage == i ? 'bg-[#0c101a] text-white border-gray-900' : 'border-gray-200 hover:bg-gray-100'} font-semibold text-sm">
                           ${i}
                        </a>
                    </c:if>
                    
                    <%-- Hiển thị dấu ... --%>
                    <c:if test="${(i == 2 && currentPage > 3) || (i == totalPages - 1 && currentPage < totalPages - 2)}">
                        <span class="w-9 h-9 flex items-center justify-center text-gray-400">...</span>
                    </c:if>
                </c:forEach>

                <%-- Nút > (Tiến 1) và >> (Đến cuối) --%>
                <a href="?page=${currentPage < totalPages ? currentPage + 1 : totalPages}&keyword=${param.keyword}" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-200 hover:bg-gray-100"><i class="fas fa-angle-right text-xs"></i></a>
                <a href="?page=${totalPages}&keyword=${param.keyword}" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-200 hover:bg-gray-100"><i class="fas fa-angles-right text-xs"></i></a>
            </div>
        </c:if>
    </main>
</body>
</html>