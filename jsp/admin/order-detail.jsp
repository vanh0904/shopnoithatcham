<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi tiết Đơn hàng - CHẠM.</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
    </style>
</head>
<body class="bg-gray-50 flex min-h-screen text-gray-800">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="orders" />
    </jsp:include>

    <main class="flex-1 p-8 overflow-y-auto">
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/header.jsp">
            <jsp:param name="title" value="Chi tiết Đơn Hàng #${order.id}" />
            <jsp:param name="subtitle" value="Xem thông tin chi tiết danh sách sản phẩm, hồ sơ người nhận và cấu hình vận đơn." />
            <jsp:param name="actionUrl" value="/admin/orders" />
            <jsp:param name="actionText" value="Quay lại danh sách" />
        </jsp:include>
        
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 mb-8 mt-6">
            <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100 lg:col-span-2">
                <h2 class="text-base font-bold text-gray-900 mb-4 border-b border-gray-100 pb-3 flex items-center gap-2">
                    <i class="fas fa-box text-amber-500 text-sm"></i> Sản phẩm đặt mua
                </h2>
                <div class="overflow-x-auto">
                    <table class="w-full text-left text-sm">
                        <thead>
                            <tr class="text-gray-400 font-bold text-[11px] uppercase tracking-wider border-b border-gray-100 pb-2">
                                <th class="pb-3">Sản phẩm</th>
                                <th class="pb-3 text-center">Số lượng</th>
                                <th class="pb-3 text-right">Đơn giá</th>
                                <th class="pb-3 text-right">Thành tiền</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-100">
                            <c:forEach var="detail" items="${order.orderDetails}">
                                <tr>
                                    <td class="py-4 flex items-center gap-4">
                                        <img src="${detail.product.image}" class="w-14 h-14 object-cover rounded-xl border border-gray-100 shadow-sm shrink-0">
                                        <span class="font-bold text-gray-900 leading-tight">${detail.product.name}</span>
                                    </td>
                                    <td class="py-4 text-center text-gray-600 font-semibold font-mono">${detail.quantity}</td>
                                    <td class="py-4 text-right text-gray-600 font-medium"><fmt:formatNumber value="${detail.price}" type="number" pattern="###,###"/> đ</td>
                                    <td class="py-4 text-right font-bold text-gray-900"><fmt:formatNumber value="${detail.price * detail.quantity}" type="number" pattern="###,###"/> đ</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                        <tfoot>
                            <c:if test="${order.shippingFee != null && order.shippingFee > 0}">
                                <tr>
                                    <td colspan="3" class="py-3 text-right text-gray-400 font-medium">Tạm tính:</td>
                                    <td class="py-3 text-right text-gray-600 font-semibold"><fmt:formatNumber value="${order.totalAmount - order.shippingFee}" type="number" pattern="###,###"/> đ</td>
                                </tr>
                                <tr>
                                    <td colspan="3" class="py-1 text-right text-emerald-600 font-medium">Phí ship (${order.shippingService}):</td>
                                    <td class="py-1 text-right text-emerald-600 font-bold">+ <fmt:formatNumber value="${order.shippingFee}" type="number" pattern="###,###"/> đ</td>
                                </tr>
                            </c:if>
                            <tr>
                                <td colspan="3" class="py-4 text-right font-extrabold text-gray-900">Tổng cộng thanh toán:</td>
                                <td class="py-4 text-right font-extrabold text-amber-600 text-xl"><fmt:formatNumber value="${order.totalAmount}" type="number" pattern="###,###"/> đ</td>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
            
            <div class="flex flex-col gap-6">
                <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                    <h2 class="text-base font-bold text-gray-900 mb-4 border-b border-gray-100 pb-3 flex items-center gap-2">
                        <i class="fas fa-user-circle text-amber-500 text-sm"></i> Thông tin khách hàng
                    </h2>
                    <div class="space-y-3.5 text-xs font-medium text-gray-600">
                        <p><strong class="text-gray-400 uppercase tracking-wider block text-[10px] mb-0.5">Họ tên người nhận</strong> <span class="text-sm font-bold text-gray-900">${order.user.fullName}</span></p>
                        <p><strong class="text-gray-400 uppercase tracking-wider block text-[10px] mb-0.5">Địa chỉ Email</strong> <span class="text-gray-900 font-semibold">${order.user.email}</span></p>
                        <p><strong class="text-gray-400 uppercase tracking-wider block text-[10px] mb-0.5">Số điện thoại</strong> <span class="text-gray-900 font-bold font-mono">${order.user.phone}</span></p>
                        <p><strong class="text-gray-400 uppercase tracking-wider block text-[10px] mb-0.5">Địa chỉ giao hàng</strong> <span class="text-gray-800 leading-relaxed">${order.shippingAddress}</span></p>
                        <p><strong class="text-gray-400 uppercase tracking-wider block text-[10px] mb-0.5">Phương thức giao dịch</strong> 
                            <span class="text-gray-900 font-bold">
                                <c:choose>
                                    <c:when test="${order.paymentMethod == 'cod'}">Thanh toán khi nhận hàng (COD)</c:when>
                                    <c:otherwise>Chuyển khoản ngân hàng (Banking)</c:otherwise>
                                </c:choose>
                            </span>
                        </p>
                        <p><strong class="text-gray-400 uppercase tracking-wider block text-[10px] mb-0.5">Ngày đặt hệ thống</strong> <span class="text-gray-900 font-semibold"><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm" /></span></p>
                        <p><strong class="text-gray-400 uppercase tracking-wider block text-[10px] mb-1">Trạng thái hiện tại</strong>
                            <c:choose>
                                <c:when test="${order.status == 'PENDING' || order.status == 'Chờ xác nhận'}">
                                    <span class="bg-amber-50 text-amber-800 text-[11px] font-bold px-2.5 py-1 rounded-full border border-amber-100">${order.statusText}</span>
                                </c:when>
                                <c:when test="${order.status == 'CONFIRMED' || order.status == 'Đã xác nhận'}">
                                    <span class="bg-blue-50 text-blue-800 text-[11px] font-bold px-2.5 py-1 rounded-full border border-blue-100">${order.statusText}</span>
                                </c:when>
                                <c:when test="${order.status == 'SHIPPING' || order.status == 'Đang giao hàng'}">
                                    <span class="bg-sky-50 text-sky-800 text-[11px] font-bold px-2.5 py-1 rounded-full border border-sky-100">${order.statusText}</span>
                                </c:when>
                                <c:when test="${order.status == 'DELIVERED' || order.status == 'Đã giao'}">
                                    <span class="bg-emerald-50 text-emerald-800 text-[11px] font-bold px-2.5 py-1 rounded-full border border-emerald-100">${order.statusText}</span>
                                </c:when>
                                <c:when test="${order.status == 'CANCELLED' || order.status == 'Đã hủy'}">
                                    <span class="bg-red-50 text-red-800 text-[11px] font-bold px-2.5 py-1 rounded-full border border-red-100">${order.statusText}</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="bg-gray-100 text-gray-800 text-[11px] font-bold px-2.5 py-1 rounded-full border border-gray-200/50">${order.statusText}</span>
                                </c:otherwise>
                            </c:choose>
                        </p>
                    </div>
                    
                    <c:if test="${order.status == 'PENDING' || order.status == 'Chờ xác nhận'}">
                        <div class="mt-6 pt-4 border-t border-gray-100 space-y-3">
                            <a href="/admin/orders/update-status/${order.id}?status=CONFIRMED" class="block w-full text-center bg-emerald-600 text-white font-bold text-sm px-4 py-2.5 rounded-xl hover:bg-emerald-700 shadow-sm shadow-emerald-100 transition" onclick="return confirm('Xác nhận đơn hàng này trước khi tạo vận đơn Viettel?');">
                                <i class="fas fa-check-circle mr-1"></i> Xác nhận đơn hàng
                            </a>
                            <a href="/admin/orders/update-status/${order.id}?status=CANCELLED" class="block w-full text-center bg-gray-700 text-white font-bold text-sm px-4 py-2.5 rounded-xl hover:bg-gray-800 shadow-sm shadow-gray-100 transition" onclick="return confirm('Bạn có chắc chắn muốn hủy đơn hàng này?');">
                                <i class="fas fa-times-circle mr-1"></i> Từ chối / Hủy đơn hàng
                            </a>
                        </div>
                    </c:if>
                    <c:if test="${order.status == 'SHIPPING' || order.status == 'Đang giao hàng'}">
                        <div class="mt-6 pt-4 border-t border-gray-100">
                            <a href="/admin/orders/update-status/${order.id}?status=DELIVERED" class="block w-full text-center bg-blue-600 text-white font-bold text-sm px-4 py-2.5 rounded-xl hover:bg-blue-700 shadow-sm shadow-blue-100 transition" onclick="return confirm('Xác nhận đơn hàng đã được giao nghiệm thu thành công?');">
                                <i class="fas fa-box-open mr-1"></i> Xác nhận đã giao hàng
                            </a>
                        </div>
                    </c:if>
                </div>

                <c:if test="${not empty order.shippingService && (order.status == 'CONFIRMED' || order.status == 'Đã xác nhận' || order.status == 'SHIPPING' || order.status == 'Đang giao hàng' || order.status == 'DELIVERED' || order.status == 'Đã giao')}">
                    <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                        <div class="flex items-center gap-2 mb-4 border-b border-gray-100 pb-3">
                            <img src="https://viettelpost.com.vn/wp-content/uploads/2021/01/vtp-logo-vector.png" class="h-5 object-contain" alt="ViettelPost">
                            <h2 class="text-sm font-bold text-gray-900 uppercase tracking-tight">Hệ thống vận đơn</h2>
                        </div>

                        <c:choose>
                            <c:when test="${not empty order.trackingNumber}">
                                <div class="bg-emerald-50 border border-emerald-100 text-emerald-700 p-3 rounded-xl text-xs font-bold mb-4 flex items-center gap-1.5">
                                    <i class="fas fa-check-circle text-sm"></i> Đã kích hoạt tạo mã vận đơn!
                                </div>
                                <div class="mb-4">
                                    <label class="block text-xs font-bold text-gray-400 uppercase tracking-wider mb-1.5">Mã tra cứu bưu cục:</label>
                                    <div class="flex shadow-sm rounded-xl overflow-hidden border border-gray-200">
                                        <input type="text" value="${order.trackingNumber}" readonly class="bg-gray-50 text-gray-900 font-mono font-bold text-sm block w-full px-3 py-2 outline-none">
                                        <button type="button" onclick="navigator.clipboard.writeText('${order.trackingNumber}'); alert('Đã copy mã vận đơn ViettelPost!');" class="bg-gray-100 hover:bg-gray-200 px-4 border-l border-gray-200 text-gray-500 transition">
                                            <i class="far fa-copy text-xs"></i>
                                        </button>
                                    </div>
                                </div>
                                <a href="https://viettelpost.com.vn/ho-tro/hanh-trinh-don-hang?code=${order.trackingNumber}" target="_blank" class="block w-full text-center bg-white border border-red-200 hover:border-red-500 text-red-600 font-bold text-sm px-4 py-2.5 rounded-xl hover:bg-red-50/20 transition">
                                    <i class="fas fa-external-link-alt mr-1 text-xs"></i> Tra cứu hành trình đơn
                                </a>
                            </c:when>
                            <c:otherwise>
                                <div class="bg-amber-50 border border-amber-100 text-amber-800 p-3 rounded-xl text-xs font-medium leading-relaxed mb-4">
                                    <i class="fas fa-info-circle text-amber-600 mr-0.5"></i> Vui lòng lựa chọn kho hàng xuất phát phù hợp bên dưới để đồng bộ thông tin người gửi chính xác sang ViettelPost.
                                </div>
                                
                                <form action="/admin/orders/create-viettel-order/${order.id}" method="get" onsubmit="return confirm('Xác nhận đồng bộ đẩy đơn sang ViettelPost với kho hàng đã chọn? Hãy chắc chắn hàng hóa đã sẵn đóng gói!');">
                                    <div class="mb-4">
                                        <label for="shopSelect" class="block text-xs font-bold text-gray-500 uppercase tracking-wider mb-1.5">
                                            Kho xuất hàng đi: <span class="text-red-500">*</span>
                                        </label>
                                        <select id="shopSelect" name="shopId" required class="w-full bg-white text-gray-900 text-xs font-semibold rounded-xl border border-gray-200 px-3 py-2.5 focus:border-red-500 focus:ring-1 focus:ring-red-500 outline-none transition shadow-sm">
                                            <option value="" disabled selected>-- Chọn kho hàng gửi đi --</option>
                                            <c:forEach var="shop" items="${shops}">
                                                <option value="${shop.id}">
                                                    ${shop.name} (${shop.address})
                                                </option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    
                                    <button type="submit" class="w-full flex items-center justify-center gap-2 text-center bg-red-600 hover:bg-red-700 text-white font-bold text-sm px-4 py-2.5 rounded-xl shadow-sm shadow-red-100 transition">
                                        <i class="fas fa-shipping-fast text-xs"></i> Đẩy đơn sang Viettel Post
                                    </button>
                                </form>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </c:if>
            </div>
        </div>
    </main>
</body>
</html>