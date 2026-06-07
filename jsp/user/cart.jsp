<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<jsp:include page="../layout/header.jsp" />

<section class="bg-gray-50 py-12 min-h-screen">
    <div class="container mx-auto px-4">

        <h1 class="text-3xl font-bold mb-8 text-gray-800">
            🛒 Giỏ Hàng Của Bạn
        </h1>

        <c:choose>
            <c:when test="${empty cart}">
                <div class="bg-white rounded-xl shadow-md p-12 text-center">
                    <i class="fas fa-shopping-cart text-6xl text-gray-300 mb-6"></i>
                    
                    <p class="text-xl text-gray-500 mb-6">
                        Giỏ hàng đang trống
                    </p>
                    
                    <a href="/products" class="bg-yellow-500 hover:bg-yellow-600 text-white px-8 py-3 rounded-lg font-semibold transition">
                        Tiếp tục mua sắm
                    </a>
                </div>
            </c:when>

            <c:otherwise>
                <div class="grid lg:grid-cols-3 gap-8">

                    <div class="lg:col-span-2">
                        <div class="bg-white rounded-xl shadow overflow-hidden">
                            <c:forEach var="item" items="${cart}">
                                <div class="flex flex-col md:flex-row items-center justify-between p-6 border-b hover:bg-gray-50 transition">
                                    
                                    <div class="flex items-center gap-5 w-full md:w-2/5">
                                        <img src="${item.product.image}" class="w-24 h-24 object-cover rounded-lg shadow">
                                        
                                        <div>
                                            <h3 class="font-semibold text-gray-800">
                                                ${item.product.name}
                                            </h3>
                                            <c:choose>
                                                <c:when test="${item.product.isOnSale()}">
                                                    <p class="text-gray-400 text-sm line-through mt-2">
                                                        <fmt:formatNumber value="${item.product.beforeSalePrice}" pattern="###,###"/> đ
                                                    </p>
                                                    <p class="text-red-600 font-bold mt-1">
                                                        <fmt:formatNumber value="${item.product.price}" pattern="###,###"/> đ
                                                        <span class="inline-block ml-1 text-red-600 bg-red-50 px-1.5 py-0.5 rounded text-xs font-bold">-${item.product.getDiscountPercent()}%</span>
                                                    </p>
                                                </c:when>
                                                <c:otherwise>
                                                    <p class="text-yellow-600 font-bold mt-2">
                                                        <fmt:formatNumber value="${item.product.price}" pattern="###,###"/> đ
                                                    </p>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>

                                    <div class="flex items-center gap-2 mt-4 md:mt-0">
                                        <form action="/cart/update" method="post" class="flex items-center border rounded-lg overflow-hidden">
                                            <input type="hidden" name="productId" value="${item.product.id}">

                                            <button type="button" onclick="this.nextElementSibling.stepDown();" class="px-3 py-2 bg-gray-100 hover:bg-gray-200">
                                                -
                                            </button>
                                            
                                            <input type="number" name="quantity" value="${item.quantity}" min="1" class="w-14 text-center outline-none">
                                            
                                            <button type="button" onclick="this.previousElementSibling.stepUp();" class="px-3 py-2 bg-gray-100 hover:bg-gray-200">
                                                +
                                            </button>
                                            
                                            <button type="submit" class="bg-gray-900 text-white px-3 py-2 hover:bg-black">
                                                ✓
                                            </button>
                                        </form>
                                    </div>

                                    <div class="font-bold text-yellow-600 text-lg mt-4 md:mt-0">
                                        <fmt:formatNumber value="${item.subTotal}" pattern="###,###"/> đ
                                    </div>

                                    <div>
                                        <a href="/cart/remove/${item.product.id}" class="text-red-500 hover:text-red-700 text-xl">
                                            <i class="fas fa-trash"></i>
                                        </a>
                                    </div>

                                </div>
                            </c:forEach>
                        </div>
                    </div>

                    <div>
                        <div class="bg-white rounded-xl shadow p-6 mb-6">
                            <h3 class="font-bold text-lg mb-4">
                                🎁 Mã Giảm Giá
                            </h3>

                            <c:if test="${not empty couponMessage}">
                                <c:choose>
                                    <c:when test="${couponSuccess}">
                                        <div class="mb-4 rounded-lg px-4 py-3 text-sm shadow-sm bg-green-50 text-green-800 border border-green-200">
                                            ${couponMessage}
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="mb-4 rounded-lg px-4 py-3 text-sm shadow-sm bg-red-50 text-red-800 border border-red-200">
                                            ${couponMessage}
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </c:if>
                            
                            <form action="/cart/apply-coupon" method="post" class="flex gap-2">
                                <input type="text" name="couponCode" placeholder="Nhập mã..." class="flex-1 border rounded-lg px-3 py-2 focus:ring-2 focus:ring-yellow-400">
                                
                                <button class="bg-gray-900 text-white px-4 rounded-lg hover:bg-black">
                                    Áp dụng
                                </button>
                            </form>
                        </div>

                        <div class="bg-white rounded-xl shadow p-6 sticky top-24">
                            <h3 class="text-xl font-bold border-b pb-4 mb-4">
                                Tổng Thanh Toán
                            </h3>

                            <div class="flex justify-between mb-3 text-gray-600">
                                <span>Tạm tính</span>
                                <span>
                                    <fmt:formatNumber value="${total}" pattern="###,###"/> đ
                                </span>
                            </div>

                            <c:if test="${not empty sessionScope.discount}">
                                <div class="flex justify-between mb-3 text-green-600">
                                    <span>Giảm giá</span>
                                    <span>
                                        -<fmt:formatNumber value="${sessionScope.discount}" pattern="###,###"/> đ
                                    </span>
                                </div>
                            </c:if>

                            <div class="flex justify-between text-2xl font-bold border-t pt-4">
                                <span>Tổng cộng</span>
                                <span class="text-yellow-600">
                                    <fmt:formatNumber value="${not empty sessionScope.discount ? total - sessionScope.discount : total}" pattern="###,###"/> đ
                                </span>
                            </div>

                            <a href="/checkout" class="block mt-6 text-center bg-yellow-500 hover:bg-yellow-600 text-white py-4 rounded-lg font-bold text-lg transition">
                                Thanh Toán Ngay
                            </a>
                        </div>
                    </div>

                </div>
            </c:otherwise>
        </c:choose>

    </div>
</section>

<jsp:include page="../layout/footer.jsp" />