<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<c:set var="searchName" value="${not empty param.searchName ? param.searchName : 'keyword'}" />
<c:set var="searchValue" value="${param[searchName]}" />

<%-- ĐÃ SỬA: Lấy thẳng pageUrl từ file cha truyền sang để ép đường dẫn chuẩn --%>
<c:set var="requestUri" value="${not empty param.pageUrl ? param.pageUrl : pageContext.request.requestURI}" />

<div class="mt-6 flex items-center justify-center gap-1.5">
    
    <%-- Nút << (Về đầu) --%>
    <c:url var="firstPageUrl" value="${requestUri}">
        <c:param name="page" value="1" />
        <c:if test="${not empty searchValue}">
            <c:param name="${searchName}" value="${searchValue}" />
        </c:if>
    </c:url>
    <a href="${firstPageUrl}" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-200 hover:bg-gray-100 ${currentPage == 1 ? 'pointer-events-none opacity-40' : ''}"><i class="fas fa-angles-left text-xs"></i></a>
    
    <%-- Nút < (Lùi 1) --%>
    <c:url var="prevPageUrl" value="${requestUri}">
        <c:param name="page" value="${currentPage > 1 ? currentPage - 1 : 1}" />
        <c:if test="${not empty searchValue}">
            <c:param name="${searchName}" value="${searchValue}" />
        </c:if>
    </c:url>
    <a href="${prevPageUrl}" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-200 hover:bg-gray-100 ${currentPage == 1 ? 'pointer-events-none opacity-40' : ''}"><i class="fas fa-angle-left text-xs"></i></a>

    <%-- Vòng lặp hiển thị các số trang --%>
    <c:forEach begin="1" end="${totalPages}" var="i">
        <c:choose>
            <c:when test="${i == 1 || i == totalPages || (i >= currentPage - 1 && i <= currentPage + 1)}">
                <c:url var="pageUrl" value="${requestUri}">
                    <c:param name="page" value="${i}" />
                    <c:if test="${not empty searchValue}">
                        <c:param name="${searchName}" value="${searchValue}" />
                    </c:if>
                </c:url>
                <a href="${pageUrl}" 
                   class="w-9 h-9 flex items-center justify-center rounded-lg border ${currentPage == i ? 'bg-[#0c101a] text-white border-gray-900' : 'border-gray-200 hover:bg-gray-100'} font-semibold text-sm">
                   ${i}
                </a>
            </c:when>
            
            <c:when test="${i == 2 && currentPage > 3}">
                <span class="w-9 h-9 flex items-center justify-center text-gray-400">...</span>
            </c:when>
            <c:when test="${i == totalPages - 1 && currentPage < totalPages - 2}">
                <span class="w-9 h-9 flex items-center justify-center text-gray-400">...</span>
            </c:when>
        </c:choose>
    </c:forEach>

    <%-- Nút > (Tiến 1) --%>
    <c:url var="nextPageUrl" value="${requestUri}">
        <c:param name="page" value="${currentPage < totalPages ? currentPage + 1 : totalPages}" />
        <c:if test="${not empty searchValue}">
            <c:param name="${searchName}" value="${searchValue}" />
        </c:if>
    </c:url>
    <a href="${nextPageUrl}" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-200 hover:bg-gray-100 ${currentPage == totalPages ? 'pointer-events-none opacity-40' : ''}"><i class="fas fa-angle-right text-xs"></i></a>
    
    <%-- Nút >> (Đến cuối) --%>
    <c:url var="lastPageUrl" value="${requestUri}">
        <c:param name="page" value="${totalPages}" />
        <c:if test="${not empty searchValue}">
            <c:param name="${searchName}" value="${searchValue}" />
        </c:if>
    </c:url>
    <a href="${lastPageUrl}" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-200 hover:bg-gray-100 ${currentPage == totalPages ? 'pointer-events-none opacity-40' : ''}"><i class="fas fa-angles-right text-xs"></i></a>
    
</div>