<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<jsp:include page="../layout/header.jsp" />

<section class="py-12 bg-gray-50 min-h-[70vh]">
    <div class="container mx-auto px-4 max-w-6xl">
        
        <%-- Thanh tiêu đề điều hướng --%>
        <div class="flex justify-between items-center mb-8">
            <h1 class="text-3xl font-bold text-gray-900">Chi tiết Đơn Hàng #${order.id}</h1>
            <a href="${pageContext.request.contextPath}/my-orders" class="text-gray-500 hover:text-gray-800 transition flex items-center gap-2 font-medium">
                <i class="fas fa-arrow-left"></i> Quay lại đơn hàng của tôi
            </a>
        </div>
        
        <div class="bg-white p-8 rounded-xl shadow-sm mb-8 border border-gray-100">
            <h2 class="text-lg font-bold text-gray-800 mb-6 flex items-center gap-2">
                <i class="fas fa-route text-blue-500"></i> Trạng thái hành trình bưu cục
            </h2>
            
            <div class="relative pl-8 border-l-2 border-gray-200 space-y-8 ml-4">
                
                <div class="relative">
                    <span class="absolute -left-[41px] top-0 w-6 h-6 rounded-full flex items-center justify-center text-xs font-bold 
                        ${order.status eq 'Đã giao hàng' ? 'bg-emerald-500 text-white shadow-md ring-4 ring-emerald-100' : 'bg-gray-200 text-gray-500'}">
                        <i class="fas fa-box-open text-[10px]"></i>
                    </span>
                    <div class="${order.status eq 'Đã giao hàng' ? 'text-emerald-700 font-semibold' : 'text-gray-400'}">
                        <h4 class="font-bold text-base">Giao hàng thành công</h4>
                        <p class="text-xs mt-0.5 text-gray-500">Đơn hàng đã được shipper giao tới tay quý khách an toàn.</p>
                    </div>
                </div>

                <div class="relative">
                    <span class="absolute -left-[41px] top-0 w-6 h-6 rounded-full flex items-center justify-center text-xs font-bold 
                        ${order.status eq 'Đang giao hàng' ? 'bg-blue-500 text-white shadow-md ring-4 ring-blue-100' : (order.status eq 'Đã giao hàng' ? 'bg-emerald-500 text-white' : 'bg-gray-200 text-gray-500')}">
                        <i class="fas fa-truck text-[10px]"></i>
                    </span>
                    <div class="${order.status eq 'Đang giao hàng' ? 'text-blue-700 font-semibold' : (order.status eq 'Đã giao hàng' ? 'text-gray-800' : 'text-gray-400')}">
                        <h4 class="font-bold text-base">Đang luân chuyển giao hàng</h4>
                        <p class="text-xs mt-0.5 text-gray-500">Bưu tá bưu cục đang xếp xe trung chuyển đi phát tới địa chỉ nhận hàng của bạn.</p>
                    </div>
                </div>

                <div class="relative">
                    <span class="absolute -left-[41px] top-0 w-6 h-6 rounded-full flex items-center justify-center text-xs font-bold 
                        ${(order.status eq 'Đã thanh toán' || order.status eq 'PAID' || order.status eq 'Chờ giao hàng') ? 'bg-yellow-500 text-white shadow-md ring-4 ring-yellow-100' : ((order.status eq 'Đang giao hàng' || order.status eq 'Đã giao hàng') ? 'bg-emerald-500 text-white' : 'bg-gray-200 text-gray-500')}">
                        <i class="fas fa-check text-[10px]"></i>
                    </span>
                    <div class="${(order.status eq 'Đã thanh toán' || order.status eq 'PAID' || order.status eq 'Chờ giao hàng') ? 'text-yellow-700 font-semibold' : ((order.status eq 'Đang giao hàng' || order.status eq 'Đã giao hàng') ? 'text-gray-800' : 'text-gray-400')}">
                        <h4 class="font-bold text-base">Đã thanh toán & Chờ giao hàng</h4>
                        <p class="text-xs mt-0.5 text-gray-500">Hệ thống ghi nhận giao dịch thanh toán trực tuyến hoặc xác nhận đơn COD thành công. Kho đang soạn đồ đóng gói.</p>
                    </div>
                </div>

                <div class="relative">
                    <span class="absolute -left-[41px] top-0 w-6 h-6 bg-emerald-500 text-white rounded-full flex items-center justify-center text-xs font-bold">
                        <i class="fas fa-file-invoice text-[10px]"></i>
                    </span>
                    <div class="text-gray-800">
                        <h4 class="font-bold text-base">Đặt hàng thành công</h4>
                        <p class="text-xs mt-0.5 text-gray-500">Đơn hàng khởi tạo thành công trên hệ thống dữ liệu Shop Nội Thất.</p>
                    </div>
                </div>

            </div>
        </div>

        <%-- Grid nội dung chi tiết đơn hàng --%>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
            <div class="bg-white p-6 rounded-lg shadow-sm col-span-2 border border-gray-100">
                <h2 class="text-lg font-bold text-gray-800 mb-4 border-b pb-2">Sản phẩm đã đặt</h2>
                <table class="w-full text-left">
                    <thead>
                        <tr class="text-gray-500 text-sm border-b">
                            <th class="pb-2">Sản phẩm</th>
                            <th class="pb-2 text-center">Số lượng</th>
                            <th class="pb-2 text-right">Đơn giá</th>
                            <th class="pb-2 text-right">Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="detail" items="${order.orderDetails}">
                            <tr class="border-b">
                                <td class="py-4 flex items-center gap-4">
                                    <img src="${detail.product.image}" class="w-16 h-16 object-cover rounded">
                                    <span class="font-medium text-gray-800">${detail.product.name}</span>
                                </td>
                                <td class="py-4 text-center text-gray-600">${detail.quantity}</td>
                                <td class="py-4 text-right text-gray-600"><fmt:formatNumber value="${detail.price}" type="number" pattern="###,###"/> đ</td>
                                <td class="py-4 text-right font-medium text-gray-800"><fmt:formatNumber value="${detail.price * detail.quantity}" type="number" pattern="###,###"/> đ</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                    <tfoot>
                        <tr>
                            <td colspan="3" class="py-4 text-right font-bold text-gray-800">Tổng cộng:</td>
                            <td class="py-4 text-right font-bold text-yellow-600 text-xl"><fmt:formatNumber value="${order.totalAmount}" type="number" pattern="###,###"/> đ</td>
                        </tr>
                    </tfoot>
                </table>
            </div>
            
            <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-100">
                <h2 class="text-lg font-bold text-gray-800 mb-4 border-b pb-2">Thông tin giao hàng</h2>
                <div class="space-y-3 text-gray-600">
                    <p><strong class="text-gray-800">Họ tên:</strong> ${order.user.fullName}</p>
                    <p><strong class="text-gray-800">SĐT:</strong> ${order.user.phone}</p>
                    <p><strong class="text-gray-800">Địa chỉ:</strong> ${order.shippingAddress}</p>
                    <p><strong class="text-gray-800">Phương thức thanh toán:</strong> 
                        <c:choose>
                            <c:when test="${order.paymentMethod == 'cod'}">Thanh toán khi nhận hàng (COD)</c:when>
                            <c:otherwise>Chuyển khoản ngân hàng (VNPay)</c:otherwise>
                        </c:choose>
                    </p>
                    <p><strong class="text-gray-800">Ngày đặt:</strong> <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm" /></p>
                    <p><strong class="text-gray-800">Trạng thái hiện tại:</strong> 
                        <c:choose>
                            <c:when test="${order.status == 'Chờ thanh toán' || order.status == 'Chờ giao hàng' || order.status == 'PENDING'}">
                                <span class="bg-gray-100 text-gray-800 text-xs px-2 py-1 rounded-full">
                                    <c:choose>
                                        <c:when test="${order.status == 'PENDING'}">Chờ xử lý</c:when>
                                        <c:otherwise>${order.status}</c:otherwise>
                                    </c:choose>
                                </span>
                            </c:when>
                            <c:when test="${order.status == 'Chờ xác nhận thanh toán'}">
                                <span class="bg-yellow-100 text-yellow-800 text-xs px-2 py-1 rounded-full"><i class="fas fa-clock mr-1"></i> ${order.status}</span>
                            </c:when>
                            <c:when test="${order.status == 'Đã thanh toán' || order.status == 'PAID'}">
                                <span class="bg-green-100 text-green-800 text-xs px-2 py-1 rounded-full">
                                    <i class="fas fa-check mr-1"></i> ${order.status == 'PAID' ? 'Đã thanh toán' : order.status}
                                </span>
                            </c:when>
                            <c:when test="${order.status == 'Đang giao hàng'}">
                                <span class="bg-blue-100 text-blue-800 text-xs px-2 py-1 rounded-full"><i class="fas fa-truck mr-1"></i> ${order.status}</span>
                            </c:when>
                            <c:when test="${order.status == 'Đã giao hàng'}">
                                <span class="bg-emerald-100 text-emerald-800 text-xs px-2 py-1 rounded-full"><i class="fas fa-box-open mr-1"></i> ${order.status}</span>
                            </c:when>
                            <c:otherwise>
                                <span class="bg-gray-100 text-gray-800 text-xs px-2 py-1 rounded-full">${order.status}</span>
                            </c:otherwise>
                        </c:choose>
                    </p>
                </div>
                
                <c:if test="${order.status == 'Chờ thanh toán'}">
                    <div class="mt-6 pt-4 border-t">
                        <a href="${pageContext.request.contextPath}/payment?id=${order.id}" class="block w-full text-center bg-yellow-500 text-white px-4 py-2 rounded hover:bg-yellow-600 transition">
                            <i class="fas fa-qrcode mr-1"></i> Thanh toán ngay
                        </a>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</section>

<jsp:include page="../layout/footer.jsp" />