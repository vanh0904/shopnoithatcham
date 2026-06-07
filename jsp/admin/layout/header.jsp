<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<header class="flex justify-between items-center mb-8 bg-white p-4 rounded-lg shadow-sm">
    <div class="flex items-center gap-4">
        <h1 class="text-2xl font-bold text-gray-800">${param.title}</h1>
        <c:if test="${not empty param.actionUrl}">
            <a href="${param.actionUrl}" class="bg-yellow-500 text-white px-4 py-2 rounded font-medium hover:bg-yellow-600 transition text-sm"><i class="fas fa-plus mr-2"></i> ${param.actionText}</a>
        </c:if>
    </div>
    <div class="flex items-center gap-4">
        <span class="text-gray-600">Xin chào, <strong>Admin</strong></span>
        <img src="https://ui-avatars.com/api/?name=Admin&background=random" class="w-10 h-10 rounded-full">
    </div>
</header>
