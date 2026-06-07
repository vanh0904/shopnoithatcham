<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${product != null ? 'Sửa' : 'Thêm'} Sản phẩm - CHẠM</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
    </style>
</head>
<body class="bg-gray-50 flex min-h-screen text-gray-800">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="products"/>
    </jsp:include>

    <main class="flex-1 p-8 overflow-y-auto">
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/header.jsp">
            <jsp:param name="title" value="${product != null ? 'Chỉnh sửa Sản Phẩm' : 'Thêm Sản Phẩm Mới'}" />
            <jsp:param name="subtitle" value="Cập nhật thông tin hình ảnh, giá cả và số lượng hàng hóa lưu kho tại CHẠM" />
            <jsp:param name="actionUrl" value="/admin/products" />
            <jsp:param name="actionText" value="Quay lại danh sách" />
        </jsp:include>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8 max-w-5xl mt-6">
            <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 lg:col-span-2">
                <form action="/admin/products/save" method="post" enctype="multipart/form-data" class="space-y-5">
                    <input type="hidden" name="id" value="${product.id}">
                    
                    <div>
                        <label class="block text-sm font-semibold text-gray-700 mb-2">Tên sản phẩm nội thất</label>
                        <input type="text" name="name" value="${product.name}" placeholder="Ví dụ: Sofa Băng Đôi Hiện Đại" required 
                               class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 focus:outline-none transition-all">
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                        <div>
                            <label class="block text-sm font-semibold text-gray-700 mb-2">Giá bán gốc (đ)</label>
                            <input type="number" name="basePrice" 
                                   value="${product != null && product.isOnSale() ? product.beforeSalePrice : product.price}" 
                                   placeholder="Giá bán thông thường" required min="0"
                                   class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 focus:outline-none transition-all font-semibold text-amber-600">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-gray-700 mb-2">Số lượng tồn kho</label>
                            <input type="number" name="stock" value="${product != null ? product.stock : 0}" required min="0"
                                   class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 focus:outline-none transition-all font-mono">
                        </div>
                        <div>
                            <label class="block text-sm font-semibold text-gray-700 mb-2">Danh mục phân loại</label>
                            <select name="category.id" required 
                                    class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 focus:outline-none transition-all cursor-pointer">
                                <c:forEach var="cat" items="${categories}">
                                    <option value="${cat.id}" ${product != null && product.category.id == cat.id ? 'selected' : ''}>${cat.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <div>
                        <label class="block text-sm font-semibold text-gray-700 mb-2">Giá khuyến mại / Sau giảm (đ) <span class="text-xs font-normal text-gray-400">(Để trống nếu không giảm giá)</span></label>
                        <input type="number" name="salePrice" 
                               value="${product != null && product.isOnSale() ? product.price : ''}" 
                               placeholder="Nhập giá thấp hơn giá gốc để kích hoạt nhãn 🔥 SALE" min="0"
                               class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-red-500/20 focus:border-red-500 focus:outline-none transition-all font-semibold text-red-600">
                    </div>

                    <div>
                        <label class="block text-sm font-semibold text-gray-700 mb-2">Hình ảnh sản phẩm</label>
                        <div class="flex flex-col items-center justify-center border-2 border-dashed border-gray-200 rounded-xl p-6 bg-gray-50 hover:bg-amber-50/10 transition-all relative group">
                            <div class="text-center" id="upload-instruction">
                                <i class="fas fa-cloud-upload-alt text-4xl text-gray-400 group-hover:text-amber-500 transition-colors mb-2 block"></i>
                                <span class="text-sm font-medium text-gray-700 block">Nhấp để chọn tệp hình ảnh</span>
                                <span class="text-xs text-gray-400 block mt-1">Chấp nhận định dạng PNG, JPG, JPEG từ thiết bị của bạn</span>
                            </div>
                            <input type="file" name="imageFile" id="product-file-input" accept="image/*" class="absolute inset-0 w-full h-full opacity-0 cursor-pointer">
                        </div>
                        <input type="hidden" name="image" value="${product.image}">
                    </div>

                    <div>
                        <label class="block text-sm font-semibold text-gray-700 mb-2">Mô tả chi tiết sản phẩm và kích thước</label>
                        <textarea name="description" rows="4" placeholder="Mô tả chất liệu khung gỗ, nệm mút, kích thước dài x rộng x cao..." required 
                                  class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 focus:outline-none transition-all leading-relaxed">${product.description}</textarea>
                    </div>

                    <div class="pt-2">
                        <button type="submit" class="inline-flex items-center gap-2 bg-amber-600 text-white font-semibold px-6 py-3 rounded-xl hover:bg-amber-700 shadow-md shadow-amber-100 transition duration-150 text-sm">
                            <i class="fas fa-save"></i> Hoàn tất và Lưu sản phẩm
                        </button>
                    </div>
                </form>
            </div>

            <div class="space-y-6">
                <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-5 flex flex-col items-center justify-center">
                    <h3 class="text-sm font-semibold text-gray-400 mb-4 self-start flex items-center gap-1.5">
                        <i class="fas fa-eye"></i> Hình ảnh hiển thị thực tế
                    </h3>
                    
                    <div class="w-full aspect-square rounded-xl overflow-hidden bg-gray-50 border border-gray-100 shadow-inner flex items-center justify-center relative group">
                        <img id="product-preview-img" src="${not empty product.image ? product.image : ''}" 
                             class="w-full h-full object-cover transition-transform duration-300 group-hover:scale-105 ${empty product.image ? 'hidden' : ''}">
                        
                        <div id="image-placeholder" class="text-center p-4 ${not empty product.image ? 'hidden' : ''}">
                            <i class="fas fa-couch text-4xl text-gray-300 mb-2 block"></i>
                            <span class="text-xs text-gray-400 block">Hình ảnh bạn chọn từ máy tính sẽ xem trước tại đây</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script>
        const fileInput = document.getElementById('product-file-input');
        const previewImg = document.getElementById('product-preview-img');
        const placeholder = document.getElementById('image-placeholder');
        const instruction = document.getElementById('upload-instruction');

        fileInput.addEventListener('change', function() {
            const file = this.files[0];
            if (file) {
                const reader = new FileReader();
                
                reader.onload = function(e) {
                    previewImg.src = e.target.result;
                    previewImg.classList.remove('hidden');
                    placeholder.classList.add('hidden');
                    
                    instruction.querySelector('span').innerText = "Đã chọn: " + file.name;
                    instruction.querySelector('i').className = "fas fa-check-circle text-4xl text-green-500 mb-2 block";
                }
                
                reader.readAsDataURL(file);
            }
        });
    </script>
</body>
</html>