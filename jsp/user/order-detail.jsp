<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<jsp:include page="../layout/header.jsp" />

<section class="py-16 bg-gray-50 min-h-[70vh]">
    <div class="container mx-auto px-4 max-w-4xl">
        
        <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4 mb-8">
            <div>
                <h2 class="text-3xl font-extrabold text-gray-900 mb-1">Chi Tiết Đơn Hàng</h2>
                <p class="text-gray-500">Mã đơn hàng: <span class="font-bold text-yellow-600">#${order.id}</span></p>
            </div>
            <a href="${pageContext.request.contextPath}/my-orders" class="inline-flex items-center text-sm font-medium text-gray-600 hover:text-gray-900 gap-1 bg-white border border-gray-200 px-4 py-2 rounded-xl shadow-sm transition">
                <i class="fas fa-arrow-left"></i> Quay lại danh sách
            </a>
        </div>

        <div class="bg-white rounded-2xl shadow-xl border border-gray-100 overflow-hidden">
            
            <div class="bg-gray-900 p-6 text-white grid grid-cols-1 sm:grid-cols-3 gap-4 text-center sm:text-left">
                <div>
                    <span class="text-xs text-gray-400 block uppercase tracking-wider mb-1">Ngày đặt hàng</span>
                    <span class="font-medium text-sm sm:text-base">
                        <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm:ss"/>
                    </span>
                </div>
                <div>
                    <span class="text-xs text-gray-400 block uppercase tracking-wider mb-1">Phương thức thanh toán</span>
                    <span class="font-medium text-sm sm:text-base capitalize">
                        <c:choose>
                            <c:when test="${order.paymentMethod eq 'vnpay'}">💳 Ví Điện Tử VNPay</c:when>
                            <c:when test="${order.paymentMethod eq 'cod'}">🚚 Nhận hàng thanh toán (COD)</c:when>
                            <c:otherwise>📦 Chuyển khoản ngân hàng</c:otherwise>
                        </c:choose>
                    </span>
                </div>
                <div class="sm:text-right flex flex-col justify-center items-center sm:items-end">
                    <span class="text-xs text-gray-400 block uppercase tracking-wider mb-1">Trạng thái đơn</span>
                    <span class="inline-flex items-center px-3 py-1 rounded-full text-xs font-bold bg-amber-500 text-white shadow-sm">
                        <i class="fas fa-circle text-[8px] mr-1.5 animate-pulse"></i> Đang xử lý
                    </span>
                </div>
            </div>

            <div class="p-8 border-b border-gray-100 bg-gray-50/50">
                <h3 class="text-lg font-bold text-gray-900 mb-4 flex items-center gap-2">
                    <i class="fas fa-map-marker-alt text-amber-500"></i> Thông Tin Giao Nhận
                </h3>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6 text-sm text-gray-600">
                    <div class="space-y-2 bg-white p-4 rounded-xl border border-gray-200/60 shadow-sm">
                        <div>Người nhận: <span class="font-semibold text-gray-900">${order.user.fullName}</span></div>
                        <div>Số điện thoại: <span class="font-semibold text-gray-900">${order.user.phone != null ? order.user.phone : 'Chưa cập nhật'}</span></div>
                        <div>Email: <span class="font-semibold text-gray-900">${order.user.email}</span></div>
                    </div>
                    <div class="space-y-2 bg-white p-4 rounded-xl border border-gray-200/60 shadow-sm">
                        <div>Địa chỉ giao: <span class="font-semibold text-gray-900">${order.shippingAddress != null ? order.shippingAddress : 'Chưa cập nhật'}</span></div>
                    </div>
                </div>
            </div>

            <div class="p-8">
                <h3 class="text-lg font-bold text-gray-900 mb-4 flex items-center gap-2">
                    <i class="fas fa-shopping-bag text-amber-500"></i> Danh Sách Sản Phẩm Đã Mua
                </h3>
                
                <div class="border border-gray-200 rounded-xl overflow-hidden shadow-sm">
                    <table class="w-full text-left border-collapse">
                        <thead>
                            <tr class="bg-gray-50 border-b border-gray-200 text-xs font-bold text-gray-700 uppercase tracking-wider">
                                <th class="py-4 px-6 text-center w-16">STT</th>
                                <th class="py-4 px-4">Tên Sản Phẩm</th>
                                <th class="py-4 px-4 text-center w-32">Đơn Giá</th>
                                <th class="py-4 px-4 text-center w-24">Số Lượng</th>
                                <th class="py-4 px-6 text-right w-40">Thành Tiền</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-100 text-sm text-gray-700">
                            <c:forEach items="${order.orderDetails}" var="detail" varStatus="status">
                                <tr class="hover:bg-gray-50/70 transition-colors">
                                    <td class="py-4 px-6 text-center font-medium text-gray-400">${status.index + 1}</td>
                                    <td class="py-4 px-4 font-semibold text-gray-900">
                                        <c:choose>
                                            <c:when test="${not empty detail.product}">
                                                ${detail.product.name}
                                            </c:when>
                                            <c:otherwise>
                                                Sản phẩm #${detail.productId}
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="py-4 px-4 text-center text-gray-600">
                                        <fmt:formatNumber value="${detail.price}" type="number" pattern="###,###"/> đ
                                    </td>
                                    <td class="py-4 px-4 text-center font-medium bg-gray-50/40">${detail.quantity}</td>
                                    <td class="py-4 px-6 text-right font-bold text-gray-900">
                                        <fmt:formatNumber value="${detail.price * detail.quantity}" type="number" pattern="###,###"/> đ
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>

                <div class="mt-6 flex justify-end">
                    <div class="w-full sm:w-80 bg-gray-50 border border-gray-200 rounded-xl p-5 space-y-3 text-sm shadow-inner">
                        <div class="flex justify-between text-gray-600">
                            <span>Tạm tính (Tiền hàng):</span>
                            <span class="font-semibold text-gray-900">
                                <fmt:formatNumber value="${itemsTotal}" type="number" pattern="###,###"/> đ
                            </span>
                        </div>
                        <div class="flex justify-between text-gray-600 items-center">
                            <span>Phí vận chuyển (Ship):</span>
                            <span class="font-semibold text-green-600">
                                + <fmt:formatNumber value="${order.shippingFee != null ? order.shippingFee : 0}" type="number" pattern="###,###"/> đ
                            </span>
                        </div>
                        <div class="border-t border-gray-200 pt-3 flex justify-between items-center">
                            <span class="text-base font-bold text-gray-900">Tổng thanh toán:</span>
                            <span class="text-2xl font-extrabold text-red-600 tracking-tight">
                                <fmt:formatNumber value="${order.totalAmount != null ? order.totalAmount : (itemsTotal + (order.shippingFee != null ? order.shippingFee : 0))}" type="number" pattern="###,###"/> đ
                            </span>
                        </div>
                    </div>
                </div>

            </div>

            <div class="bg-gray-50 px-8 py-5 border-t border-gray-100 flex flex-col sm:flex-row gap-3 justify-between items-center text-xs text-gray-400">
                <div>Cảm ơn bạn đã lựa chọn mua sắm dịch vụ tại CHAM!</div>
                <div class="flex gap-2">
                    <button onclick="window.print()" class="inline-flex items-center px-4 py-2 bg-white border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-100 transition shadow-sm gap-1.5">
                        <i class="fas fa-print text-gray-400"></i> In hóa đơn
                    </button>
                    <a href="${pageContext.request.contextPath}/" class="inline-flex items-center px-4 py-2 bg-gray-900 text-white font-medium rounded-lg hover:bg-gray-800 transition shadow-sm gap-1.5">
                        Mua tiếp
                    </a>
                </div>
            </div>

        </div>
    </div>
</section>

<jsp:include page="../layout/footer.jsp" />