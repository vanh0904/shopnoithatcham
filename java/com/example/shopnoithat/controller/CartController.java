package com.example.shopnoithat.controller;

import com.example.shopnoithat.entity.CartItem;
import com.example.shopnoithat.entity.Coupon;
import com.example.shopnoithat.entity.Product;
import com.example.shopnoithat.service.CartService;
import com.example.shopnoithat.service.CategoryService;
import com.example.shopnoithat.service.ProductService;
import com.example.shopnoithat.service.CouponService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Controller
public class CartController {

    @Autowired private ProductService   productService;
    @Autowired private CategoryService categoryService;
    @Autowired private CartService      cartService;
    @Autowired private CouponService    couponService;

    private void clearCoupon(HttpSession session) {
        session.removeAttribute("discount");
        session.removeAttribute("couponCode");
        session.removeAttribute("couponMessage");
        session.removeAttribute("couponSuccess");
    }

    // ── XEM GIỎ ───────────────────────────────────────────────────────
    @GetMapping("/cart")
    public String viewCart(Model model, HttpSession session) {
        model.addAttribute("categories", categoryService.findAll());

        Map<Long, Integer> cartMap = cartService.getCart(session);
        List<CartItem> cart = new ArrayList<>();
        double total = 0;

        for (Map.Entry<Long, Integer> entry : cartMap.entrySet()) {
            Product product = productService.findById(entry.getKey());
            if (product == null) continue;
            CartItem item = new CartItem(product, entry.getValue());
            total += item.getSubTotal();
            cart.add(item);
        }

        Double discount   = (Double) session.getAttribute("discount");
        if (discount == null) discount = 0.0;
        double finalTotal = Math.max(0, total - discount);

        model.addAttribute("cart",       cart);
        model.addAttribute("total",      total);
        model.addAttribute("discount",   discount);
        model.addAttribute("finalTotal", finalTotal);
        model.addAttribute("couponMessage", session.getAttribute("couponMessage"));
        model.addAttribute("couponSuccess", session.getAttribute("couponSuccess"));
        model.addAttribute("couponCode",    session.getAttribute("couponCode"));

        // Xóa flash message sau khi đọc
        session.removeAttribute("couponMessage");
        session.removeAttribute("couponSuccess");

        return "user/cart";
    }

    // ── THÊM GIỎ (HÀM CŨ - NHẬN THEO PHƯƠNG THỨC POST) ──────────────────────
    @PostMapping("/cart/add")
    public String addToCartPost(@RequestParam Long productId,
                               @RequestParam(defaultValue = "1") int quantity,
                               HttpSession session) {
        return executeAddToCart(productId, quantity, session);
    }

    // ── THÊM GIỎ (HÀM MỚI BỔ SUNG - SỬA LỖI 405 BẰNG CÁCH NHẬN THEO PHƯƠNG THỨC GET) ──
    @GetMapping("/cart/add")
    public String addToCartGet(@RequestParam Long productId,
                              @RequestParam(defaultValue = "1") int quantity,
                              HttpSession session) {
        return executeAddToCart(productId, quantity, session);
    }

    // ── TRUNG GIAN XỬ LÝ LOGIC (Giữ nguyên gốc 100% logic của bạn) ──────────────
    private String executeAddToCart(Long productId, int quantity, HttpSession session) {
        Product product = productService.findById(productId);
        if (product == null) return "redirect:/products";
        if (product.getStock() < quantity) {
            session.setAttribute("error", "Không đủ hàng trong kho!");
            return "redirect:/product/" + productId;
        }
        cartService.addToCart(productId, quantity, session);
        // BUG FIX: Giỏ thay đổi → reset coupon (tổng tiền đã thay đổi)
        clearCoupon(session);
        return "redirect:/cart";
    }

    // ── UPDATE GIỎ ────────────────────────────────────────────────────
    @PostMapping("/cart/update")
    public String updateCart(@RequestParam Long productId,
                             @RequestParam int quantity,
                             HttpSession session) {
        if (quantity <= 0) {
            cartService.remove(productId, session);
        } else {
            Product product = productService.findById(productId);
            if (product != null && product.getStock() < quantity) {
                session.setAttribute("error", "Vượt tồn kho!");
                return "redirect:/cart";
            }
            cartService.update(productId, quantity, session);
        }
        // BUG FIX: Giỏ thay đổi → reset coupon
        clearCoupon(session);
        return "redirect:/cart";
    }

    // ── XOÁ KHỎI GIỎ ─────────────────────────────────────────────────
    @GetMapping("/cart/remove/{productId}")
    public String removeFromCart(@PathVariable Long productId, HttpSession session) {
        cartService.remove(productId, session);
        // BUG FIX: Giỏ thay đổi → reset coupon
        clearCoupon(session);
        return "redirect:/cart";
    }

    // ── ÁP DỤNG COUPON ───────────────────────────────────────────────
    @PostMapping("/cart/apply-coupon")
    public String applyCoupon(@RequestParam String couponCode, HttpSession session) {

        Coupon coupon = couponService.findByCode(couponCode);

        if (coupon == null) {
            clearCoupon(session);
            session.setAttribute("couponMessage", "Mã giảm giá không tồn tại!");
            session.setAttribute("couponSuccess", false);
            return "redirect:/cart";
        }
        if (!coupon.isActive()) {
            clearCoupon(session);
            session.setAttribute("couponMessage", "Mã đã bị vô hiệu hóa!");
            session.setAttribute("couponSuccess", false);
            return "redirect:/cart";
        }
        if (coupon.getExpiryDate() != null && coupon.getExpiryDate().before(new Date())) {
            clearCoupon(session);
            session.setAttribute("couponMessage", "Mã đã hết hạn!");
            session.setAttribute("couponSuccess", false);
            return "redirect:/cart";
        }
        if (coupon.getQuantity() != null && coupon.getQuantity() <= 0) {
            clearCoupon(session);
            session.setAttribute("couponMessage", "Mã đã hết lượt sử dụng!");
            session.setAttribute("couponSuccess", false);
            return "redirect:/cart";
        }

        // BUG FIX: Đọc từ Map<Long,Integer> thay vì List<CartItem>
        Map<Long, Integer> cartMap = cartService.getCart(session);
        if (cartMap == null || cartMap.isEmpty()) {
            session.setAttribute("couponMessage", "Giỏ hàng đang trống!");
            session.setAttribute("couponSuccess", false);
            return "redirect:/cart";
        }

        double total = 0;
        for (Map.Entry<Long, Integer> entry : cartMap.entrySet()) {
            Product product = productService.findById(entry.getKey());
            if (product != null) {
                total += product.getPrice() * entry.getValue();
            }
        }

        double discount = total * (coupon.getDiscountPercent() / 100.0);

        session.setAttribute("discount",    discount);
        session.setAttribute("couponCode",  couponCode);
        session.setAttribute("couponMessage",
                "Áp dụng thành công! Giảm " + coupon.getDiscountPercent() + "%");
        session.setAttribute("couponSuccess", true);

        return "redirect:/cart";
    }
}