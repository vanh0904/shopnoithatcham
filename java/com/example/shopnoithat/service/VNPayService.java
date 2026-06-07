package com.example.shopnoithat.service;

import com.example.shopnoithat.config.VNPayConfig;
import com.example.shopnoithat.entity.Order;
import com.example.shopnoithat.util.VNPayUtil;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.*;

@Service
public class VNPayService {

    @Autowired
    private VNPayConfig vnPayConfig;

    public String createPaymentUrl(Order order, HttpServletRequest request) {
        try {

            String vnp_TxnRef = String.valueOf(order.getId());
            String vnp_OrderInfo = "Thanh toan don hang " + order.getId();

            // Lấy IP client
            String ipAddr = request.getHeader("X-FORWARDED-FOR");

            if (ipAddr != null && !ipAddr.isEmpty()) {
                ipAddr = ipAddr.split(",")[0].trim();
            }

            if (ipAddr == null || ipAddr.isEmpty()) {
                ipAddr = request.getRemoteAddr();
            }

            if ("0:0:0:0:0:0:0:1".equals(ipAddr) || "::1".equals(ipAddr)) {
                ipAddr = "127.0.0.1";
            }

            // VNPay yêu cầu x100
            long amount = (long) (order.getTotalAmount() * 100);

            Map<String, String> vnpParams = new TreeMap<>();

            vnpParams.put("vnp_Version", "2.1.0");
            vnpParams.put("vnp_Command", "pay");
            vnpParams.put("vnp_TmnCode", vnPayConfig.vnp_TmnCode);
            vnpParams.put("vnp_Amount", String.valueOf(amount));
            vnpParams.put("vnp_CurrCode", "VND");

            vnpParams.put("vnp_TxnRef", vnp_TxnRef);
            vnpParams.put("vnp_OrderInfo", vnp_OrderInfo);
            vnpParams.put("vnp_OrderType", "other");

            vnpParams.put("vnp_Locale", "vn");
            vnpParams.put("vnp_ReturnUrl", vnPayConfig.vnp_ReturnUrl);
            vnpParams.put("vnp_IpAddr", ipAddr);

            Calendar cal = Calendar.getInstance(TimeZone.getTimeZone("Asia/Ho_Chi_Minh"));

            SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
            formatter.setTimeZone(TimeZone.getTimeZone("Asia/Ho_Chi_Minh"));

            String createDate = formatter.format(cal.getTime());

            vnpParams.put("vnp_CreateDate", createDate);

            cal.add(Calendar.MINUTE, 15);

            String expireDate = formatter.format(cal.getTime());

            vnpParams.put("vnp_ExpireDate", expireDate);

            List<String> fieldNames = new ArrayList<>(vnpParams.keySet());

            Collections.sort(fieldNames);

            StringBuilder hashData = new StringBuilder();
            StringBuilder query = new StringBuilder();

            Iterator<String> itr = fieldNames.iterator();

            while (itr.hasNext()) {

                String fieldName = itr.next();
                String fieldValue = vnpParams.get(fieldName);

                if (fieldValue != null && !fieldValue.isEmpty()) {

                    hashData.append(fieldName);
                    hashData.append('=');
                    hashData.append(URLEncoder.encode(fieldValue, StandardCharsets.UTF_8));

                    query.append(URLEncoder.encode(fieldName, StandardCharsets.UTF_8));
                    query.append('=');
                    query.append(URLEncoder.encode(fieldValue, StandardCharsets.UTF_8));

                    if (itr.hasNext()) {
                        hashData.append('&');
                        query.append('&');
                    }
                }
            }

            String secureHash = VNPayUtil.hmacSHA512(
                    vnPayConfig.vnp_HashSecret,
                    hashData.toString()
            );

            query.append("&vnp_SecureHashType=HmacSHA512");
            query.append("&vnp_SecureHash=");
            query.append(secureHash);

            String paymentUrl = vnPayConfig.vnp_Url + "?" + query;

            System.out.println("PAYMENT URL:");
            System.out.println(paymentUrl);

            return paymentUrl;

        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("Lỗi tạo URL thanh toán VNPay");
        }
    }

    public boolean verifyCallback(Map<String, String[]> paramMap) {

        try {

            String receivedHash = "";

            Map<String, String> fields = new TreeMap<>();

            for (Map.Entry<String, String[]> entry : paramMap.entrySet()) {

                String fieldName = entry.getKey();
                String fieldValue = entry.getValue()[0];

                if ("vnp_SecureHashType".equals(fieldName)) {
                    continue;
                }

                if ("vnp_SecureHash".equals(fieldName)) {
                    receivedHash = fieldValue;
                    continue;
                }

                if (fieldValue != null && !fieldValue.isEmpty()) {
                    fields.put(fieldName, fieldValue);
                }
            }

            List<String> fieldNames = new ArrayList<>(fields.keySet());

            Collections.sort(fieldNames);

            StringBuilder hashData = new StringBuilder();

            Iterator<String> itr = fieldNames.iterator();

            while (itr.hasNext()) {

                String fieldName = itr.next();

                String fieldValue = fields.get(fieldName);

                hashData.append(fieldName);
                hashData.append('=');
                hashData.append(URLEncoder.encode(fieldValue, StandardCharsets.UTF_8));

                if (itr.hasNext()) {
                    hashData.append('&');
                }
            }

            String calculatedHash = VNPayUtil.hmacSHA512(
                    vnPayConfig.vnp_HashSecret,
                    hashData.toString()
            );

            System.out.println("CALCULATED HASH: " + calculatedHash);
            System.out.println("RECEIVED HASH: " + receivedHash);

            return calculatedHash.equalsIgnoreCase(receivedHash);

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}