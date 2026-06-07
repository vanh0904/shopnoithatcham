<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="../layout/header.jsp" />

<section class="relative h-[80vh] bg-gray-900 flex items-center">
    <img src="https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80" alt="Hero" class="absolute inset-0 w-full h-full object-cover opacity-60">
    
    <div class="container mx-auto px-4 relative z-10 text-center">
        <span class="text-yellow-500 font-bold uppercase tracking-widest text-sm mb-3 block">Chào mừng bạn đến với</span>
        
        <h1 class="text-5xl md:text-7xl font-bold text-white mb-6 tracking-tight">Nội Thất CHẠM</h1>
        
        <p class="text-xl text-gray-200 mb-8 max-w-2xl mx-auto">Chạm vào không gian mơ ước. Khám phá bộ sưu tập nội thất đẳng cấp, mang đến sự sang trọng và tinh tế cho tổ ấm hoàn hảo của bạn.</p>
        
        <div class="mb-10 text-gray-300 text-sm md:text-base flex flex-col md:flex-row justify-center items-center gap-4 md:gap-8 bg-black/30 backdrop-blur-sm py-3 px-6 rounded-full inline-flex max-w-full overflow-hidden">
            <a href="tel:0899241225" class="flex items-center gap-2 hover:text-yellow-500 transition duration-300">
                <svg class="w-5 h-5 text-yellow-500 shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.94.725l.548 2.2a1 1 0 01-.321.988l-1.305.98a10.582 10.582 0 004.872 4.872l.98-1.305a10.543 10.543 0 01.988-.321l2.2.548a1 1 0 01.725.94V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z"></path>
                </svg>
                <span class="font-semibold">0899.241.225</span>
            </a>
            <span class="hidden md:inline text-gray-500">|</span>
            <div class="flex items-center gap-2">
                <svg class="w-5 h-5 text-yellow-500 shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path>
                </svg>
                <span>A, Phố Văn Cao, P. Phú Đông, Quận 9, TP.HCM</span>
            </div>
        </div>
        
        <div>
            <a href="/products" class="inline-block bg-yellow-500 text-white px-8 py-4 font-bold uppercase tracking-wider hover:bg-yellow-600 shadow-lg hover:shadow-yellow-500/20 transition duration-300 transform hover:-translate-y-0.5">Khám Phá Ngay</a>
        </div>
    </div>
</section>

<section class="py-20 bg-white">
    <div class="container mx-auto px-4">
        <div class="text-center mb-12">
            <h2 class="text-3xl font-bold text-gray-900 mb-4">Danh Mục Sản Phẩm</h2>
            <div class="w-24 h-1 bg-yellow-500 mx-auto"></div>
        </div>
        <div class="grid grid-cols-2 md:grid-cols-5 gap-6">
            <c:forEach var="cat" items="${categories}">
                <a href="/products?categoryId=${cat.id}" class="group text-center block">
                    <div class="w-32 h-32 mx-auto bg-gray-100 rounded-full flex items-center justify-center mb-4 group-hover:bg-yellow-50 transition duration-300">
                        <i class="fas fa-couch text-4xl text-gray-400 group-hover:text-yellow-500 transition"></i>
                    </div>
                    <h3 class="font-medium text-gray-800 group-hover:text-yellow-600">${cat.name}</h3>
                </a>
            </c:forEach>
        </div>
    </div>
</section>

<section class="py-20 bg-gray-50">
    <div class="container mx-auto px-4">
        <div class="flex flex-col md:flex-row justify-between items-end gap-4 mb-12">
            <div>
                <h2 class="text-3xl font-bold text-gray-900 mb-4">Sản Phẩm Bán Chạy</h2>
                <div class="w-24 h-1 bg-yellow-500"></div>
                <p class="text-gray-600 mt-2">Những sản phẩm được mua nhiều nhất trong cửa hàng.</p>
            </div>
            <div class="flex gap-3">
                <a href="#bestSelling" class="inline-flex items-center justify-center rounded-full border border-yellow-500 bg-yellow-500 text-white px-5 py-3 font-semibold hover:bg-yellow-600 transition">Xem bán chạy</a>
                <a href="/products" class="inline-flex items-center justify-center rounded-full border border-gray-300 bg-white text-gray-700 px-5 py-3 font-semibold hover:bg-gray-100 transition">Xem tất cả</a>
            </div>
        </div>
        
        <div id="bestSelling" class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8">
            <c:forEach var="p" items="${featuredProducts}">
                <div class="bg-white rounded-lg overflow-hidden shadow-sm hover:shadow-xl transition duration-300 product-card">
                    <a href="/product/${p.id}" class="block relative h-64 overflow-hidden">
                        <img src="${p.image}" alt="${p.name}" class="w-full h-full object-cover">
                        <div class="absolute inset-0 bg-black bg-opacity-10 hover:bg-opacity-0 transition"></div>
                    </a>
                    <div class="p-6">
                        <p class="text-sm text-gray-500 mb-1">${p.category.name}</p>
                        <h3 class="text-lg font-bold text-gray-900 mb-2 truncate"><a href="/product/${p.id}" class="hover:text-yellow-600">${p.name}</a></h3>
                        <div class="flex justify-between items-center mt-4">
                            <div>
                                <c:choose>
                                    <c:when test="${p.isOnSale()}">
                                        <span class="text-xs text-gray-400 line-through"><fmt:formatNumber value="${p.beforeSalePrice}" type="number" pattern="###,###"/> đ</span><br>
                                        <span class="text-xl font-bold text-red-600"><fmt:formatNumber value="${p.price}" type="number" pattern="###,###"/> đ</span>
                                        <span class="inline-block ml-1 text-red-600 bg-red-50 px-1.5 py-0.5 rounded text-xs font-bold">-${p.getDiscountPercent()}%</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-xl font-bold text-yellow-600"><fmt:formatNumber value="${p.price}" type="number" pattern="###,###"/> đ</span>
                                    </c:otherwise>
                                </c:choose>
                                <p class="text-sm text-gray-500 mt-1">Đã bán: <strong>${p.totalQuantity}</strong></p>
                            </div>
                            <form action="/cart/add" method="post" class="m-0">
                                <input type="hidden" name="productId" value="${p.id}">
                                <input type="hidden" name="quantity" value="1">
                                <button type="submit" class="w-10 h-10 rounded-full bg-gray-100 text-gray-600 hover:bg-yellow-500 hover:text-white transition flex items-center justify-center">
                                    <i class="fas fa-shopping-cart"></i>
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

<section class="py-20 bg-white">
    <div class="container mx-auto px-4">
        <div class="flex flex-col md:flex-row items-center bg-gray-900 rounded-2xl overflow-hidden">
            <div class="w-full md:w-1/2 p-12 md:p-20 text-white">
                <h2 class="text-4xl font-bold mb-6">Bộ Sưu Tập Mùa Thu</h2>
                <p class="text-gray-400 mb-8 text-lg">Mang hơi ấm và sự bình yên vào ngôi nhà của bạn với những thiết kế gỗ tự nhiên, tông màu ấm áp.</p>
                <a href="/products" class="inline-block border-2 border-white text-white px-8 py-3 font-bold uppercase hover:bg-white hover:text-gray-900 transition">Khám Phá</a>
            </div>
            <div class="w-full md:w-1/2 h-96 md:h-auto">
                <img src="https://images.unsplash.com/photo-1586023492125-27b2c045efd7?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80" alt="Collection" class="w-full h-full object-cover">
            </div>
        </div>
    </div>
</section>

<jsp:include page="../layout/footer.jsp" />
