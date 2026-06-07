package com.example.shopnoithat.service;

import java.util.HashMap;
import java.util.Map;

import org.springframework.stereotype.Service;

import jakarta.servlet.http.HttpSession;

@Service
public class CartService {

    public Map<Long, Integer> getCart(HttpSession session) {
        Map<Long, Integer> cart = (Map<Long, Integer>) session.getAttribute("cart");

        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute("cart", cart);
        }

        return cart;
    }

    // ✅ thêm sản phẩm
    public void addToCart(Long productId, int quantity, HttpSession session) {
        Map<Long, Integer> cart = getCart(session);

        cart.put(productId, cart.getOrDefault(productId, 0) + quantity);

        session.setAttribute("cart", cart);
    }

    // ✅ cập nhật số lượng
    public void update(Long productId, int quantity, HttpSession session) {
        Map<Long, Integer> cart = getCart(session);

        if (quantity <= 0) {
            cart.remove(productId);
        } else {
            cart.put(productId, quantity);
        }

        session.setAttribute("cart", cart);
    }

    // ✅ xóa sản phẩm
    public void remove(Long productId, HttpSession session) {
        Map<Long, Integer> cart = getCart(session);

        cart.remove(productId);

        session.setAttribute("cart", cart);
    }

    // ✅ clear cart (dùng khi checkout xong)
    public void clear(HttpSession session) {
        session.removeAttribute("cart");
    }
}