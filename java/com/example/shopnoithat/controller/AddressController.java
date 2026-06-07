package com.example.shopnoithat.controller;

import com.example.shopnoithat.service.ViettelPostService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/address")
public class AddressController {

    @Autowired
    private ViettelPostService viettelPostService;

    // ─────────────────────────────────────────
    // TỈNH
    // ─────────────────────────────────────────
    @GetMapping("/provinces")
    public String getProvinces() {
        return viettelPostService.getProvinces();
    }

    // ─────────────────────────────────────────
    // HUYỆN
    // ─────────────────────────────────────────
    @GetMapping("/districts")
    public String getDistricts(@RequestParam("provinceId") Long provinceId) {
        return viettelPostService.getDistricts(provinceId);
    }

    // ─────────────────────────────────────────
    // XÃ
    // ─────────────────────────────────────────
    @GetMapping("/wards")
    public String getWards(@RequestParam("districtId") Long districtId) {
        return viettelPostService.getWards(districtId);
    }

    // ─────────────────────────────────────────
    // TÍNH PHÍ SHIP
    // Sender lấy từ application.properties (không cần truyền lên)
    // Client chỉ cần gửi: receiverProvinceId, receiverDistrictId,
    //                      productWeight, productPrice
    // ─────────────────────────────────────────
    @PostMapping("/shipping-fee")
    public ResponseEntity<String> getShippingFee(@RequestBody ShippingFeeRequest req) {

        if (req.getReceiverProvinceId() == null || req.getReceiverProvinceId() == 0
                || req.getReceiverDistrictId() == null || req.getReceiverDistrictId() == 0) {
            return ResponseEntity.badRequest()
                    .body("{\"error\":\"Vui lòng chọn tỉnh/thành và quận/huyện\"}");
        }

        try {
            String result = viettelPostService.calculateShippingFee(
                    req.getReceiverProvinceId(),
                    req.getReceiverDistrictId(),
                    req.getProductWeight(),
                    req.getProductPrice()
            );

            if (result == null || result.isBlank()) {
                return ResponseEntity.status(500)
                        .body("{\"error\":\"Không tính được phí vận chuyển\"}");
            }

            return ResponseEntity.ok(result);

        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(500)
                    .body("{\"error\":\"Lỗi ViettelPost API: " + e.getMessage() + "\"}");
        }
    }

    // ─────────────────────────────────────────
    // DTO — chỉ cần thông tin người NHẬN
    // Sender đã được cấu hình sẵn trong application.properties
    // ─────────────────────────────────────────
    public static class ShippingFeeRequest {

        private Long receiverProvinceId;
        private Long receiverDistrictId;
        private int  productWeight;
        private long productPrice;

        public Long getReceiverProvinceId() { return receiverProvinceId; }
        public void setReceiverProvinceId(Long receiverProvinceId) {
            this.receiverProvinceId = receiverProvinceId;
        }

        public Long getReceiverDistrictId() { return receiverDistrictId; }
        public void setReceiverDistrictId(Long receiverDistrictId) {
            this.receiverDistrictId = receiverDistrictId;
        }

        public int getProductWeight() { return productWeight; }
        public void setProductWeight(int productWeight) {
            this.productWeight = productWeight;
        }

        public long getProductPrice() { return productPrice; }
        public void setProductPrice(long productPrice) {
            this.productPrice = productPrice;
        }
    }
}