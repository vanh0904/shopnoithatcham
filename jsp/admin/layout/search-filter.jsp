<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%-- ĐÃ SỬA: Lấy dữ liệu từ param.searchAction do file cha truyền vào --%>
<c:set var="finalAction" value="${not empty param.searchAction ? param.searchAction : pageContext.request.requestURI}" />
<c:url var="searchActionUrl" value="${finalAction}" />

<c:set var="searchName" value="${not empty param.searchName ? param.searchName : 'keyword'}" />
<c:set var="searchPlaceholder" value="${not empty param.searchPlaceholder ? param.searchPlaceholder : 'Tìm kiếm...'}" />

<form action="${searchActionUrl}" method="GET" class="mb-6 flex gap-2 max-w-4xl">
    <div class="relative flex-1">
        <input type="text" 
               name="${searchName}" 
               value="${param[searchName]}" 
               placeholder="${fn:escapeXml(searchPlaceholder)}" 
               class="w-full pl-10 pr-4 py-2.5 rounded-xl border border-gray-200 focus:outline-none focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 transition-all">
        <i class="fas fa-search absolute left-3.5 top-3.5 text-gray-400"></i>
    </div>
    <button type="submit" class="px-6 py-2.5 bg-[#0c101a] text-white rounded-xl hover:bg-gray-800 transition-colors font-medium">
        Tìm kiếm
    </button>
</form>