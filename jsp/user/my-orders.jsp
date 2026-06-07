<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<jsp:include page="../layout/header.jsp" />

<section class="py-12 bg-gray-50 min-h-[70vh]">
	<div class="container mx-auto px-4">
		<h1 class="text-3xl font-bold text-gray-900 mb-8">Đơn Hàng Của
			Tôi</h1>

		<c:choose>
			<%-- Kiểm tra danh sách rỗng dựa trên biến 'orders' nhận từ Controller --%>
			<c:when test="${empty orders}">
				<div
					class="bg-white p-8 rounded-lg shadow-sm text-center border border-gray-100">
					<div class="text-gray-400 mb-4 text-6xl">
						<i class="fas fa-box-open"></i>
					</div>
					<p class="text-xl text-gray-600 mb-6">Bạn chưa có đơn hàng nào</p>
					<a href="${pageContext.request.contextPath}/products"
						class="inline-block bg-yellow-500 text-white px-6 py-3 rounded font-medium hover:bg-yellow-600 transition">Mua
						sắm ngay</a>
				</div>
			</c:when>
			<c:otherwise>
				<div
					class="bg-white rounded-lg shadow-sm overflow-hidden border border-gray-200">
					<table class="w-full text-left border-collapse">
						<thead>
							<tr class="bg-gray-100 border-b">
								<th class="p-4 font-semibold text-gray-700">Mã ĐH</th>
								<th class="p-4 font-semibold text-gray-700">Ngày đặt</th>
								<th class="p-4 font-semibold text-gray-700">Tổng tiền</th>
								<th class="p-4 font-semibold text-gray-700">Trạng thái</th>
								<th class="p-4 font-semibold text-gray-700 text-center">Hành
									trình bưu cục</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="order" items="${orders}">
								<tr class="border-b hover:bg-gray-50 transition-colors">
									<td class="p-4 text-gray-800 font-bold">#${order.id}</td>
									<td class="p-4 text-gray-600"><fmt:formatDate
											value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm" /></td>
									<td class="p-4 font-bold text-amber-600"><fmt:formatNumber
											value="${order.totalAmount}" type="number" pattern="###,###" />
										đ</td>
									<td class="p-4"><c:choose>
											<%-- Xử lý đồng bộ chuỗi trạng thái lưu trong database --%>
											<c:when
												test="${order.status eq 'PENDING' || order.status eq 'Chờ thanh toán' || order.status eq 'Chờ giao hàng'}">
												<span
													class="bg-yellow-50 text-yellow-800 text-xs px-2.5 py-1 rounded-full font-medium">Chờ
													xử lý</span>
											</c:when>
											<c:when
												test="${order.status eq 'PAID' || order.status eq 'Đã thanh toán'}">
												<span
													class="bg-green-100 text-green-800 text-xs px-2.5 py-1 rounded-full font-medium">
													<i class="fas fa-check mr-1"></i> Đã thanh toán
												</span>
											</c:when>
											<c:when test="${order.status eq 'Đang giao hàng'}">
												<span
													class="bg-blue-100 text-blue-800 text-xs px-2.5 py-1 rounded-full font-medium">
													<i class="fas fa-truck mr-1"></i> Đang giao hàng
												</span>
											</c:when>
											<c:otherwise>
												<span
													class="bg-gray-100 text-gray-800 text-xs px-2.5 py-1 rounded-full font-medium">${order.status}</span>
											</c:otherwise>
										</c:choose></td>
									<td class="p-4 text-center"><a
										href="${pageContext.request.contextPath}/order/detail/${order.id}"
										class="inline-flex items-center gap-1.5 bg-gray-950 hover:bg-gray-800 text-white text-xs font-bold px-3 py-2 rounded-xl shadow-sm transition-all duration-200">
											<i class="far fa-file-alt"></i> Chi tiết
									</a> <a
										href="${pageContext.request.contextPath}/my-orders/${order.id}"
										class="inline-flex items-center gap-1.5 bg-amber-500 hover:bg-amber-600 text-white text-xs font-semibold px-3 py-2 rounded shadow-sm transition-all duration-200">
											<i class="fas fa-truck-moving"></i> Kích xem hành trình
									</a></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
			</c:otherwise>
		</c:choose>
	</div>
</section>

<jsp:include page="../layout/footer.jsp" />