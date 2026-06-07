<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="../layout/header.jsp" />

<section class="py-20 bg-gray-50 min-h-[70vh] flex items-center">
    <div class="container mx-auto px-4">
        <div class="max-w-md mx-auto bg-white rounded-lg shadow-sm p-8">
            <div class="text-center mb-8">
                <h2 class="text-3xl font-bold text-gray-900 mb-2">Quên Mật Khẩu</h2>
                <p class="text-gray-500">Nhập thông tin để lấy lại mật khẩu</p>
            </div>
            
            <c:if test="${not empty success}">
                <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">
                    ${success}
                </div>
            </c:if>
            
            <c:if test="${not empty error}">
                <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                    ${error}
                </div>
            </c:if>
            
            <form action="/forgot-password" method="post" class="space-y-6">
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Tên đăng nhập</label>
                    <input type="text" name="username" required class="w-full border border-gray-300 rounded-md px-4 py-2 focus:outline-none focus:ring-2 focus:ring-yellow-500">
                </div>
                
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Email đã đăng ký</label>
                    <input type="email" name="email" required class="w-full border border-gray-300 rounded-md px-4 py-2 focus:outline-none focus:ring-2 focus:ring-yellow-500">
                </div>
                
                <button type="submit" class="w-full bg-yellow-500 hover:bg-yellow-600 text-white font-bold py-3 px-4 rounded focus:outline-none focus:shadow-outline transition duration-300">
                    Lấy Lại Mật Khẩu
                </button>
            </form>
            
            <div class="mt-6 text-center text-gray-600">
                <a href="/login" class="text-yellow-600 hover:underline font-medium"><i class="fas fa-arrow-left mr-1"></i> Quay lại đăng nhập</a>
            </div>
        </div>
    </div>
</section>

<jsp:include page="../layout/footer.jsp" />
