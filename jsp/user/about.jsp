<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="../layout/header.jsp" />

<section class="relative h-[55vh] bg-gray-950 flex items-center justify-center overflow-hidden">
    <img src="https://images.unsplash.com/photo-1497366216548-37526070297c?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80" 
         alt="About Us" class="absolute inset-0 w-full h-full object-cover opacity-40 scale-105">
    <div class="absolute inset-0 bg-gradient-to-b from-transparent via-gray-950/40 to-gray-950"></div>
    
    <div class="container mx-auto px-6 relative z-10 text-center">
        <span class="text-xs font-bold uppercase tracking-[0.3em] text-yellow-500 bg-yellow-500/10 px-4 py-1.5 rounded-full border border-yellow-500/20 backdrop-blur-sm">
            Hành trình phát triển
        </span>
        <h1 class="text-4xl md:text-6xl font-extrabold text-white mt-4 mb-6 tracking-tight drop-shadow-sm">
            Về Chúng Tôi
        </h1>
        <div class="w-16 h-0.5 bg-yellow-500 mx-auto mb-6"></div>
        <p class="text-base md:text-lg text-gray-300 max-w-2xl mx-auto font-light leading-relaxed">
            Hành trình kiến tạo không gian sống hoàn hảo và nâng tầm giá trị thẩm mỹ đích thực cho mọi gia đình Việt.
        </p>
    </div>
</section>

<section class="py-24 bg-white overflow-hidden">
    <div class="container mx-auto px-6 max-w-7xl">
        <div class="flex flex-col lg:flex-row items-center gap-16">
            
            <div class="w-full lg:w-1/2 relative group">
                <div class="absolute -inset-4 bg-gray-100 rounded-2xl transform -rotate-2 group-hover:rotate-0 transition duration-500"></div>
                <div class="relative overflow-hidden rounded-2xl shadow-2xl h-[450px]">
                    <img src="https://images.unsplash.com/photo-1524758631624-e2822e304c36?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80" 
                         alt="Our Story" class="w-full h-full object-cover transform group-hover:scale-105 transition duration-700">
                </div>
            </div>
            
            <div class="w-full lg:w-1/2">
                <span class="text-xs font-bold uppercase tracking-widest text-yellow-600 block mb-2">Since 2016</span>
                <h2 class="text-3xl md:text-4xl font-extrabold text-gray-900 mb-6 leading-tight">
                    Câu Chuyện Của CHẠM
                </h2>
                <div class="w-16 h-1 bg-yellow-500 mb-8 rounded-full"></div>
                
                <p class="text-gray-600 mb-6 leading-relaxed font-light text-base">
                    Ra đời từ niềm đam mê cháy bỏng với cái đẹp và khát khao mang đến những không gian sống tiện nghi, nghệ thuật, <strong class="font-medium text-gray-900">CHẠM</strong> đã không ngừng nỗ lực để trở thành thương hiệu thiết kế và sản xuất nội thất cao cấp hàng đầu. Chúng tôi tin rằng, mỗi ngôi nhà không chỉ đơn thuần là nơi che mưa che nắng, mà là tổ ấm độc bản lưu giữ những khoảnh khắc vô giá của gia đình.
                </p>
                <p class="text-gray-600 mb-8 leading-relaxed font-light text-base">
                    Với đội ngũ kiến trúc sư tài năng cùng những nghệ nhân lành nghề, mỗi sản phẩm tại <strong class="font-medium text-gray-900">CHẠM</strong> đều là một tác phẩm chứa đựng tâm huyết, được chăm chút tỉ mỉ từ khâu tuyển chọn nguyên vật liệu tự nhiên cao cấp cho đến bước hoàn thiện cuối cùng.
                </p>
                
                <div class="grid grid-cols-2 gap-8 pt-6 border-t border-gray-100">
                    <div class="flex items-start gap-4">
                        <div class="text-4xl md:text-5xl font-black text-yellow-600 tracking-tight">10+</div>
                        <div>
                            <p class="text-gray-900 font-bold text-sm uppercase tracking-wider mt-1">Năm hành trình</p>
                            <p class="text-gray-400 text-xs">Kinh nghiệm thực chiến</p>
                        </div>
                    </div>
                    <div class="flex items-start gap-4">
                        <div class="text-4xl md:text-5xl font-black text-yellow-600 tracking-tight">50K+</div>
                        <div>
                            <p class="text-gray-900 font-bold text-sm uppercase tracking-wider mt-1">Khách hàng</p>
                            <p class="text-gray-400 text-xs">Tin tưởng và hài lòng</p>
                        </div>
                    </div>
                </div>
            </div>
            
        </div>
    </div>
</section>

<section class="py-24 bg-gray-50/60 border-t border-b border-gray-100">
    <div class="container mx-auto px-6 max-w-7xl text-center">
        <span class="text-xs font-bold uppercase tracking-widest text-yellow-600 block mb-2">Định hướng cốt lõi</span>
        <h2 class="text-3xl md:text-4xl font-extrabold text-gray-900 mb-4 tracking-tight">
            Tầm Nhìn & Sứ Mệnh
        </h2>
        <div class="w-16 h-1 bg-yellow-500 mx-auto mb-16 rounded-full"></div>
        
        <div class="grid grid-cols-1 md:grid-cols-3 gap-8 lg:gap-10">
            
            <div class="group bg-white p-10 rounded-2xl shadow-sm hover:shadow-xl transition-all duration-300 border border-gray-100 text-left relative overflow-hidden">
                <div class="absolute top-0 left-0 w-full h-1 bg-yellow-500 transform scale-x-0 group-hover:scale-x-100 transition-transform duration-300 origin-left"></div>
                <div class="w-14 h-14 bg-yellow-50 text-yellow-600 rounded-xl flex items-center justify-center mb-8 text-xl group-hover:bg-yellow-600 group-hover:text-white transition-all duration-300 shadow-inner">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                        <path stroke-linecap="round" stroke-linejoin="round" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
                    </svg>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-4">Tầm Nhìn</h3>
                <p class="text-gray-500 text-sm leading-relaxed font-light">
                    Trở thành biểu tượng niềm tin hàng đầu về các giải pháp kiến trúc nội thất cao cấp tại Việt Nam, đồng thời nâng tầm vị thế sản phẩm mộc tinh hoa vươn ra thị trường quốc tế.
                </p>
            </div>
            
            <div class="group bg-white p-10 rounded-2xl shadow-sm hover:shadow-xl transition-all duration-300 border border-gray-100 text-left relative overflow-hidden">
                <div class="absolute top-0 left-0 w-full h-1 bg-yellow-500 transform scale-x-0 group-hover:scale-x-100 transition-transform duration-300 origin-left"></div>
                <div class="w-14 h-14 bg-yellow-50 text-yellow-600 rounded-xl flex items-center justify-center mb-8 text-xl group-hover:bg-yellow-600 group-hover:text-white transition-all duration-300 shadow-inner">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M13 10V3L4 14h7v7l9-11h-7z"></path>
                    </svg>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-4">Sứ Mệnh</h3>
                <p class="text-gray-500 text-sm leading-relaxed font-light">
                    Kiến tạo không gian sống hoàn hảo, tối ưu hóa công năng và thẩm mỹ nghệ thuật, nhằm đem lại những giá trị hạnh phúc đích thực và nâng cấp chất lượng sống cho mọi tổ ấm.
                </p>
            </div>
            
            <div class="group bg-white p-10 rounded-2xl shadow-sm hover:shadow-xl transition-all duration-300 border border-gray-100 text-left relative overflow-hidden">
                <div class="absolute top-0 left-0 w-full h-1 bg-yellow-500 transform scale-x-0 group-hover:scale-x-100 transition-transform duration-300 origin-left"></div>
                <div class="w-14 h-14 bg-yellow-50 text-yellow-600 rounded-xl flex items-center justify-center mb-8 text-xl group-hover:bg-yellow-600 group-hover:text-white transition-all duration-300 shadow-inner">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"></path>
                    </svg>
                </div>
                <h3 class="text-xl font-bold text-gray-900 mb-4">Giá Trị Cốt Lõi</h3>
                <ul class="text-gray-500 text-sm space-y-2.5 font-light">
                    <li class="flex items-center gap-2">
                        <span class="w-1.5 h-1.5 bg-yellow-500 rounded-full"></span> Chất lượng hàng đầu chuẩn quốc tế
                    </li>
                    <li class="flex items-center gap-2">
                        <span class="w-1.5 h-1.5 bg-yellow-500 rounded-full"></span> Thiết kế sáng tạo mang dấu ấn độc bản
                    </li>
                    <li class="flex items-center gap-2">
                        <span class="w-1.5 h-1.5 bg-yellow-500 rounded-full"></span> Dịch vụ tận tâm, đồng hành trọn đời
                    </li>
                    <li class="flex items-center gap-2">
                        <span class="w-1.5 h-1.5 bg-yellow-500 rounded-full"></span> Trách nhiệm tối đa với cộng đồng
                    </li>
                </ul>
            </div>
            
        </div>
    </div>
</section>

<jsp:include page="../layout/footer.jsp" />