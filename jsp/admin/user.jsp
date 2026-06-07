<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Khách hàng - CHẠM</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
    </style>
</head>
<body class="bg-gray-50 flex min-h-screen text-gray-800">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="users" />
    </jsp:include>

    <main class="flex-1 p-8 overflow-y-auto">
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/header.jsp">
            <jsp:param name="title" value="Quản lý Khách Hàng" />
            <jsp:param name="subtitle" value="Danh sách tài khoản khách hàng đăng ký mua sắm tại nội thất CHẠM (Hệ thống tự động lọc ẩn tài khoản ADMIN)." />
        </jsp:include>

        <jsp:include page="/WEB-INF/jsp/admin/layout/search-filter.jsp">
            <jsp:param name="searchAction" value="/admin/users" />
            <jsp:param name="searchPlaceholder" value="Tìm kiếm tên, email hoặc tài khoản" />
        </jsp:include>

        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden mt-6">
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-gray-50/70 border-b border-gray-100 text-[11px] font-bold text-gray-400 uppercase tracking-wider">
                            <th class="p-4 font-bold text-center w-16">STT</th>
                            <th class="p-4 font-bold">Khách hàng</th>
                            <th class="p-4 font-bold">Tài khoản</th>
                            <th class="p-4 font-bold text-center">Vai trò</th>
                            <th class="p-4 font-bold text-center">Trạng thái</th>
                            <th class="p-4 font-bold text-center w-32">Kiểm duyệt</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-100 text-sm font-medium text-gray-600">
                        <c:set var="stt" value="${(currentPage - 1) * 7 + 1}" />
                        
                        <c:forEach var="user" items="${users}">
                            <c:if test="${user.role != 'ADMIN' && user.role != 'ROLE_ADMIN'}">
                                <tr class="hover:bg-amber-50/10 transition-colors duration-150">
                                    <td class="p-4 text-gray-400 font-mono text-center text-xs">${stt}</td>
                                    
                                    <td class="p-4">
                                        <div class="flex items-center gap-3">
                                            <div class="w-10 h-10 rounded-full bg-gradient-to-tr from-amber-500 to-amber-600 flex items-center justify-center text-white font-bold text-sm shadow-sm uppercase shrink-0">
                                                <c:out value="${user.fullName != null && user.fullName.length() > 0 ? user.fullName.substring(0,1) : 'U'}" />
                                            </div>
                                            <div>
                                                <span class="block font-bold text-gray-900 text-base leading-tight">${user.fullName}</span>
                                                <span class="block text-xs text-gray-400 font-mono mt-0.5">${user.email}</span>
                                            </div>
                                        </div>
                                    </td>
                                    
                                    <td class="p-4 text-gray-900 font-bold font-mono">${user.username}</td>
                                    
                                    <td class="p-4 text-center">
                                        <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-blue-50 text-blue-600 border border-blue-100/70">
                                            USER
                                        </span>
                                    </td>
                                    
                                    <td class="p-4 text-center whitespace-nowrap">
                                        <c:choose>
                                            <c:when test="${user.locked}">
                                                <span class="inline-flex items-center px-2.5 py-1 rounded-xl text-xs font-bold bg-red-50 text-red-700 border border-red-100">
                                                    <i class="fas fa-lock mr-1.5 text-[10px]"></i> Đã khóa
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="inline-flex items-center px-2.5 py-1 rounded-xl text-xs font-bold bg-emerald-50 text-emerald-700 border border-emerald-100">
                                                    <i class="fas fa-circle text-[6px] mr-1.5 text-emerald-500 animate-pulse"></i> Hoạt động
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    
                                    <td class="p-4 text-center whitespace-nowrap">
                                        <c:choose>
                                            <c:when test="${user.locked}">
                                                <a href="/admin/users/toggle-lock/${user.id}" 
                                                   class="inline-flex items-center gap-1 text-xs font-bold bg-emerald-50 text-emerald-600 border border-emerald-100 px-3 py-1.5 rounded-xl hover:bg-emerald-600 hover:text-white transition-all duration-200 shadow-sm"
                                                   onclick="return confirm('Bạn có muốn mở khóa cho tài khoản khách hàng này hoạt động trở lại?');">
                                                    <i class="fas fa-unlock-alt"></i> Mở khóa
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="/admin/users/toggle-lock/${user.id}" 
                                                   class="inline-flex items-center gap-1 text-xs font-bold bg-red-50 text-red-600 border border-red-100 px-3 py-1.5 rounded-xl hover:bg-red-600 hover:text-white transition-all duration-200 shadow-sm"
                                                   onclick="return confirm('Bạn có chắc chắn muốn đình chỉ (Khóa) quyền truy cập của tài khoản này?');">
                                                    <i class="fas fa-user-slash"></i> Khóa lại
                                                </a>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                                
                                <c:set var="stt" value="${stt + 1}" />
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <jsp:include page="/WEB-INF/jsp/admin/layout/pagination.jsp">
                <jsp:param name="pageUrl" value="/admin/users" />
            </jsp:include>
            
            <c:if var="hasNoData" test="${stt == 1}">
                <div class="text-center py-12 text-gray-400">
                    <i class="fas fa-users-slash text-3xl block mb-2 opacity-40"></i> Không tìm thấy tài khoản khách hàng nào trong hệ thống.
                </div>
            </c:if>
        </div>
    </main>
</body>
</html>