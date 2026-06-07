<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Shop - CHẠM Nội Thất</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
    </style>
</head>
<body class="bg-gray-50 flex min-h-screen text-gray-800">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="shop-addresses"/>
    </jsp:include>

    <main class="flex-1 p-8 overflow-y-auto">
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/header.jsp">
            <jsp:param name="title" value="Quản lý Shop"/>
            <jsp:param name="subtitle" value="Quản lý các chi nhánh và điểm trưng bày của CHẠM trên toàn quốc." />
            <jsp:param name="actionUrl" value="/admin/shop-addresses/add"/>
            <jsp:param name="actionText" value="Thêm chi nhánh"/>
        </jsp:include>

        <c:if test="${not empty error}">
            <div class="bg-red-50 border-l-4 border-red-500 text-red-700 px-5 py-4 rounded-xl relative mb-6 shadow-sm flex items-center gap-3">
                <i class="fas fa-exclamation-circle text-lg"></i>
                <span class="block sm:inline font-medium">${error}</span>
            </div>
        </c:if>

        <!-- Search Form -->
        <form action="/admin/shop-addresses" method="GET" class="mb-6 flex gap-2 max-w-4xl">
            <div class="relative flex-1">
                <input type="text" name="keyword" value="${param.keyword}" 
                       placeholder="Tìm kiếm chi nhánh hoặc địa chỉ..." 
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
                            <th class="p-4 w-20 text-center">ID</th>
                            <th class="p-4 w-1/4">Tên chi nhánh</th>
                            <th class="p-4">Địa chỉ</th>
                            <th class="p-4">Điện thoại</th>
                            <th class="p-4 text-center">Khu vực</th>
                            <th class="p-4 text-center w-28">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-100 text-sm font-medium text-gray-600">
                        <c:forEach var="address" items="${shopAddresses}">
                            <tr class="hover:bg-amber-50/10 transition-colors duration-150">
                                <td class="p-4 text-gray-400 font-mono text-center text-xs">${address.id}</td>

                                <td class="p-4 font-bold text-gray-900 text-base">
                                    <div class="flex items-center gap-2.5">
                                        <div class="w-8 h-8 rounded-lg bg-amber-50 border border-amber-100 flex items-center justify-center text-amber-600 shrink-0">
                                            <i class="fas fa-store text-xs"></i>
                                        </div>
                                        <span>${address.name}</span>
                                    </div>
                                </td>

                                <td class="p-4 text-gray-600 font-normal text-sm leading-relaxed">
                                    ${address.address}
                                </td>

                                <td class="p-4 text-gray-700 font-semibold text-sm">${address.phone}</td>

                                <td class="p-4 text-gray-500 text-xs text-center">
                                    <div>Province: ${address.provinceId}</div>
                                    <div>District: ${address.districtId}</div>
                                    <div>Ward: ${address.wardId}</div>
                                </td>

                                <td class="p-4 text-center whitespace-nowrap">
                                    <div class="inline-flex items-center gap-1">
                                        <a href="/admin/shop-addresses/edit/${address.id}" 
                                           class="w-8 h-8 rounded-xl bg-gray-50 border border-gray-200 text-gray-600 hover:bg-blue-50 hover:text-blue-600 hover:border-blue-100 flex items-center justify-center transition shadow-sm" 
                                           title="Sửa shop">
                                            <i class="fas fa-pencil-alt text-xs"></i>
                                        </a>

                                        <a href="/admin/shop-addresses/delete/${address.id}" 
                                           onclick="return confirm('Bạn có chắc muốn xóa shop này khỏi CHẠM?');"
                                           class="w-8 h-8 rounded-xl bg-gray-50 border border-gray-200 text-gray-600 hover:bg-red-50 hover:text-red-600 hover:border-red-100 flex items-center justify-center transition shadow-sm" 
                                           title="Xóa shop">
                                            <i class="fas fa-trash-alt text-xs"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>

                        <c:if test="${empty shopAddresses}">
                            <tr>
                                <td colspan="6" class="p-12 text-center text-gray-400">
                                    <div class="flex flex-col items-center justify-center space-y-2 py-6">
                                        <i class="fas fa-map-marked-alt text-4xl text-gray-300 opacity-60"></i>
                                        <p class="text-sm font-medium">Chưa có shop nào được thiết lập.</p>
                                    </div>
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>

            <jsp:include page="/WEB-INF/jsp/admin/layout/pagination.jsp">
                <jsp:param name="pageUrl" value="/admin/shop-addresses" />
            </jsp:include>
        </div>
    </main>

</body>
</html>