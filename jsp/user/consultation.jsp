<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="../layout/header.jsp" />

<section class="py-16 bg-gray-50/50">
    <div class="container mx-auto px-6">
        <div class="text-center max-w-3xl mx-auto mb-16">
            <span class="text-yellow-600 uppercase font-extrabold tracking-widest text-xs bg-yellow-50 px-3 py-1 rounded-full border border-yellow-100">Dịch vụ đẳng cấp</span>
            <h1 class="text-4xl font-extrabold text-gray-900 mt-3 mb-4 tracking-tight">Tư Vấn Thiết Kế Nội Thất</h1>
            <p class="text-base text-gray-600 leading-relaxed">Biến ý tưởng của bạn thành không gian sống hoàn hảo với đội ngũ kiến trúc sư chuyên nghiệp từ Nhà Xinh.</p>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-12 gap-12 items-center mb-20">
            <div class="lg:col-span-6">
                <div class="relative p-2 bg-white rounded-2xl shadow-xl border border-gray-100 overflow-hidden group">
                    <img src="https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80" alt="Tư vấn thiết kế" class="rounded-xl w-full h-[420px] object-cover group-hover:scale-102 transition duration-500">
                    <div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent rounded-xl"></div>
                </div>
            </div>
            
            <div class="lg:col-span-6 space-y-6">
                <h2 class="text-2xl font-extrabold text-gray-900 flex items-center gap-2">
                    <span>📋</span> Quy trình kiến tạo không gian
                </h2>
                <div class="space-y-6">
                    <div class="flex items-start bg-white p-4 rounded-xl border border-gray-100 shadow-sm transition hover:shadow-md">
                        <div class="flex-shrink-0 mr-4">
                            <div class="w-10 h-10 rounded-xl bg-yellow-500 text-white flex items-center justify-center font-bold text-base shadow-sm">1</div>
                        </div>
                        <div>
                            <h3 class="text-base font-bold text-gray-900 mb-1">Tiếp nhận yêu cầu</h3>
                            <p class="text-gray-500 text-sm leading-relaxed">Lắng nghe mong muốn, phong cách yêu thích và ngân sách dự kiến của bạn để định hình giải pháp tối ưu nhất.</p>
                        </div>
                    </div>
                    
                    <div class="flex items-start bg-white p-4 rounded-xl border border-gray-100 shadow-sm transition hover:shadow-md">
                        <div class="flex-shrink-0 mr-4">
                            <div class="w-10 h-10 rounded-xl bg-yellow-500 text-white flex items-center justify-center font-bold text-base shadow-sm">2</div>
                        </div>
                        <div>
                            <h3 class="text-base font-bold text-gray-900 mb-1">Khảo sát & Thiết kế 3D</h3>
                            <p class="text-gray-500 text-sm leading-relaxed">Kiến trúc sư tiến hành đo đạc mặt bằng thực tế và lên bản vẽ phối cảnh 3D chi tiết giúp bạn dễ dàng trực quan hình dung không gian.</p>
                        </div>
                    </div>
                    
                    <div class="flex items-start bg-white p-4 rounded-xl border border-gray-100 shadow-sm transition hover:shadow-md">
                        <div class="flex-shrink-0 mr-4">
                            <div class="w-10 h-10 rounded-xl bg-yellow-500 text-white flex items-center justify-center font-bold text-base shadow-sm">3</div>
                        </div>
                        <div>
                            <h3 class="text-base font-bold text-gray-900 mb-1">Thi công & Bàn giao</h3>
                            <p class="text-gray-500 text-sm leading-relaxed">Sản xuất nội thất trực tiếp tại xưởng, lắp đặt tỉ mỉ tại công trình và bàn giao không gian hoàn thiện chuẩn tiến độ.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="bg-white rounded-3xl p-8 md:p-12 max-w-3xl mx-auto shadow-lg border border-gray-100 relative overflow-hidden">
            <div class="absolute top-0 inset-x-0 h-2 bg-gradient-to-r from-yellow-400 via-amber-500 to-yellow-600"></div>
            
            <div class="text-center mb-8">
                <h2 class="text-2xl font-extrabold text-gray-900 mb-2">Đăng ký tư vấn miễn phí</h2>
                <p class="text-gray-500 text-sm">Để lại thông tin dưới đây, chuyên viên thiết kế của chúng tôi sẽ liên hệ hỗ trợ bạn sớm nhất.</p>
            </div>
            
            <c:if test="${not empty submitSuccess}">
                <div class="bg-emerald-50 border border-emerald-200 text-emerald-800 p-4 rounded-2xl mb-8 flex items-start gap-3 shadow-sm">
                    <svg class="w-5 h-5 text-emerald-600 mt-0.5 flex-shrink-0" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"/>
                    </svg>
                    <div class="text-sm font-semibold leading-relaxed">
                        Bạn đã gửi được thông tin cho nhà thiết kế! Vui lòng đợi tôi gọi qua sđt cho bạn để tư vấn thêm.
                    </div>
                </div>
            </c:if>
            
            <form action="/consultation" method="post" class="space-y-5">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                    <div>
                        <label class="block text-xs font-bold text-gray-700 mb-1.5">Họ và tên *</label>
                        <input type="text" name="name" required placeholder="Nguyễn Văn A" 
                               class="w-full border border-gray-200 text-sm rounded-xl px-4 py-3 focus:outline-none focus:border-yellow-500 focus:ring-1 focus:ring-yellow-500 transition">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-gray-700 mb-1.5">Số điện thoại *</label>
                        <input type="tel" name="phone" required placeholder="0905xxxxxx" 
                               class="w-full border border-gray-200 text-sm rounded-xl px-4 py-3 focus:outline-none focus:border-yellow-500 focus:ring-1 focus:ring-yellow-500 transition">
                    </div>
                </div>
                
                <div>
                    <label class="block text-xs font-bold text-gray-700 mb-1.5">Email (nếu muốn nhận xác nhận)</label>
                    <input type="email" name="email" value="${userEmail}" placeholder="you@example.com"
                           class="w-full border border-gray-200 text-sm rounded-xl px-4 py-3 focus:outline-none focus:border-yellow-500 focus:ring-1 focus:ring-yellow-500 transition">
                </div>
                
                <div>
                    <label class="block text-xs font-bold text-gray-700 mb-1.5">Loại hình không gian không gian</label>
                    <div class="relative">
                        <select name="type" class="w-full border border-gray-200 text-sm rounded-xl px-4 py-3 bg-white appearance-none focus:outline-none focus:border-yellow-500 transition cursor-pointer">
                            <option value="Căn hộ chung cư">🏢 Căn hộ chung cư</option>
                            <option value="Nhà phố / Biệt thự">🏡 Nhà phố / Biệt thự</option>
                            <option value="Văn phòng">💼 Văn phòng làm việc</option>
                            <option value="Khác">✨ Không gian khác</option>
                        </select>
                        <div class="absolute inset-y-0 right-4 flex items-center pointer-events-none text-gray-400">
                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path></svg>
                        </div>
                    </div>
                </div>
                
                <div>
                    <label class="block text-xs font-bold text-gray-700 mb-1.5">Nội dung yêu cầu (Ý tưởng của bạn)</label>
                    <textarea name="message" rows="4" placeholder="Mô tả ngắn gọn về nhu cầu của bạn (ví dụ: diện tích căn hộ, phong cách cổ điển/hiện đại...)" 
                              class="w-full border border-gray-200 text-sm rounded-xl px-4 py-3 focus:outline-none focus:border-yellow-500 focus:ring-1 focus:ring-yellow-500 transition resize-none"></textarea>
                </div>
                
                <div class="text-center pt-2">
                    <button type="submit" class="w-full md:w-auto bg-yellow-500 hover:bg-yellow-600 text-white font-bold py-3.5 px-12 rounded-xl text-sm transition duration-300 shadow-md hover:shadow-lg transform active:scale-98">
                        🚀 Gửi Yêu Cầu Đăng Ký
                    </button>
                </div>
            </form>
        </div>
    </div>
</section>

<jsp:include page="../layout/footer.jsp" />