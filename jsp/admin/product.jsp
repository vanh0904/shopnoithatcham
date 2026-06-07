<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Sản phẩm - CHẠM Nội Thất</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
    </style>
</head>
<body class="bg-gray-50 flex min-h-screen text-gray-800">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="products"/>
    </jsp:include>

    <main class="flex-1 p-8 overflow-y-auto">
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/header.jsp">
            <jsp:param name="title" value="Quản lý Sản Phẩm"/>
            <jsp:param name="subtitle" value="Cập nhật danh mục trưng bày, quản trị số lượng tồn kho và mức cảnh báo sản phẩm." />
            <jsp:param name="actionUrl" value="/admin/products/add"/>
            <jsp:param name="actionText" value="Thêm mới"/>
        </jsp:include>

        <c:if test="${not empty error}">
            <div class="bg-red-50 border-l-4 border-red-500 text-red-700 px-5 py-4 rounded-xl relative mb-6 shadow-sm flex items-center gap-3">
                <i class="fas fa-exclamation-circle text-lg"></i>
                <span class="block sm:inline font-medium">${error}</span>
            </div>
        </c:if>

        <jsp:include page="/WEB-INF/jsp/admin/layout/search-filter.jsp">
            <jsp:param name="searchAction" value="/admin/products" />
            <jsp:param name="searchPlaceholder" value="Tìm kiếm sản phẩm..." />
        </jsp:include>

        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden mt-6">
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-gray-50/70 border-b border-gray-100 text-[11px] font-bold text-gray-400 uppercase tracking-wider">
                            <th class="p-4 w-16 text-center">ID</th>
                            <th class="p-4">Hình ảnh</th>
                            <th class="p-4">Tên sản phẩm</th>
                            <th class="p-4">Danh mục</th>
                            <th class="p-4">Giá niêm yết</th>
                            <th class="p-4 text-center">Tồn kho</th>
                            <th class="p-4 text-center">Hạn mức báo</th>
                            <th class="p-4 text-center">Trạng thái kho</th>
                            <th class="p-4 text-center w-28">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-100 text-sm font-medium text-gray-600">
                        <c:forEach var="p" items="${products}">
                            <tr class="hover:bg-amber-50/10 transition-colors duration-150">
                                <td class="p-4 text-gray-400 font-mono text-center text-xs">${p.id}</td>

                                <td class="p-4">
                                    <div class="w-14 h-14 rounded-xl overflow-hidden shadow-sm border border-gray-100 shrink-0">
                                        <img src="${p.image}" alt="${p.name}" class="w-full h-full object-cover transform hover:scale-110 transition duration-300">
                                    </div>
                                </td>

                                <td class="p-4 font-bold text-gray-900 text-base max-w-xs truncate">${p.name}</td>

                                <td class="p-4">
                                    <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-gray-100 text-gray-600 border border-gray-200/60">
                                        ${p.category.name}
                                    </span>
                                </td>

                                <td class="p-4 font-extrabold text-amber-600 text-base">
                                    <c:choose>
                                        <c:when test="${p.isOnSale()}">
                                            <span class="line-through text-gray-400 text-xs mr-2"><fmt:formatNumber value="${p.beforeSalePrice}" type="number" pattern="###,###"/> đ</span><br>
                                            <span class="text-red-600"><fmt:formatNumber value="${p.price}" type="number" pattern="###,###"/></span> <span class="text-xs font-normal text-gray-400">đ</span>
                                            <span class="inline-block ml-2 text-red-600 bg-red-50 px-2 py-0.5 rounded text-xs font-bold">-${p.getDiscountPercent()}%</span>
                                        </c:when>
                                        <c:otherwise>
                                            <fmt:formatNumber value="${p.price}" type="number" pattern="###,###"/> <span class="text-xs font-normal text-gray-400">đ</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td class="p-4 text-center text-gray-900 font-bold font-mono">
                                    <c:choose>
                                        <c:when test="${p.stock != null}">
                                            ${p.stock}
                                        </c:when>
                                        <c:otherwise>
                                            0
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td class="p-4 text-center text-gray-400 font-mono">
                                    <c:choose>
                                        <c:when test="${p.minStock != null}">
                                            ${p.minStock}
                                        </c:when>
                                        <c:otherwise>
                                            5
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td class="p-4 text-center whitespace-nowrap">
                                    <c:choose>
                                        <c:when test="${p.stock == null || p.stock <= 0}">
                                            <span class="inline-flex items-center px-3 py-1 rounded-full text-xs font-bold bg-red-50 text-red-600 border border-red-100">
                                                <span class="w-1.5 h-1.5 rounded-full bg-red-500 mr-1.5 animate-pulse"></span> Hết hàng
                                            </span>
                                        </c:when>

                                        <c:when test="${p.minStock != null && p.stock <= p.minStock}">
                                            <span class="inline-flex items-center px-3 py-1 rounded-full text-xs font-bold bg-orange-50 text-orange-600 border border-orange-100">
                                                <span class="w-1.5 h-1.5 rounded-full bg-orange-500 mr-1.5"></span> Sắp hết hàng
                                            </span>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="inline-flex items-center px-3 py-1 rounded-full text-xs font-bold bg-emerald-50 text-emerald-600 border border-emerald-100">
                                                <span class="w-1.5 h-1.5 rounded-full bg-emerald-500 mr-1.5"></span> Đang hoạt động
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td class="p-4 text-center whitespace-nowrap">
                                    <div class="inline-flex items-center gap-1">
                                        <a href="/admin/products/edit/${p.id}" 
                                           class="w-8 h-8 rounded-xl bg-gray-50 border border-gray-200 text-gray-600 hover:bg-blue-50 hover:text-blue-600 hover:border-blue-100 flex items-center justify-center transition shadow-sm" 
                                           title="Sửa thông tin">
                                            <i class="fas fa-pencil-alt text-xs"></i>
                                        </a>

                                        <form action="/admin/products/delete/${p.id}" method="get" class="inline-block" onsubmit="return confirm('Bạn có chắc muốn gỡ bỏ hoàn toàn sản phẩm này khỏi cửa hàng CHẠM?');">
                                            <button type="submit" 
                                                    class="w-8 h-8 rounded-xl bg-gray-50 border border-gray-200 text-gray-600 hover:bg-red-50 hover:text-red-600 hover:border-red-100 flex items-center justify-center transition shadow-sm" 
                                                    title="Xóa sản phẩm">
                                                <i class="fas fa-trash-alt text-xs"></i>
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>

                        <c:if test="${empty products}">
                            <tr>
                                <td colspan="9" class="p-12 text-center text-gray-400">
                                    <div class="flex flex-col items-center justify-center space-y-2 py-6">
                                        <i class="fas fa-box-open text-4xl text-gray-300 opacity-60"></i>
                                        <p class="text-sm font-medium">Chưa có sản phẩm trưng bày nào trong kho của CHẠM.</p>
                                    </div>
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
        <c:if test="${totalPages > 1}">
            <jsp:include page="/WEB-INF/jsp/admin/layout/pagination.jsp">
                <jsp:param name="searchName" value="keyword" />
                <jsp:param name="pageUrl" value="/admin/products" />
            </jsp:include>
        </c:if>
    </main>

</body>
</html>