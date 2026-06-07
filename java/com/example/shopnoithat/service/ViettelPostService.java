package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.Shop;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.HashMap;
import java.util.Map;

@Service
public class ViettelPostService {

    @Value("${viettelpost.token}")
    private String token;

    @Value("${viettelpost.base-url}")
    private String baseUrl;

    @Value("${viettelpost.default-weight:500}")
    private int defaultWeight;

    private final RestTemplate restTemplate = new RestTemplate();

    private HttpHeaders getHeaders() {
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.set("Token", token);
        headers.set("Connection", "close");
        return headers;
    }

    // =========================================================
    // PROVINCES
    // =========================================================
    public String getProvinces() {
        try {
            return restTemplate.exchange(
                    baseUrl + "/categories/listProvinceNew",
                    HttpMethod.GET,
                    new HttpEntity<>(getHeaders()),
                    String.class
            ).getBody();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // =========================================================
    // DISTRICTS
    // =========================================================
    public String getDistricts(Long provinceId) {
        try {
            return restTemplate.exchange(
                    baseUrl + "/categories/listDistrict?provinceId=" + provinceId,
                    HttpMethod.GET,
                    new HttpEntity<>(getHeaders()),
                    String.class
            ).getBody();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // =========================================================
    // WARDS
    // =========================================================
    public String getWards(Long districtId) {
        try {
            return restTemplate.exchange(
                    baseUrl + "/categories/listWards?districtId=" + districtId,
                    HttpMethod.GET,
                    new HttpEntity<>(getHeaders()),
                    String.class
            ).getBody();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // =========================================================
    // TÍNH PHÍ SHIP
    // =========================================================
    public String calculateShippingFee(
            Long receiverProvinceId,
            Long receiverDistrictId,
            int productWeight,
            long productPrice
    ) {
        try {
            Map<String, Object> body = new HashMap<>();
            body.put("PRODUCT_WEIGHT",    productWeight);
            body.put("PRODUCT_PRICE",     productPrice);
            body.put("MONEY_COLLECTION",  0);
            body.put("ORDER_SERVICE",     "VCN");
            body.put("PRODUCT_TYPE",      "HH");
            body.put("NATIONAL_TYPE",     1);
            body.put("RECEIVER_PROVINCE", receiverProvinceId);
            body.put("RECEIVER_DISTRICT", receiverDistrictId);

            return restTemplate.postForEntity(
                    baseUrl + "/order/getPriceAll",
                    new HttpEntity<>(body, getHeaders()),
                    String.class
            ).getBody();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // =========================================================
    // TẠO ĐƠN HÀNG - SỬ DỤNG SHOP ĐỘNG ĐƯỢC CHỌN
    // =========================================================
    public String createViettelOrder(
            String orderNumber,
            Shop shop, // Thêm đối tượng Shop đại diện cho kho xuất hàng làm người gửi
            String receiverFullName,
            String receiverPhone,
            String receiverAddress,
            Integer receiverProvince,
            Integer receiverDistrict,
            Integer receiverWard,
            String productName,
            long orderValue,
            long moneyCollection,
            String serviceCode
    ) {
        try {
            Map<String, Object> body = new HashMap<>();

            body.put("ORDER_NUMBER",    orderNumber);
            body.put("GROUPADDRESS_ID", 0);
            body.put("CUS_ID",          0);
            body.put("DELIVERY_DATE",   "");

            // SENDER — Lấy động hoàn toàn từ Đối tượng Shop truyền vào
            body.put("SENDER_FULLNAME", shop.getName());
            body.put("SENDER_PHONE",    shop.getPhone());
            body.put("SENDER_ADDRESS",  shop.getAddress());
            body.put("SENDER_PROVINCE", shop.getProvinceId());
            body.put("SENDER_DISTRICT", shop.getDistrictId());
            body.put("SENDER_WARD",     shop.getWardId());

            // RECEIVER
            body.put("RECEIVER_FULLNAME", receiverFullName);
            body.put("RECEIVER_PHONE",    receiverPhone);
            body.put("RECEIVER_ADDRESS",  receiverAddress);
            body.put("RECEIVER_PROVINCE", receiverProvince);
            body.put("RECEIVER_DISTRICT", receiverDistrict);
            body.put("RECEIVER_WARD",     receiverWard);

            // PRODUCT
            body.put("PRODUCT_NAME",        productName);
            body.put("PRODUCT_DESCRIPTION", productName);
            body.put("PRODUCT_QUANTITY",    1);
            body.put("PRODUCT_PRICE",       orderValue);
            body.put("PRODUCT_WEIGHT",      defaultWeight);
            body.put("PRODUCT_TYPE",        "HH");
            body.put("NATIONAL_TYPE",       1);

            // PAYMENT
            body.put("MONEY_COLLECTION", moneyCollection);
            body.put("ORDER_PAYMENT",       3);

            // SERVICE
            body.put("ORDER_SERVICE", serviceCode);

            System.out.println("===== BODY GỬI VIETTEL =====");
            System.out.println(body);

            ResponseEntity<String> response = restTemplate.postForEntity(
                    baseUrl + "/order/createOrder",
                    new HttpEntity<>(body, getHeaders()),
                    String.class
            );

            System.out.println("===== RESPONSE VIETTEL =====");
            System.out.println(response.getBody());

            return response.getBody();

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}