<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="../layout/header.jsp" />

<section class="relative h-[60vh] bg-gray-950 flex items-center justify-center overflow-hidden">
    <img src="https://images.unsplash.com/photo-1586023492125-27b2c045efd7?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80" 
         alt="Collections" class="absolute inset-0 w-full h-full object-cover opacity-40 scale-105 animate-fade-in duration-1000">
    <div class="absolute inset-0 bg-gradient-to-b from-transparent via-gray-950/50 to-gray-950"></div>
    
    <div class="container mx-auto px-6 relative z-10 text-center">
        <span class="text-xs font-bold uppercase tracking-[0.3em] text-yellow-500 bg-yellow-500/10 px-4 py-1.5 rounded-full border border-yellow-500/20 backdrop-blur-sm">
            Lookbook 2026
        </span>
        <h1 class="text-4xl md:text-6xl font-extrabold text-white mt-4 mb-6 tracking-tight drop-shadow-sm">
            Bộ Sưu Tập Độc Quyền
        </h1>
        <div class="w-16 h-0.5 bg-yellow-500 mx-auto mb-6"></div>
        <p class="text-base md:text-lg text-gray-300 max-w-2xl mx-auto font-light leading-relaxed">
            Khám phá những tuyệt tác nội thất nguyên bản, kiến tạo sự hài hòa, tôn vinh gu thẩm mỹ và định hình phong cách sống thượng lưu cho từng không gian.
        </p>
    </div>
</section>

<section class="py-24 bg-gray-50/50">
    <div class="container mx-auto px-6 max-w-7xl">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-12 lg:gap-16">
            
            <div class="group relative bg-white rounded-2xl overflow-hidden shadow-sm hover:shadow-xl transition-all duration-500 border border-gray-100">
                <div class="overflow-hidden relative h-[450px]">
                    <img src="https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80" 
                         alt="Mùa Thu" class="w-full h-full object-cover transform group-hover:scale-105 transition-transform duration-700 ease-out">
                    <div class="absolute inset-0 bg-gradient-to-t from-gray-950 via-gray-950/20 to-transparent opacity-60 group-hover:opacity-70 transition-opacity duration-500"></div>
                    
                    <span class="absolute top-4 left-4 bg-amber-600 text-white font-semibold text-xs tracking-wider uppercase px-3 py-1 rounded shadow-md">
                        Xu hướng
                    </span>
                </div>
                
                <div class="p-8">
                    <h3 class="text-2xl font-extrabold text-gray-900 mb-3 group-hover:text-yellow-600 transition-colors duration-300">
                        Bộ Sưu Tập Mùa Thu
                    </h3>
                    <p class="text-gray-500 text-sm leading-relaxed mb-6 font-light">
                        Mang hơi ấm, sự mộc mạc và bình yên nguyên bản vào ngôi nhà của bạn với những kiệt tác chế tác từ gỗ tự nhiên thượng hạng kết hợp tông màu trầm ấm áp.
                    </p>
                    <a href="/products" class="inline-flex items-center text-xs font-bold uppercase tracking-widest text-yellow-600 hover:text-yellow-700 transition-colors">
                        Khám phá ngay 
                        <svg class="w-4 h-4 ml-2 transform group-hover:translate-x-1.5 transition-transform duration-300" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M14 5l7 7m0 0l-7 7m7-7H3"></path>
                        </svg>
                    </a>
                </div>
            </div>
            
            <div class="group relative bg-white rounded-2xl overflow-hidden shadow-sm hover:shadow-xl transition-all duration-500 border border-gray-100">
                <div class="overflow-hidden relative h-[450px]">
                    <img src="https://images.unsplash.com/photo-1555041469-a586c61ea9bc?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80" 
                         alt="Hiện Đại" class="w-full h-full object-cover transform group-hover:scale-105 transition-transform duration-700 ease-out">
                    <div class="absolute inset-0 bg-gradient-to-t from-gray-950 via-gray-950/20 to-transparent opacity-60 group-hover:opacity-70 transition-opacity duration-500"></div>
                    
                    <span class="absolute top-4 left-4 bg-gray-900 text-white font-semibold text-xs tracking-wider uppercase px-3 py-1 rounded shadow-md border border-gray-700">
                        Minimalism
                    </span>
                </div>
                
                <div class="p-8">
                    <h3 class="text-2xl font-extrabold text-gray-900 mb-3 group-hover:text-yellow-600 transition-colors duration-300">
                        Phong Cách Hiện Đại
                    </h3>
                    <p class="text-gray-500 text-sm leading-relaxed mb-6 font-light">
                        Tối giản trong đường nét nhưng đỉnh cao trong công năng và sự sang trọng. Giải pháp thiết kế hoàn mỹ phù hợp hoàn toàn với nhịp sống năng động của đô thị.
                    </p>
                    <a href="/products" class="inline-flex items-center text-xs font-bold uppercase tracking-widest text-yellow-600 hover:text-yellow-700 transition-colors">
                        Khám phá ngay 
                        <svg class="w-4 h-4 ml-2 transform group-hover:translate-x-1.5 transition-transform duration-300" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M14 5l7 7m0 0l-7 7m7-7H3"></path>
                        </svg>
                    </a>
                </div>
            </div>
            
            <div class="group relative bg-white rounded-2xl overflow-hidden shadow-sm hover:shadow-xl transition-all duration-500 border border-gray-100">
                <div class="overflow-hidden relative h-[450px]">
                    <img src="https://images.unsplash.com/photo-1540518614846-7eded433c457?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80" 
                         alt="Cổ Điển" class="w-full h-full object-cover transform group-hover:scale-105 transition-transform duration-700 ease-out">
                    <div class="absolute inset-0 bg-gradient-to-t from-gray-950 via-gray-950/20 to-transparent opacity-60 group-hover:opacity-70 transition-opacity duration-500"></div>
                    
                    <span class="absolute top-4 left-4 bg-yellow-600 text-white font-semibold text-xs tracking-wider uppercase px-3 py-1 rounded shadow-md">
                        Heritage
                    </span>
                </div>
                
                <div class="p-8">
                    <h3 class="text-2xl font-extrabold text-gray-900 mb-3 group-hover:text-yellow-600 transition-colors duration-300">
                        Nét Đẹp Cổ Điển
                    </h3>
                    <p class="text-gray-500 text-sm leading-relaxed mb-6 font-light">
                        Sự giao thoa diễm lệ giữa nét chạm khắc cổ kính tinh xảo của quá khứ với hơi thở tiện nghi đẳng cấp hàng đầu của kỷ nguyên hiện đại.
                    </p>
                    <a href="/products" class="inline-flex items-center text-xs font-bold uppercase tracking-widest text-yellow-600 hover:text-yellow-700 transition-colors">
                        Khám phá ngay 
                        <svg class="w-4 h-4 ml-2 transform group-hover:translate-x-1.5 transition-transform duration-300" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M14 5l7 7m0 0l-7 7m7-7H3"></path>
                        </svg>
                    </a>
                </div>
            </div>
            
            <div class="group relative bg-white rounded-2xl overflow-hidden shadow-sm hover:shadow-xl transition-all duration-500 border border-gray-100">
                <div class="overflow-hidden relative h-[450px]">
                    <img src="https://images.unsplash.com/photo-1513694203232-719a280e022f?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80" 
                         alt="Bắc Âu" class="w-full h-full object-cover transform group-hover:scale-105 transition-transform duration-700 ease-out">
                    <div class="absolute inset-0 bg-gradient-to-t from-gray-950 via-gray-950/20 to-transparent opacity-60 group-hover:opacity-70 transition-opacity duration-500"></div>
                    
                    <span class="absolute top-4 left-4 bg-teal-700 text-white font-semibold text-xs tracking-wider uppercase px-3 py-1 rounded shadow-md">
                        Scandinavian
                    </span>
                </div>
                
                <div class="p-8">
                    <h3 class="text-2xl font-extrabold text-gray-900 mb-3 group-hover:text-yellow-600 transition-colors duration-300">
                        Cảm Hứng Bắc Âu
                    </h3>
                    <p class="text-gray-500 text-sm leading-relaxed mb-6 font-light">
                        Mang nguồn ánh sáng ngập tràn, tinh thần tự do thanh lịch và sự cân bằng tuyệt đối của phong cách Scandinavian vào ngập tràn tổ ấm bạn.
                    </p>
                    <a href="/products" class="inline-flex items-center text-xs font-bold uppercase tracking-widest text-yellow-600 hover:text-yellow-700 transition-colors">
                        Khám phá ngay 
                        <svg class="w-4 h-4 ml-2 transform group-hover:translate-x-1.5 transition-transform duration-300" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M14 5l7 7m0 0l-7 7m7-7H3"></path>
                        </svg>
                    </a>
                </div>
            </div>
            
        </div>
    </div>
</section>

<jsp:include page="../layout/footer.jsp" />