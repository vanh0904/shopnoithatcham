<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="../layout/header.jsp" />

<section class="py-20 bg-gray-50 min-h-[70vh] flex items-center">
    <div class="container mx-auto px-4">
        <div class="max-w-md mx-auto bg-white rounded-lg shadow-sm p-8">
            <div class="text-center mb-8">
                <h2 class="text-3xl font-bold text-gray-900 mb-2">Đăng Nhập</h2>
                <p class="text-gray-500">Chào mừng bạn quay trở lại</p>
            </div>

            <%-- Đăng ký thành công --%>
            <c:if test="${param.success == 'true'}">
                <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">
                    Đăng ký thành công! Vui lòng đăng nhập.
                </div>
            </c:if>

            <%-- Lỗi đăng nhập --%>
            <c:if test="${not empty error}">
                <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                    ${error}
                </div>
            </c:if>

            <form action="/login" method="post" class="space-y-6">
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Email hoặc tên đăng nhập</label>
                    <input type="text" name="username" required
                        class="w-full border border-gray-300 rounded-md px-4 py-2 focus:outline-none focus:ring-2 focus:ring-yellow-500">
                </div>

                <div>
                	<label class="block text-sm font-medium text-gray-700 mb-2">Mật khẩu</label>
                    <input type="password" name="password" required
                        class="w-full border border-gray-300 rounded-md px-4 py-2 focus:outline-none focus:ring-2 focus:ring-yellow-500">
                </div>

                <%-- CAPTCHA hiện sau 3 lần sai --%>
                <c:if test="${showCaptcha}">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">Mã xác nhận (Captcha)</label>
                        <div class="flex items-center gap-4">
                            <div class="bg-gray-200 px-4 py-2 rounded font-mono text-lg font-bold tracking-widest select-none">
                                ${captchaQuestion}
                            </div>
                            <input type="text" name="captcha" required
                                placeholder="Nhập kết quả"
                                class="flex-1 border border-gray-300 rounded-md px-4 py-2 focus:outline-none focus:ring-2 focus:ring-yellow-500">
                        </div>
                    </div>
                </c:if>

                <button type="submit"
                    class="w-full bg-yellow-500 hover:bg-yellow-600 text-white font-bold py-3 px-4 rounded focus:outline-none focus:shadow-outline transition duration-300">
                    Đăng Nhập
                </button>
            </form>

            <div class="mt-4 text-center">
                <a href="/forgot-password" class="text-sm text-yellow-600 hover:underline font-medium">Quên mật khẩu?</a>
            </div>

            <div class="mt-6 text-center text-gray-600">
                Chưa có tài khoản?
                <a href="/register" class="text-yellow-600 hover:underline font-medium">Đăng ký ngay</a>
            </div>
        </div>
    </div>
</section>

<jsp:include page="../layout/footer.jsp" />