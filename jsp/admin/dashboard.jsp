<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Tổng Quan Hệ Thống - CHẠM.</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
        /* Tối ưu thanh cuộn tinh tế kiểu macOS */
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: transparent; }
        ::-webkit-scrollbar-thumb { background: #e5e7eb; border-radius: 10px; }
        ::-webkit-scrollbar-thumb:hover { background: #d1d5db; }
    </style>
</head>
<body class="bg-[#f8fafc] flex min-h-screen text-slate-800 antialiased">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="dashboard" />
    </jsp:include>

    <main class="flex-1 p-6 lg:p-10 overflow-y-auto max-w-[1600px] mx-auto w-full">
        
        <header class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4 mb-8 bg-white/80 backdrop-blur-md p-6 rounded-2xl border border-slate-100 shadow-[0_8px_30px_rgb(0,0,0,0.02)]">
            <div>
                <span class="text-xs font-bold text-amber-600 uppercase tracking-widest bg-amber-50 px-2.5 py-1 rounded-full">Hệ thống Quản lý</span>
                <h1 class="text-2xl font-extrabold text-slate-900 tracking-tight mt-2">Tổng quan hệ thống</h1>
                <p class="text-sm text-slate-500 mt-0.5">Cập nhật tiến độ kinh doanh thực tế của <span class="font-semibold text-slate-700">CHẠM.</span></p>
            </div>
            <div class="flex items-center gap-3.5 bg-slate-50 p-2 pr-4 rounded-xl border border-slate-100 w-full sm:w-auto">
                <img src="https://ui-avatars.com/api/?name=Admin&background=0f172a&color=ffffff" class="w-10 h-10 rounded-lg shadow-sm">
                <div class="text-left">
                    <span class="block text-[11px] text-slate-400 font-bold uppercase tracking-wider">Tài khoản</span>
                    <strong class="text-sm font-bold text-slate-800">Administrator</strong>
                </div>
            </div>
        </header>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
            <div class="bg-white p-6 rounded-2xl border border-slate-100 shadow-[0_8px_30px_rgb(0,0,0,0.02)] flex items-center justify-between relative overflow-hidden group hover:-translate-y-1 hover:shadow-[0_20px_40px_rgba(0,0,0,0.04)] transition-all duration-300">
                <div class="absolute top-0 left-0 w-1.5 h-full bg-amber-500"></div>
                <div>
                    <p class="text-xs font-bold text-slate-400 uppercase tracking-wider">Tổng Sản Phẩm</p>
                    <h3 class="text-3xl font-extrabold text-slate-900 tracking-tight mt-1.5">${totalProducts}</h3>
                </div>
                <div class="w-12 h-12 bg-amber-50 text-amber-600 rounded-xl flex items-center justify-center text-lg shadow-inner group-hover:bg-amber-500 group-hover:text-white transition-all duration-300">
                    <i class="fas fa-box transition-transform group-hover:scale-110"></i>
                </div>
            </div>
            
            <div class="bg-white p-6 rounded-2xl border border-slate-100 shadow-[0_8px_30px_rgb(0,0,0,0.02)] flex items-center justify-between relative overflow-hidden group hover:-translate-y-1 hover:shadow-[0_20px_40px_rgba(0,0,0,0.04)] transition-all duration-300">
                <div class="absolute top-0 left-0 w-1.5 h-full bg-indigo-500"></div>
                <div>
                    <p class="text-xs font-bold text-slate-400 uppercase tracking-wider">Tổng Đơn Hàng</p>
                    <h3 class="text-3xl font-extrabold text-slate-900 tracking-tight mt-1.5">${totalOrders}</h3>
                </div>
                <div class="w-12 h-12 bg-indigo-50 text-indigo-600 rounded-xl flex items-center justify-center text-lg shadow-inner group-hover:bg-indigo-500 group-hover:text-white transition-all duration-300">
                    <i class="fas fa-shopping-cart transition-transform group-hover:scale-110"></i>
                </div>
            </div>
            
            <div class="bg-white p-6 rounded-2xl border border-slate-100 shadow-[0_8px_30px_rgb(0,0,0,0.02)] flex items-center justify-between relative overflow-hidden group hover:-translate-y-1 hover:shadow-[0_20px_40px_rgba(0,0,0,0.04)] transition-all duration-300">
                <div class="absolute top-0 left-0 w-1.5 h-full bg-emerald-500"></div>
                <div>
                    <p class="text-xs font-bold text-slate-400 uppercase tracking-wider">Tổng Khách Hàng</p>
                    <h3 class="text-3xl font-extrabold text-slate-900 tracking-tight mt-1.5">${totalUsers}</h3>
                </div>
                <div class="w-12 h-12 bg-emerald-50 text-emerald-600 rounded-xl flex items-center justify-center text-lg shadow-inner group-hover:bg-emerald-500 group-hover:text-white transition-all duration-300">
                    <i class="fas fa-users transition-transform group-hover:scale-110"></i>
                </div>
            </div>
        </div>
        
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 mb-8">
            <div class="bg-white rounded-2xl border border-slate-100 shadow-[0_8px_30px_rgb(0,0,0,0.02)] p-6 lg:col-span-2 flex flex-col justify-between">
                <div>
                    <h2 class="text-xs font-bold text-slate-400 uppercase tracking-wider mb-4 flex items-center gap-2">
                        <span class="w-2 h-2 rounded-full bg-amber-500"></span> Doanh thu 6 tháng gần đây
                    </h2>
                </div>
                <div class="w-full pt-2">
                    <canvas id="overviewChart" height="110"></canvas>
                </div>
            </div>
            <div class="bg-white rounded-2xl border border-slate-100 shadow-[0_8px_30px_rgb(0,0,0,0.02)] p-6 flex flex-col justify-between">
                <div>
                    <h2 class="text-xs font-bold text-slate-400 uppercase tracking-wider mb-4 flex items-center gap-2">
                        <span class="w-2 h-2 rounded-full bg-indigo-500"></span> Tỷ lệ trạng thái đơn
                    </h2>
                </div>
                <div class="w-full flex justify-center items-center py-2">
                    <div class="w-[85%]">
                        <canvas id="orderStatusChart"></canvas>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="bg-white rounded-2xl border border-slate-100 shadow-[0_8px_30px_rgb(0,0,0,0.02)] p-6 mb-8">
            <div class="flex justify-between items-center mb-6">
                <h2 class="text-sm font-bold text-slate-900 uppercase tracking-wider flex items-center gap-2">
                    <i class="fas fa-bolt text-amber-500"></i> Đơn hàng vừa phát sinh
                </h2>
                <a href="/admin/orders" class="text-xs font-bold text-amber-600 hover:text-amber-700 bg-amber-50 hover:bg-amber-100 px-3 py-1.5 rounded-lg transition-all flex items-center gap-1.5">
                    Xem tất cả <i class="fas fa-arrow-right text-[10px]"></i>
                </a>
            </div>
            <c:choose>
                <c:when test="${empty recentOrders}">
                    <div class="text-center py-12 text-slate-400 text-sm bg-slate-50/50 rounded-xl border border-dashed border-slate-200">
                        <i class="fas fa-inbox text-3xl block mb-2 opacity-40 text-slate-400"></i> Hệ thống chưa ghi nhận đơn hàng nào.
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="overflow-x-auto">
                        <table class="w-full text-left border-collapse text-sm">
                            <thead>
                                <tr class="border-b border-slate-100 text-slate-400 font-bold text-[11px] uppercase tracking-wider">
                                    <th class="pb-4 pl-2">Mã đơn</th>
                                    <th class="pb-4">Khách hàng</th>
                                    <th class="pb-4">Tổng thanh toán</th>
                                    <th class="pb-4 pr-2 text-right">Trạng thái</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-50">
                                <c:forEach var="order" items="${recentOrders}">
                                    <tr class="hover:bg-slate-50/70 transition-colors group">
                                        <td class="py-4 pl-2 font-mono font-bold text-slate-900 group-hover:text-amber-600 transition-colors">#${order.id}</td>
                                        <td class="py-4 text-slate-700 font-semibold">${order.user.fullName}</td>
                                        <td class="py-4 font-bold text-slate-900"><fmt:formatNumber value="${order.totalAmount}" type="number" pattern="###,###"/> <span class="text-xs font-medium text-slate-400">đ</span></td>
                                        <td class="py-4 pr-2 text-right">
                                            <c:choose>
                                                <c:when test="${order.status == 'Chờ thanh toán' || order.status == 'Chờ giao hàng'}">
                                                    <span class="inline-flex items-center gap-1 bg-slate-100 text-slate-700 text-[11px] font-bold px-2.5 py-1 rounded-full">${order.status}</span>
                                                </c:when>
                                                <c:when test="${order.status == 'Chờ xác nhận thanh toán'}">
                                                    <span class="inline-flex items-center gap-1 bg-amber-50 text-amber-700 text-[11px] font-bold px-2.5 py-1 rounded-full"><span class="w-1.5 h-1.5 rounded-full bg-amber-500 inline-block animate-pulse"></span> Chờ duyệt tiền</span>
                                                </c:when>
                                                <c:when test="${order.status == 'Đã thanh toán'}">
                                                    <span class="inline-flex items-center gap-1 bg-emerald-50 text-emerald-700 text-[11px] font-bold px-2.5 py-1 rounded-full"><i class="fas fa-check text-[9px]"></i> Đã trả tiền</span>
                                                </c:when>
                                                <c:when test="${order.status == 'Đang giao hàng'}">
                                                    <span class="inline-flex items-center gap-1 bg-blue-50 text-blue-700 text-[11px] font-bold px-2.5 py-1 rounded-full"><i class="fas fa-truck text-[9px]"></i> Đang ship</span>
                                                </c:when>
                                                <c:when test="${order.status == 'Đã giao hàng'}">
                                                    <span class="inline-flex items-center gap-1 bg-green-50 text-green-700 text-[11px] font-bold px-2.5 py-1 rounded-full"><i class="fas fa-check-double text-[9px]"></i> Thành công</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="inline-flex items-center gap-1 bg-slate-100 text-slate-600 text-[11px] font-bold px-2.5 py-1 rounded-full">${order.status}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
            <div class="bg-white rounded-2xl border border-slate-100 shadow-[0_8px_30px_rgb(0,0,0,0.02)] p-6">
                <h2 class="text-xs font-bold text-slate-400 uppercase tracking-wider mb-5 flex items-center gap-2">
                    <i class="fas fa-fire text-orange-500"></i> Top sản phẩm bán chạy
                </h2>
                <div class="overflow-x-auto">
                    <table class="w-full text-left border-collapse text-sm">
                        <thead>
                            <tr class="border-b border-slate-100 text-slate-400 font-bold text-[11px] uppercase tracking-wider">
                                <th class="pb-3 pl-1">Sản phẩm</th>
                                <th class="pb-3 text-center">Đã bán</th>
                                <th class="pb-3 text-right pr-1">Doanh thu tạm tính</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-50">
                            <c:choose>
                                <c:when test="${empty topProducts}">
                                    <tr>
                                        <td colspan="3" class="p-6 text-center text-slate-400">Chưa ghi nhận dữ liệu bán hàng.</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="entry" items="${topProducts}" varStatus="status">
                                        <tr class="hover:bg-slate-50/50 transition-colors">
                                            <td class="py-3.5 pl-1 text-slate-900 flex items-center gap-3">
                                                <span class="w-5 h-5 rounded-md ${status.index == 0 ? 'bg-amber-500 text-white' : status.index == 1 ? 'bg-slate-400 text-white' : status.index == 2 ? 'bg-amber-700 text-white' : 'bg-slate-100 text-slate-500'} flex items-center justify-center text-[10px] font-bold shadow-sm">
                                                    ${status.index + 1}
                                                </span>
                                                <span class="font-semibold truncate max-w-[180px] text-slate-800" title="${entry.key.name}">${entry.key.name}</span>
                                            </td>
                                            <td class="py-3.5 text-center font-bold text-amber-600 bg-amber-50/40 rounded-lg">${entry.value}</td>
                                            <td class="py-3.5 text-right font-bold text-slate-900 pr-1"><fmt:formatNumber value="${entry.key.price * entry.value}" type="number" pattern="###,###"/> <span class="text-xs font-medium text-slate-400">đ</span></td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="bg-white rounded-2xl border border-slate-100 shadow-[0_8px_30px_rgb(0,0,0,0.02)] p-6">
                <h2 class="text-xs font-bold text-slate-400 uppercase tracking-wider mb-5 flex items-center gap-2">
                    <i class="fas fa-snowflake text-blue-400"></i> Sản phẩm tồn kho lâu ngày
                </h2>
                <div class="overflow-x-auto">
                    <table class="w-full text-left border-collapse text-sm">
                        <thead>
                            <tr class="border-b border-slate-100 text-slate-400 font-bold text-[11px] uppercase tracking-wider">
                                <th class="pb-3 pl-1">Sản phẩm</th>
                                <th class="pb-3 text-center">Tồn</th>
                                <th class="pb-3 text-center">Đã bán</th>
                                <th class="pb-3 text-right pr-1">Doanh thu</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-50">
                            <c:choose>
                                <c:when test="${empty slowProducts}">
                                    <tr>
                                        <td colspan="4" class="p-6 text-center text-slate-400">Kho hàng hoạt động rất cân bằng.</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="entry" items="${slowProducts}" varStatus="status">
                                        <tr class="hover:bg-slate-50/50 transition-colors">
                                            <td class="py-3.5 pl-1 text-slate-900 flex items-center gap-3">
                                                <span class="w-5 h-5 rounded-md bg-slate-900 text-white flex items-center justify-center text-[10px] font-bold shadow-sm">${status.index + 1}</span>
                                                <span class="font-semibold truncate max-w-[140px] text-slate-800" title="${entry.key.name}">${entry.key.name}</span>
                                            </td>
                                            <td class="py-3.5 text-center font-extrabold ${entry.key.stock > 5 ? 'text-emerald-600' : 'text-rose-600'}">${entry.key.stock}</td>
                                            <td class="py-3.5 text-center font-bold text-slate-400">${entry.value}</td>
                                            <td class="py-3.5 text-right font-bold text-slate-900 pr-1"><fmt:formatNumber value="${entry.key.price * entry.value}" type="number" pattern="###,###"/> <span class="text-xs font-medium text-slate-400">đ</span></td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>

    <script>
        // Overview Chart (Doanh thu mượt mà với dải màu Gradient)
        const ctxOverview = document.getElementById('overviewChart').getContext('2d');
        
        // Tạo Gradient màu Amber sang chảnh thay vì đổ 1 màu phẳng
        const amberGradient = ctxOverview.createLinearGradient(0, 0, 0, 300);
        amberGradient.addColorStop(0, 'rgba(245, 158, 11, 0.95)'); // Amber 500 đậm ở đỉnh
        amberGradient.addColorStop(1, 'rgba(245, 158, 11, 0.35)'); // Mờ dần ở đáy

        new Chart(ctxOverview, {
            type: 'bar',
            data: {
                labels: ['Tháng 1', 'Tháng 2', 'Tháng 3', 'Tháng 4', 'Tháng 5', 'Tháng 6'],
                datasets: [{
                    label: 'Doanh thu (triệu VNĐ)',
                    data: [120, 190, 150, 220, 180, 250],
                    backgroundColor: amberGradient,
                    borderRadius: 8,
                    borderWidth: 0,
                    maxBarThickness: 32
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: true,
                plugins: {
                    legend: { display: false }
                },
                scales: {
                    x: { 
                        grid: { display: false },
                        ticks: { font: { family: 'Plus Jakarta Sans', size: 12, weight: 500 }, color: '#64748b' }
                    },
                    y: { 
                        beginAtZero: true,
                        grid: { color: '#f1f5f9' },
                        ticks: { font: { family: 'Plus Jakarta Sans', size: 12 }, color: '#94a3b8' }
                    }
                }
            }
        });

        // Order Status Chart (Doughnut kiểu SaaS, bo góc)
        const ctxStatus = document.getElementById('orderStatusChart').getContext('2d');
        new Chart(ctxStatus, {
            type: 'doughnut',
            data: {
                labels: ['Chờ xử lý', 'Đang giao', 'Đã giao'],
                datasets: [{
                    data: [30, 20, 50],
                    backgroundColor: [
                        '#f59e0b', // Hổ phách (Amber)
                        '#6366f1', // Indigo hiện đại mềm mại hơn Gray cũ
                        '#10b981'  // Emerald mượt mà
                    ],
                    borderWidth: 4,
                    borderColor: '#ffffff',
                    hoverOffset: 4
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            boxWidth: 10,
                            usePointStyle: true,
                            pointStyle: 'circle',
                            font: { size: 12, family: 'Plus Jakarta Sans', weight: 600 },
                            padding: 20,
                            color: '#475569'
                        }
                    }
                },
                cutout: '75%' // Thu mỏng vòng tròn để giống giao diện SaaS hiện đại
            }
        });
    </script>
</body>
</html>