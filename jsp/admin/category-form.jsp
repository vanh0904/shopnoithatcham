<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${category != null ? 'Sửa' : 'Thêm'} Danh mục - CHẠM.</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
    </style>
</head>
<body class="bg-gray-50 flex min-h-screen text-gray-800">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="categories" />
    </jsp:include>

    <main class="flex-1 p-8 overflow-y-auto">
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/header.jsp">
            <jsp:param name="title" value="${category != null ? 'Chỉnh sửa Danh Mục' : 'Thêm Danh Mục Mới'}" />
            <jsp:param name="subtitle" value="Cập nhật thông tin phân loại nhóm ngành hàng nội thất" />
            <jsp:param name="actionUrl" value="/admin/categories" />
            <jsp:param name="actionText" value="Quay lại danh sách" />
        </jsp:include>
        
        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-8 max-w-2xl">
            <form action="/admin/categories/save" method="post" class="space-y-6">
                <c:if test="${category != null}">
                    <input type="hidden" name="id" value="${category.id}">
                </c:if>
                
                <div class="space-y-2">
                    <label class="block text-sm font-bold text-gray-700 tracking-tight">Tên danh mục sản phẩm</label>
                    <div class="relative">
                        <input type="text" 
                               name="name" 
                               value="${category != null ? category.name : ''}" 
                               required 
                               placeholder="Ví dụ: Sofa phòng khách, Bàn ăn gỗ tự nhiên..." 
                               class="w-full border border-gray-200 rounded-xl px-4 py-3 text-base text-gray-900 bg-gray-50/50 focus:bg-white focus:outline-none focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 transition-all placeholder-gray-400">
                    </div>
                </div>
                
                <div class="flex justify-end gap-3 pt-4 border-t border-gray-100">
                    <a href="/admin/categories" class="px-5 py-2.5 rounded-xl text-sm font-bold bg-gray-100 text-gray-600 hover:bg-gray-200 transition-colors duration-150">
                        Hủy bỏ
                    </a>
                    <button type="submit" class="bg-amber-500 hover:bg-amber-600 text-white px-6 py-2.5 rounded-xl font-bold text-sm shadow-sm hover:shadow transition-all duration-150 flex items-center gap-2">
                        <i class="fas fa-save text-xs"></i> Lưu danh mục
                    </button>
                </div>
            </form>
        </div>
    </main>
</body>
</html>