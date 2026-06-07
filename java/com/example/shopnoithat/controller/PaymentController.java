package com.example.shopnoithat.controller;

import com.example.shopnoithat.entity.Order;
import com.example.shopnoithat.service.OrderService;
import com.example.shopnoithat.service.VNPayService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;


@Controller
@RequestMapping("/payment")
public class PaymentController {

    @Autowired
    private OrderService orderService;

    @Autowired
    private VNPayService vnPayService;

    /**
     * VNPay gọi callback về đây sau khi thanh toán.
     * URL này phải khớp với vnpay.return-url trong application.properties.
     */
    @GetMapping("/vnpay-return")
    public String vnpayReturn(HttpServletRequest request, Model model) {

        // ── BUG FIX: Verify chữ ký trước ──────────────────────────────
        boolean valid = vnPayService.verifyCallback(request.getParameterMap());
        if (!valid) {
            model.addAttribute("error", "Chữ ký không hợp lệ. Giao dịch có thể bị giả mạo!");
            return "user/payment-failed";
        }

        String responseCode = request.getParameter("vnp_ResponseCode");
        String txnRef       = request.getParameter("vnp_TxnRef");
        String amountStr    = request.getParameter("vnp_Amount");

        // ── BUG FIX: Parse Long an toàn ──────────────────────────────
        Long orderId = null;
        try {
            orderId = Long.parseLong(txnRef);
        } catch (NumberFormatException e) {
            model.addAttribute("error", "Mã đơn hàng không hợp lệ.");
            return "user/payment-failed";
        }

        Order order = orderService.findById(orderId).orElse(null);

        if (order != null) {
            if ("00".equals(responseCode)) {
                order.setStatus("PAID");
            } else {
                order.setStatus("FAILED");
            }
            orderService.save(order);
        }

        // Tính amount thực (VNPay gửi *100)
        double amount = 0;
        try {
            amount = Long.parseLong(amountStr) / 100.0;
        } catch (Exception ignored) {}

        model.addAttribute("orderId",       orderId);
        model.addAttribute("amount",        amount);
        model.addAttribute("responseCode",  responseCode);
        model.addAttribute("order",         order);

        if ("00".equals(responseCode)) {
            return "user/order-success";
        } else {
            return "user/payment-failed";
        }
    }
}
