<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${empty coupon.id ? 'Thêm' : 'Sửa'} Mã Giảm Giá - CHẠM.</title>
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
            <jsp:param name="title" value="${empty coupon.id ? 'Thêm Mã Giảm Giá Mới' : 'Cập Nhật Mã Giảm Giá'}" />
            <jsp:param name="subtitle" value="Cấu hình các thuộc tính khuyến mãi và thời hạn phát hành thẻ quà tặng" />
            <jsp:param name="actionUrl" value="/admin/coupons" />
            <jsp:param name="actionText" value="Quay lại danh sách" />
        </jsp:include>
        
        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-8 max-w-2xl">
            <form action="/admin/coupons/save" method="post" class="space-y-6">
                <input type="hidden" name="id" value="${coupon.id}">
                
                <div>
                    <label class="block text-xs font-bold text-gray-400 uppercase tracking-wider mb-2">Mã cấu hình (Code)</label>
                    <div class="relative shadow-sm rounded-xl">
                        <div class="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-gray-400">
                            <i class="fas fa-ticket-alt text-xs"></i>
                        </div>
                        <input type="text" name="code" value="${coupon.code}" required 
                               class="w-full bg-gray-50 border border-gray-200 rounded-xl pl-10 pr-4 py-3 font-mono font-bold text-gray-900 placeholder-gray-400 focus:bg-white focus:outline-none focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 transition-all uppercase" 
                               placeholder="VD: CHAMNET10">
                    </div>
                </div>
                
                <div>
                    <label class="block text-xs font-bold text-gray-400 uppercase tracking-wider mb-2">Phần trăm khấu trừ (%)</label>
                    <div class="relative shadow-sm rounded-xl">
                        <div class="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-gray-400">
                            <i class="fas fa-percent text-xs"></i>
                        </div>
                        <input type="number" name="discountPercent" value="${coupon.discountPercent}" required min="1" max="100" 
                               class="w-full bg-gray-50 border border-gray-200 rounded-xl pl-10 pr-4 py-3 font-semibold text-gray-900 focus:bg-white focus:outline-none focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 transition-all"
                               placeholder="Nhập từ 1 đến 100">
                    </div>
                </div>
                
                <div>
                    <label class="block text-xs font-bold text-gray-400 uppercase tracking-wider mb-2">Thời hạn sử dụng</label>
                    <div class="relative shadow-sm rounded-xl">
                        <div class="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-gray-400">
                            <i class="far fa-calendar-alt text-xs"></i>
                        </div>
                        <input type="date" name="expiryDateStr" value="<fmt:formatDate value='${coupon.expiryDate}' pattern='yyyy-MM-dd'/>" required 
                               class="w-full bg-gray-50 border border-gray-200 rounded-xl pl-10 pr-4 py-3 font-semibold text-gray-900 focus:bg-white focus:outline-none focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 transition-all">
                    </div>
                </div>
                
                <div class="bg-gray-50 border border-gray-200/60 rounded-xl p-4 flex items-center">
                    <label class="relative flex items-center cursor-pointer select-none">
                        <input type="checkbox" name="active" value="true" ${empty coupon.id || coupon.active ? 'checked' : ''} 
                               class="w-5 h-5 border border-gray-300 text-amber-500 bg-white rounded-lg focus:ring-amber-500/20 focus:ring-offset-0 focus:outline-none cursor-pointer checked:bg-amber-500 accent-amber-500">
                        <div class="ml-3">
                            <span class="block text-sm font-bold text-gray-900">Kích hoạt trạng thái</span>
                            <span class="block text-xs text-gray-400 mt-0.5">Cho phép người dùng áp dụng mã này trực tiếp tại cổng thanh toán đơn hàng.</span>
                        </div>
                    </label>
                </div>
                
                <div class="pt-2">
                    <button type="submit" class="w-full sm:w-auto inline-flex items-center justify-center gap-2 bg-gray-900 text-white font-bold px-6 py-3 rounded-xl hover:bg-gray-800 active:scale-[0.99] shadow-md shadow-gray-900/10 transition-all">
                        <i class="fas fa-save text-xs"></i> Lưu cấu hình mã
                    </button>
                </div>
            </form>
        </div>
    </main>
</body>
</html>