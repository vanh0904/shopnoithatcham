<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CHẠM - Nội Thất Cao Cấp</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .product-card:hover img { transform: scale(1.05); }
        .product-card img { transition: transform 0.3s ease; }
    </style>
</head>
<body class="bg-gray-50 text-gray-800 font-sans">
    <header class="bg-white shadow-sm sticky top-0 z-50">
        <div class="container mx-auto px-4">
            <div class="flex justify-between items-center h-20">
                <a href="${pageContext.request.contextPath}/" class="text-3xl font-bold tracking-tighter text-gray-900">CHẠM<span class="text-yellow-500">.</span></a>
                
                <nav class="hidden md:flex space-x-8 h-full items-center">
                    <a href="${pageContext.request.contextPath}/" class="text-gray-600 hover:text-yellow-600 font-medium transition">TRANG CHỦ</a>
                    
                    <div class="group h-full flex items-center relative">
                        <a href="${pageContext.request.contextPath}/products" class="text-gray-600 hover:text-yellow-600 font-medium transition flex items-center h-full">
                            SẢN PHẨM <i class="fas fa-chevron-down text-xs ml-1"></i>
                        </a>
                        <div class="absolute top-full left-1/2 transform -translate-x-1/2 w-[800px] bg-white shadow-xl border-t border-gray-100 p-6 hidden group-hover:flex gap-8 z-50">
                            <div class="flex-1 grid grid-cols-3 gap-6">
                                <div>
                                    <h4 class="font-bold text-gray-900 mb-3 border-b pb-2">Phòng Khách</h4>
                                    <ul class="space-y-2 text-sm text-gray-600">
                                        <li><a href="${pageContext.request.contextPath}/products?categoryId=1" class="hover:text-yellow-600">Sofa</a></li>
                                        <li><a href="${pageContext.request.contextPath}/products?categoryId=2" class="hover:text-yellow-600">Bàn Trà</a></li>
                                        <li><a href="${pageContext.request.contextPath}/products?categoryId=3" class="hover:text-yellow-600">Ghế Thư Giãn</a></li>
                                    </ul>
                                </div>
                                <div>
                                    <h4 class="font-bold text-gray-900 mb-3 border-b pb-2">Phòng Ăn</h4>
                                    <ul class="space-y-2 text-sm text-gray-600">
                                        <li><a href="${pageContext.request.contextPath}/products?categoryId=2" class="hover:text-yellow-600">Bàn Ăn</a></li>
                                        <li><a href="${pageContext.request.contextPath}/products?categoryId=3" class="hover:text-yellow-600">Ghế Ăn</a></li>
                                    </ul>
                                </div>
                                <div>
                                    <h4 class="font-bold text-gray-900 mb-3 border-b pb-2">Phòng Ngủ</h4>
                                    <ul class="space-y-2 text-sm text-gray-600">
                                        <li><a href="${pageContext.request.contextPath}/products?categoryId=4" class="hover:text-yellow-600">Giường Ngủ</a></li>
                                        <li><a href="${pageContext.request.contextPath}/products?categoryId=2" class="hover:text-yellow-600">Bàn Trang Điểm</a></li>
                                    </ul>
                                </div>
                            </div>
                            <div class="w-1/3">
                                <img src="https://images.unsplash.com/photo-1555041469-a586c61ea9bc?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80" alt="Menu Image" class="w-full h-48 object-cover rounded">
                            </div>
                        </div>
                    </div>
                    
                    <a href="${pageContext.request.contextPath}/collections" class="text-gray-600 hover:text-yellow-600 font-medium transition">BỘ SƯU TẬP</a>
                    <a href="${pageContext.request.contextPath}/consultation" class="text-gray-600 hover:text-yellow-600 font-medium transition">TƯ VẤN THIẾT KẾ</a>
                    <a href="${pageContext.request.contextPath}/about" class="text-gray-600 hover:text-yellow-600 font-medium transition">GIỚI THIỆU</a>
                </nav>
                
                <div class="flex items-center space-x-5">
     
                    <c:choose>
					    <c:when test="${not empty user}">
					        <div class="relative group h-full flex items-center">
					            <a href="#" class="text-gray-600 hover:text-yellow-600 font-medium flex items-center h-full">
					                <i class="far fa-user mr-1"></i> ${user.fullName}
					            </a>
					            <div class="absolute right-0 top-full w-52 bg-white rounded-md shadow-lg py-1 hidden group-hover:block z-50 border border-gray-100">
					                <a href="${pageContext.request.contextPath}/profile" class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-100">Tài khoản của tôi</a>
					                
					                <a href="${pageContext.request.contextPath}/my-orders" class="block px-4 py-2 text-sm font-medium text-amber-600 hover:bg-amber-50">
					                    <i class="fas fa-truck-moving mr-2"></i>Theo dõi đơn hàng
					                </a>
					                                                    
					                <a href="${pageContext.request.contextPath}/purchase-history" class="block px-4 py-2 text-sm text-gray-500 hover:bg-gray-100">
					                    <i class="fas fa-history mr-2"></i>Lịch sử đơn mua
					                </a>
					                
					                <div class="border-t my-1 border-gray-100"></div>
					                <a href="${pageContext.request.contextPath}/logout" class="block px-4 py-2 text-sm text-red-600 hover:bg-gray-100">Đăng xuất</a>
					            </div>
					        </div>
					    </c:when>
					    <c:otherwise>
					        <a href="${pageContext.request.contextPath}/login" class="text-gray-600 hover:text-yellow-600"><i class="far fa-user"></i></a>
					    </c:otherwise>
					</c:choose>

                    <a href="${pageContext.request.contextPath}/wishlist" class="text-gray-600 hover:text-red-500 relative transition-colors">
                        <i class="far fa-heart text-lg"></i>
                        <span class="wishlist-count absolute -top-2 -right-2 bg-red-500 text-white text-[10px] rounded-full h-4 w-4 flex items-center justify-center font-bold">
                            ${sessionScope.wishlistCount != null ? sessionScope.wishlistCount : 0}
                        </span>
                    </a>

                    <a href="${pageContext.request.contextPath}/cart" class="text-gray-600 hover:text-yellow-600 relative">
                        <i class="fas fa-shopping-bag"></i>
                        <span class="absolute -top-2 -right-2 bg-yellow-500 text-white text-xs rounded-full h-4 w-4 flex items-center justify-center">
                            ${sessionScope.cart != null ? sessionScope.cart.size() : 0}
                        </span>
                    </a>
                </div>
                
            </div>
        </div>
    </header>