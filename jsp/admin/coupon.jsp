<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Mã Giảm Giá - CHẠM.</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
    </style>
</head>
<body class="bg-gray-50 flex min-h-screen text-gray-800">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="coupons" />
    </jsp:include>

    <main class="flex-1 p-8 overflow-y-auto">
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/header.jsp">
            <jsp:param name="title" value="Quản lý Mã Giảm Giá" />
            <jsp:param name="subtitle" value="Tạo chương trình ưu đãi và cấu hình voucher khuyến mãi cho khách hàng mua sắm" />
            <jsp:param name="actionUrl" value="/admin/coupons/add" />
            <jsp:param name="actionText" value="Thêm mã mới" />
        </jsp:include>
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/search-filter.jsp">
            <jsp:param name="searchAction" value="/admin/coupons" />
            <jsp:param name="searchPlaceholder" value="Tìm kiếm mã giảm giá" />
        </jsp:include>

        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-gray-50/70 border-b border-gray-100 text-[11px] font-bold text-gray-400 uppercase tracking-wider">
                            <th class="p-4 pl-6 w-20">ID</th>
                            <th class="p-4">Mã Khuyến Mãi (Code)</th>
                            <th class="p-4">Phần trăm chiết khấu</th>
                            <th class="p-4">Ngày hết hạn</th>
                            <th class="p-4 text-center w-40">Trạng thái</th>
                            <th class="p-4 pr-6 text-right w-32">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-100 text-sm font-medium text-gray-600">
                        <c:forEach var="coupon" items="${coupons}">
                            <tr class="hover:bg-amber-50/10 transition-colors">
                                <td class="p-4 pl-6 text-gray-400 font-mono text-xs">${coupon.id}</td>
                                <td class="p-4">
                                    <span class="font-mono bg-gray-100 border border-gray-200/60 text-gray-900 font-bold px-3 py-1 rounded-xl text-sm shadow-sm tracking-wide">
                                        ${coupon.code}
                                    </span>
                                </td>
                                <td class="p-4 text-gray-900 font-bold">
                                    <span class="text-amber-600 text-base"><fmt:formatNumber value="${coupon.discountPercent}" pattern="###"/></span>
                                    <span class="text-xs font-normal text-gray-400">% Giảm</span>
                                </td>
                                <td class="p-4 text-gray-500 font-semibold">
                                    <i class="far fa-calendar-alt mr-1 text-gray-300"></i>
                                    <fmt:formatDate value="${coupon.expiryDate}" pattern="dd/MM/yyyy" />
                                </td>
                                <td class="p-4 text-center">
                                    <c:choose>
                                        <c:when test="${coupon.active}">
                                            <span class="inline-flex items-center gap-1 bg-emerald-50 text-emerald-700 text-xs font-bold px-3 py-1 rounded-full border border-emerald-100">
                                                <span class="w-1.5 h-1.5 bg-emerald-500 rounded-full animate-pulse"></span> Đang hoạt động
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="inline-flex items-center gap-1 bg-red-50 text-red-700 text-xs font-bold px-3 py-1 rounded-full border border-red-100">
                                                <span class="w-1.5 h-1.5 bg-red-400 rounded-full"></span> Đã vô hiệu hóa
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="p-4 pr-6 text-right">
                                    <div class="inline-flex items-center gap-1.5">
                                        <a href="/admin/coupons/edit/${coupon.id}" class="w-8 h-8 rounded-xl bg-gray-50 border border-gray-200 text-gray-600 hover:bg-blue-50 hover:text-blue-600 hover:border-blue-100 flex items-center justify-center transition shadow-sm" title="Sửa thông tin mã">
                                            <i class="fas fa-pencil-alt text-xs"></i>
                                        </a>
                                        <a href="/admin/coupons/delete/${coupon.id}" class="w-8 h-8 rounded-xl bg-gray-50 border border-gray-200 text-gray-600 hover:bg-red-50 hover:text-red-600 hover:border-red-100 flex items-center justify-center transition shadow-sm" title="Xóa mã" onclick="return confirm('Bạn có chắc chắn muốn xóa mã giảm giá này? Hàng động này không thể hoàn tác!');">
                                            <i class="fas fa-trash-alt text-xs"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <jsp:include page="/WEB-INF/jsp/admin/layout/pagination.jsp">
                <jsp:param name="pageUrl" value="/admin/coupons" />
            </jsp:include>
        </div>
    </main>
</body>
</html>