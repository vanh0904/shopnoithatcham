<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập Admin - CHẠM</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-gray-100 font-sans flex items-center justify-center min-h-screen">

    <div class="bg-white p-8 rounded-lg shadow-lg w-full max-w-md">

        <!-- Logo -->
        <div class="text-center mb-8">
            <h2 class="text-3xl font-bold text-gray-900">
                CHẠM<span class="text-yellow-500">.</span>
            </h2>
            <p class="text-gray-500 mt-2">Đăng nhập hệ thống quản trị</p>
        </div>

        <!-- Thông báo khi admin vào nhầm /login rồi bị redirect sang đây -->
        <c:if test="${param.adminOnly == 'true'}">
            <div class="bg-yellow-100 border border-yellow-400 text-yellow-700 px-4 py-3 rounded mb-4">
                <i class="fas fa-info-circle mr-1"></i>
                Tài khoản quản trị vui lòng đăng nhập tại đây.
            </div>
        </c:if>

        <!-- Lỗi đăng nhập -->
        <c:if test="${not empty error}">
            <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                <i class="fas fa-exclamation-circle mr-1"></i>
                ${error}
            </div>
        </c:if>

        <!-- Form -->
        <form action="/admin/doLogin" method="post" class="space-y-6">

            <!-- Username -->
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                    Tên đăng nhập
                </label>
                <input type="text" name="username" required
                    class="w-full border border-gray-300 rounded-md px-4 py-2 focus:outline-none focus:ring-2 focus:ring-yellow-500">
            </div>

            <!-- Password -->
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                    Mật khẩu
                </label>
                <input type="password" name="password" required
                    class="w-full border border-gray-300 rounded-md px-4 py-2 focus:outline-none focus:ring-2 focus:ring-yellow-500">
            </div>

            <!-- CAPTCHA (hiện sau 3 lần sai) -->
            <c:if test="${showCaptcha}">
                <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                        Xác nhận: <span class="font-bold text-yellow-600">${captchaQuestion}</span>
                    </label>
                    <input type="text" name="captcha" required
                        placeholder="Nhập kết quả"
                        class="w-full border border-gray-300 rounded-md px-4 py-2 focus:outline-none focus:ring-2 focus:ring-yellow-500">
                </div>
            </c:if>

            <!-- Button -->
            <button type="submit"
                class="w-full bg-yellow-500 hover:bg-yellow-600 text-white font-bold py-2 px-4 rounded focus:outline-none transition duration-300">
                <i class="fas fa-sign-in-alt mr-2"></i>Đăng Nhập
            </button>

        </form>

        <!-- Quay lại trang chủ -->
        <div class="mt-6 text-center text-sm text-gray-500">
            <a href="/" class="text-yellow-600 hover:underline mt-2 inline-block">
                <i class="fas fa-arrow-left mr-1"></i> Quay lại trang chủ
            </a>
        </div>

    </div>
</body>
</html>