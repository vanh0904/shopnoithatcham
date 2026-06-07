<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${shopAddress != null && shopAddress.id != null ? 'Sửa' : 'Thêm'} Shop - CHẠM</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap');
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
        #admin-map { width: 100%; height: 320px; border-radius: 12px; z-index: 0; }
        .map-control-btn {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 8px 14px; font-size: 13px; font-weight: 600;
            border-radius: 8px; cursor: pointer; transition: all 0.2s;
        }
    </style>
</head>
<body class="bg-gray-50 flex min-h-screen text-gray-800">

    <jsp:include page="/WEB-INF/jsp/admin/layout/sidebar.jsp">
        <jsp:param name="active" value="shop-addresses"/>
    </jsp:include>

    <main class="flex-1 p-8 overflow-y-auto">
        
        <jsp:include page="/WEB-INF/jsp/admin/layout/header.jsp">
            <jsp:param name="title" value="${shopAddress != null && shopAddress.id != null ? 'Chỉnh sửa Shop' : 'Thêm Shop Mới'}" />
            <jsp:param name="subtitle" value="Cấu hình thông tin chi nhánh và địa chỉ giao nhận cho cửa hàng CHẠM." />
            <jsp:param name="actionUrl" value="/admin/shop-addresses" />
            <jsp:param name="actionText" value="Quay lại danh sách" />
        </jsp:include>

        <form action="/admin/shop-addresses/save" method="post" id="shopAddressForm" class="grid grid-cols-1 lg:grid-cols-3 gap-8 max-w-5xl mt-6">
            
            <input type="hidden" name="id" value="${shopAddress.id}">
            
            <%-- ĐÃ SỬA: Để trống value, chỉ dùng làm công cụ nhận tọa độ tạm thời cho JS xử lý --%>
            <input type="hidden" name="latitude" id="latitude" value="">
            <input type="hidden" name="longitude" id="longitude" value="">

            <%-- ── CỘT TRÁI: THÔNG TIN CHI NHÁNH & ĐỊA CHÍNH ── --%>
            <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 lg:col-span-2 space-y-5">
                
                <div class="grid grid-cols-1 gap-5 md:grid-cols-2">
                    <div>
                        <label class="block text-sm font-semibold text-gray-700 mb-2">Tên cửa hàng / chi nhánh <span class="text-red-500">*</span></label>
                        <input type="text" name="name" value="${shopAddress.name}" placeholder="Ví dụ: CHẠM Nội Thất - Chi nhánh Huế" required 
                               class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 focus:outline-none transition-all">
                    </div>

                    <div>
                        <label class="block text-sm font-semibold text-gray-700 mb-2">Số điện thoại liên hệ <span class="text-red-500">*</span></label>
                        <input type="text" name="phone" value="${shopAddress.phone}" placeholder="Ví dụ: 0899241225" required 
                               class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 focus:outline-none transition-all">
                    </div>
                </div>

                <hr class="border-gray-100 my-2">
                <h4 class="text-xs font-bold text-amber-600 uppercase tracking-wider">📍 Thông tin địa chính hành chính</h4>

                <div class="grid grid-cols-1 gap-4 md:grid-cols-3">
                    <div>
                        <label class="block text-sm font-semibold text-gray-700 mb-2">Tỉnh / Thành phố <span class="text-red-500">*</span></label>
                        <select id="province" class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 focus:outline-none transition-all cursor-pointer">
                            <option value="">-- Chọn Tỉnh/TP --</option>
                        </select>
                        <input type="hidden" name="provinceId" id="provinceId" value="${shopAddress.provinceId != null ? shopAddress.provinceId : 0}">
                    </div>

                    <div>
                        <label class="block text-sm font-semibold text-gray-700 mb-2">Quận / Huyện <span class="text-red-500">*</span></label>
                        <select id="district" class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 focus:outline-none transition-all cursor-pointer">
                            <option value="">-- Chọn Quận/Huyện --</option>
                        </select>
                        <input type="hidden" name="districtId" id="districtId" value="${shopAddress.districtId != null ? shopAddress.districtId : 0}">
                    </div>

                    <div>
                        <label class="block text-sm font-semibold text-gray-700 mb-2">Phường / Xã <span class="text-red-500">*</span></label>
                        <select id="ward" class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 focus:outline-none transition-all cursor-pointer">
                            <option value="">-- Chọn Phường/Xã --</option>
                        </select>
                        <input type="hidden" name="wardId" id="wardId" value="${shopAddress.wardId != null ? shopAddress.wardId : 0}">
                    </div>
                </div>

                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-2">Địa chỉ chi tiết (Số nhà, tên đường...) <span class="text-red-500">*</span></label>
                    <textarea name="address" id="addressDetail" rows="3" placeholder="Ví dụ: 143 Trường Chinh" required 
                              class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 text-sm text-gray-900 focus:bg-white focus:ring-2 focus:ring-amber-500/20 focus:border-amber-500 focus:outline-none transition-all leading-relaxed">${shopAddress.address}</textarea>
                </div>

                <div class="pt-2">
                    <button type="submit" class="inline-flex items-center gap-2 bg-amber-600 text-white font-semibold px-6 py-3 rounded-xl hover:bg-amber-700 shadow-md shadow-amber-100 transition duration-150 text-sm">
                        <i class="fas fa-save"></i> Lưu thông tin shop
                    </button>
                </div>
            </div>

            <%-- ── CỘT PHẢI: BẢN ĐỒ TƯƠNG TÁC ĐỊNH VỊ ── --%>
            <div class="space-y-6">
                <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-5 flex flex-col">
                    <h3 class="text-sm font-semibold text-gray-700 mb-3 flex items-center gap-1.5">
                        <i class="fas fa-map-marked-alt text-amber-500"></i> Bản đồ định vị bưu cục gốc
                    </h3>
                    
                    <div id="admin-map" class="border border-gray-200 shadow-inner mb-3"></div>
                    
                    <div id="geo-status-box" class="p-3 bg-emerald-50 border border-emerald-100 rounded-xl text-xs text-emerald-800 hidden mb-3 leading-relaxed">
                        <strong class="block mb-0.5"><i class="fas fa-check-circle text-emerald-500"></i> Hệ thống nhận diện:</strong>
                        <span id="geo-status-text">Đang định vị dữ liệu vệ tinh...</span>
                    </div>

                    <div class="flex gap-2 w-full">
                        <button type="button" id="locateShop" class="map-control-btn flex-1 bg-blue-50 text-blue-600 hover:bg-blue-100">
                            <i class="fas fa-satellite-dish"></i> Vị trí hiện tại
                        </button>
                        <button type="button" id="clearShopMarker" class="map-control-btn bg-gray-100 text-gray-600 hover:bg-gray-200 hidden">
                            <i class="fas fa-times"></i> Xóa ghim
                        </button>
                    </div>
                </div>
            </div>
            
        </form>
    </main>

    <script>
        const provinceEl = document.getElementById('province');
        const districtEl = document.getElementById('district');
        const wardEl     = document.getElementById('ward');
        
        const hProvinceId = document.getElementById('provinceId');
        const hDistrictId = document.getElementById('districtId');
        const hWardId     = document.getElementById('wardId');
        const addressDetail = document.getElementById('addressDetail');

        const initProvinceId = parseInt(hProvinceId.value) || 0;
        const initDistrictId = parseInt(hDistrictId.value) || 0;
        const initWardId     = parseInt(hWardId.value) || 0;

        // ĐÃ SỬA: Map mặc định tập trung tại tọa độ Huế 
        const defaultLat = 16.4637;
        const defaultLng = 107.5908;

        const map = L.map('admin-map').setView([defaultLat, defaultLng], 13);
        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            attribution: '© OpenStreetMap'
        }).addTo(map);

        let marker = null;
        const pinIcon = L.divIcon({ html: '<div style="font-size:32px">📍</div>', className:'', iconAnchor:[16,32] });

        function setShopMarker(lat, lng, syncGeo = true) {
            document.getElementById('latitude').value = lat.toFixed(7);
            document.getElementById('longitude').value = lng.toFixed(7);

            if (marker) {
                marker.setLatLng([lat, lng]);
            } else {
                marker = L.marker([lat, lng], { icon: pinIcon, draggable: true }).addTo(map);
                marker.on('dragend', e => {
                    const p = e.target.getLatLng();
                    handleShopLocationSelected(p.lat, p.lng);
                });
            }
            map.setView([lat, lng], 16);
            document.getElementById('clearShopMarker').style.display = 'inline-flex';
            
            if (syncGeo) {
                handleShopLocationSelected(lat, lng);
            }
        }

        map.on('click', e => setShopMarker(e.latlng.lat, e.latlng.lng));

        document.getElementById('locateShop').addEventListener('click', function() {
            if (!navigator.geolocation) { alert('Trình duyệt không hỗ trợ GPS.'); return; }
            this.textContent = '⏳ Đang định vị...'; this.disabled = true;
            navigator.geolocation.getCurrentPosition(
                p => { 
                    setShopMarker(p.coords.latitude, p.coords.longitude); 
                    this.innerHTML = '<i class="fas fa-satellite-dish"></i> Vị trí hiện tại'; 
                    this.disabled = false; 
                },
                e => { 
                    alert('Không lấy được GPS tự động. Vui lòng click chọn trực tiếp trên bản đồ.'); 
                    this.innerHTML = '<i class="fas fa-satellite-dish"></i> Vị trí hiện tại'; 
                    this.disabled = false; 
                },
                { enableHighAccuracy: true, timeout: 10000 }
            );
        });

        document.getElementById('clearShopMarker').addEventListener('click', function() {
            if (marker) { map.removeLayer(marker); marker = null; }
            document.getElementById('latitude').value = '';
            document.getElementById('longitude').value = '';
            document.getElementById('geo-status-box').style.display = 'none';
            this.style.display = 'none';
        });

        function handleShopLocationSelected(lat, lng) {
            const statusBox = document.getElementById('geo-status-box');
            const statusTxt = document.getElementById('geo-status-text');
            statusBox.style.display = 'block';
            statusTxt.textContent = 'Đang phân tích địa chỉ vệ tinh...';

            fetch(`https://nominatim.openstreetmap.org/reverse?format=json&lat=${lat}&lon=${lng}&accept-language=vi`)
                .then(r => r.json())
                .then(data => {
                    statusTxt.textContent = data.display_name || 'Vị trí điểm đã ghim';
                    const addr = data.address;
                    if (!addr) return;

                    const road = addr.road || addr.suburb || addr.neighbourhood || '';
                    const hNum = addr.house_number || '';
                    if (road) addressDetail.value = (hNum ? hNum + ' ' : '') + road;

                    const geoCity = addr.city || addr.province || addr.state || '';
                    const geoDistrict = addr.district || addr.county || addr.suburb || '';
                    const geoWard = addr.ward || addr.suburb || addr.village || '';

                    syncMapToAdminDropdowns(geoCity, geoDistrict, geoWard);
                })
                .catch(err => {
                    console.error(err);
                    statusTxt.textContent = lat.toFixed(5) + ', ' + lng.toFixed(5);
                });
        }

        function normalizeStr(str) {
            if (!str) return '';
            return str.toLowerCase()
                      .replace(/tỉnh|thành phố|thành|phố|quận|huyện|thị xã|thị|phường|xã/g, '')
                      .replace(/\s+/g, '')
                      .trim();
        }

        async function syncMapToAdminDropdowns(cityText, districtText, wardText) {
            const cleanCity = normalizeStr(cityText);
            let targetProvinceOpt = null;

            for (let opt of provinceEl.options) {
                if (normalizeStr(opt.text).includes(cleanCity) || cleanCity.includes(normalizeStr(opt.text))) {
                    targetProvinceOpt = opt;
                    break;
                }
            }
            if (!targetProvinceOpt) return;

            provinceEl.value = targetProvinceOpt.value;
            hProvinceId.value = targetProvinceOpt.value;

            await loadDistricts(targetProvinceOpt.value);

            const cleanDist = normalizeStr(districtText);
            let targetDistOpt = null;
            for (let opt of districtEl.options) {
                if (normalizeStr(opt.text).includes(cleanDist) || cleanDist.includes(normalizeStr(opt.text))) {
                    targetDistOpt = opt;
                    break;
                }
            }
            if (!targetDistOpt) return;

            districtEl.value = targetDistOpt.value;
            hDistrictId.value = targetDistOpt.value;

            await loadWards(targetDistOpt.value);

            const cleanWard = normalizeStr(wardText);
            let targetWardOpt = null;
            for (let opt of wardEl.options) {
                if (normalizeStr(opt.text).includes(cleanWard) || cleanWard.includes(normalizeStr(opt.text))) {
                    targetWardOpt = opt;
                    break;
                }
            }
            if (targetWardOpt) {
                wardEl.value = targetWardOpt.value;
                hWardId.value = targetWardOpt.value;
            }
        }

        // TẢI DỮ LIỆU ĐỊA CHÍNH TUẦN TỰ
        fetch('/api/address/provinces')
            .then(r => r.json())
            .then(data => {
                const list = data.data || data;
                list.forEach(p => {
                    const name = p.PROVINCE_NAME || p.provinceName;
                    const id = p.PROVINCE_ID || p.provinceId;
                    const op = new Option(name, id);
                    provinceEl.add(op);
                });

                if (initProvinceId > 0) {
                    provinceEl.value = initProvinceId;
                    loadDistricts(initProvinceId).then(() => {
                        if (initDistrictId > 0) {
                            districtEl.value = initDistrictId;
                            loadWards(initDistrictId).then(() => {
                                if (initWardId > 0) {
                                    wardEl.value = initWardId;
                                }
                            });
                        }
                    });
                }
            });

        function loadDistricts(provinceId) {
            return new Promise((resolve, reject) => {
                hProvinceId.value = provinceId;
                districtEl.innerHTML = '<option value="">-- Chọn Quận/Huyện --</option>';
                wardEl.innerHTML     = '<option value="">-- Chọn Phường/Xã --</option>';
                hDistrictId.value = '0';
                hWardId.value = '0';

                if (!provinceId || provinceId === '0') { resolve(); return; }

                fetch('/api/address/districts?provinceId=' + provinceId)
                    .then(r => r.json())
                    .then(data => {
                        const list = data.data || data;
                        list.forEach(d => {
                            const name = d.DISTRICT_NAME || d.districtName;
                            const id = d.DISTRICT_ID || d.districtId;
                            const op = new Option(name, id);
                            districtEl.add(op);
                        });
                        resolve();
                    })
                    .catch(err => reject(err));
            });
        }

        function loadWards(districtId) {
            return new Promise((resolve, reject) => {
                hDistrictId.value = districtId;
                wardEl.innerHTML = '<option value="">-- Chọn Phường/Xã --</option>';
                hWardId.value = '0';

                if (!districtId || districtId === '0') { resolve(); return; }

                fetch('/api/address/wards?districtId=' + districtId)
                    .then(r => r.json())
                    .then(data => {
                        const list = data.data || data;
                        list.forEach(w => {
                            const name = w.WARDS_NAME || w.wardsName;
                            const id = w.WARDS_ID || w.wardsId;
                            const op = new Option(name, id);
                            wardEl.add(op);
                        });
                        resolve();
                    })
                    .catch(err => reject(err));
            });
        }

        provinceEl.addEventListener('change', function () {
            loadDistricts(this.value);
        });

        districtEl.addEventListener('change', function () {
            loadWards(this.value);
        });

        wardEl.addEventListener('change', function () {
            hWardId.value = this.value || '0';
        });
    </script>
</body>
</html>