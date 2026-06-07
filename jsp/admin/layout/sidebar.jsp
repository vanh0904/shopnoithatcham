<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<aside class="w-64 bg-[#0c101a] text-gray-400 min-h-screen flex flex-col shadow-xl shrink-0 border-r border-gray-800/40">
    <div class="p-6 border-b border-gray-800/50">
        <h2 class="text-2xl font-extrabold tracking-tight text-white">CHẠM<span class="text-amber-500">.</span></h2>
        <span class="block text-[10px] text-gray-500 uppercase tracking-widest mt-1 font-semibold">Hệ thống quản trị</span>
    </div>
    
    <nav class="flex-1 p-4 space-y-1.5 text-sm font-medium overflow-y-auto">
        <a href="/admin/dashboard" 
           class="flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-150 ${param.active == 'dashboard' ? 'bg-amber-500 text-white font-semibold shadow-md shadow-amber-500/10' : 'hover:bg-gray-800/50 hover:text-white text-gray-400'}">
            <i class="fas fa-chart-pie w-5 ${param.active == 'dashboard' ? 'text-white' : 'text-gray-500'}"></i> Dashboard
        </a>
        
        <a href="/admin/notifications"
           class="flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-150 ${param.active == 'notifications' ? 'bg-amber-500 text-white font-semibold shadow-md shadow-amber-500/10' : 'hover:bg-gray-800/50 hover:text-white text-gray-400'}">
            <i class="fas fa-bell w-5 ${param.active == 'notifications' ? 'text-white' : 'text-gray-500'}"></i> Thông báo
            <c:if test="${adminUnreadCount != null && adminUnreadCount > 0}">
                <span class="ml-auto inline-flex items-center justify-center px-2 py-0.5 text-xs font-bold leading-none text-white bg-red-600 rounded">${adminUnreadCount}</span>
            </c:if>
        </a>
        
        <a href="/admin/products" 
           class="flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-150 ${param.active == 'products' ? 'bg-amber-500 text-white font-semibold shadow-md shadow-amber-500/10' : 'hover:bg-gray-800/50 hover:text-white text-gray-400'}">
            <i class="fas fa-box w-5 ${param.active == 'products' ? 'text-white' : 'text-gray-500'}"></i> Sản phẩm
        </a>
        
        <a href="/admin/categories" 
           class="flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-150 ${param.active == 'categories' ? 'bg-amber-500 text-white font-semibold shadow-md shadow-amber-500/10' : 'hover:bg-gray-800/50 hover:text-white text-gray-400'}">
            <i class="fas fa-tags w-5 ${param.active == 'categories' ? 'text-white' : 'text-gray-500'}"></i> Danh mục
        </a>
        
        <a href="/admin/orders" 
           class="flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-150 ${param.active == 'orders' ? 'bg-amber-500 text-white font-semibold shadow-md shadow-amber-500/10' : 'hover:bg-gray-800/50 hover:text-white text-gray-400'}">
            <i class="fas fa-shopping-cart w-5 ${param.active == 'orders' ? 'text-white' : 'text-gray-500'}"></i> Đơn hàng
        </a>
        
        <a href="/admin/users" 
           class="flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-150 ${param.active == 'users' ? 'bg-amber-500 text-white font-semibold shadow-md shadow-amber-500/10' : 'hover:bg-gray-800/50 hover:text-white text-gray-400'}">
            <i class="fas fa-users w-5 ${param.active == 'users' ? 'text-white' : 'text-gray-500'}"></i> Khách hàng
        </a>
        
        <a href="/admin/consultations" 
           class="flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-150 ${param.active == 'consultations' ? 'bg-amber-500 text-white font-semibold shadow-md shadow-amber-500/10' : 'hover:bg-gray-800/50 hover:text-white text-gray-400'}">
            <i class="fas fa-headset w-5 ${param.active == 'consultations' ? 'text-white' : 'text-gray-500'}"></i> Tư vấn thiết kế
        </a>
        
        <a href="/admin/coupons" 
           class="flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-150 ${param.active == 'coupons' ? 'bg-amber-500 text-white font-semibold shadow-md shadow-amber-500/10' : 'hover:bg-gray-800/50 hover:text-white text-gray-400'}">
            <i class="fas fa-ticket-alt w-5 ${param.active == 'coupons' ? 'text-white' : 'text-gray-500'}"></i> Mã giảm giá
        </a>

        <a href="/admin/slow-products" 
           class="flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-150 ${param.active == 'slow-products' ? 'bg-amber-500 text-white font-semibold shadow-md shadow-amber-500/10' : 'hover:bg-gray-800/50 hover:text-white text-gray-400'}">
            <i class="fas fa-chart-line w-5 ${param.active == 'slow-products' ? 'text-white' : 'text-gray-500'}"></i> SP Bán Chậm
        </a>
        
        <a href="/admin/shop-addresses" 
           class="flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-150 ${param.active == 'shop-addresses' ? 'bg-amber-500 text-white font-semibold shadow-md shadow-amber-500/10' : 'hover:bg-gray-800/50 hover:text-white text-gray-400'}">
            <i class="fas fa-map-marked-alt w-5 ${param.active == 'shop-addresses' ? 'text-white' : 'text-gray-500'}"></i> Shop / Chi nhánh
        </a>
        
        <div class="pt-4 mt-4 border-t border-gray-800/60">
            <a href="/admin/logout" class="flex items-center gap-3 px-4 py-3 text-red-400 hover:bg-red-950/30 rounded-xl transition-all duration-150">
                <i class="fas fa-sign-out-alt w-5"></i> Đăng xuất
            </a>
        </div>
    </nav>
    
    <div class="p-4 border-t border-gray-800/60">
        <a href="/" class="flex items-center justify-center gap-2 text-xs font-semibold bg-gray-800/60 text-gray-300 hover:bg-gray-800 hover:text-white px-4 py-2.5 rounded-xl transition-all duration-150 shadow-sm">
            <i class="fas fa-arrow-left text-[10px]"></i> Xem trang chủ Shop
        </a>
    </div>
</aside>