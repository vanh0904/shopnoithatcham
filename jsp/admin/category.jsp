<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Danh mục - CHẠM.</title>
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
            <jsp:param name="title" value="Quản lý Danh Mục" />
            <jsp:param name="subtitle" value="Phân loại cấu trúc ngành hàng và nhóm sản phẩm nội thất hệ thống" />
            <jsp:param name="actionUrl" value="/admin/categories/add" />
            <jsp:param name="actionText" value="Thêm mới" />
        </jsp:include>
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/search-filter.jsp">
            <jsp:param name="searchAction" value="/admin/categories" />
            <jsp:param name="searchPlaceholder" value="Tìm kiếm danh mục..." />
        </jsp:include>
        
        <c:if test="${not empty deleteError}">
            <div class="mb-4 max-w-4xl rounded-2xl border border-red-200 bg-red-50 px-6 py-4 text-sm text-red-700 shadow-sm">
                ${deleteError}
            </div>
        </c:if>

        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden max-w-4xl">
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-[#0c101a] border-b border-gray-850 text-gray-300 text-[11px] font-bold uppercase tracking-wider">
                            <th class="p-4 pl-6 font-semibold text-center w-28">Mã ID</th>
                            <th class="p-4 font-semibold">Tên danh mục sản phẩm</th>
                            <th class="p-4 font-semibold text-center w-36 pr-6">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-100 text-sm font-medium text-gray-600">
                        <c:forEach var="cat" items="${categories}">
                            <tr class="hover:bg-amber-50/10 transition-colors duration-150">
                                <td class="p-4 pl-6 text-gray-400 font-mono text-center font-semibold text-xs">${cat.id}</td>
                                
                                <td class="p-4 font-bold text-gray-900 text-base">
                                    <div class="flex items-center gap-2.5">
                                        <span class="w-2 h-2 rounded-full bg-amber-500 shadow-sm shadow-amber-500/50"></span>
                                        ${cat.name}
                                    </div>
                                </td>
                                
                                <td class="p-4 pr-6 text-center whitespace-nowrap">
                                    <div class="inline-flex items-center gap-1.5">
                                        <a href="/admin/categories/edit/${cat.id}" 
                                           class="w-8 h-8 rounded-xl bg-gray-50 border border-gray-200 text-gray-600 hover:bg-blue-50 hover:text-blue-600 hover:border-blue-100 flex items-center justify-center transition-all duration-150 shadow-sm"
                                           title="Chỉnh sửa danh mục">
                                            <i class="fas fa-pencil-alt text-xs"></i>
                                        </a>
                                        
                                        <c:choose>
                                            <c:when test="${cat.canDelete}">
                                                <a href="/admin/categories/delete/${cat.id}" 
                                                   class="w-8 h-8 rounded-xl bg-gray-50 border border-gray-200 text-gray-600 hover:bg-red-50 hover:text-red-600 hover:border-red-100 flex items-center justify-center transition-all duration-150 shadow-sm"
                                                   onclick="return confirm('Bạn có chắc chắn muốn xóa danh mục này? Hãy đảm bảo không còn sản phẩm nào thuộc danh mục này.');"
                                                   title="Xóa danh mục">
                                                    <i class="fas fa-trash-alt text-xs"></i>
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="w-8 h-8 rounded-xl bg-gray-100 border border-gray-200 text-gray-400 flex items-center justify-center shadow-sm"
                                                      title="Không thể xóa danh mục đang có sản phẩm">
                                                    <i class="fas fa-trash-alt text-xs"></i>
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <c:if test="${totalPages > 1}">
            <jsp:include page="/WEB-INF/jsp/admin/layout/pagination.jsp">
                <jsp:param name="searchName" value="keyword" />
            </jsp:include>
        </c:if>
    </main>
</body>
</html>