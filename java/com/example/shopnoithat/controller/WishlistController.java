package com.example.shopnoithat.controller;

import com.example.shopnoithat.entity.Product;
import com.example.shopnoithat.entity.User;
import com.example.shopnoithat.entity.Wishlist;
import com.example.shopnoithat.repository.CategoryRepository;
import com.example.shopnoithat.repository.ProductRepository;
import com.example.shopnoithat.repository.WishlistRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class WishlistController {

    @Autowired
    private WishlistRepository wishlistRepository;

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    // Trang danh sách yêu thích
    @GetMapping("/wishlist")
    public String viewWishlist(Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }

        List<Wishlist> wishlists = wishlistRepository.findByUserIdOrderByAddedAtDesc(user.getId());
        model.addAttribute("wishlists", wishlists);
        model.addAttribute("categories", categoryRepository.findAll());
        
        // CẬP NHẬT: Đẩy số lượng vào session để header hiển thị đúng khi F5 trang này
        session.setAttribute("wishlistCount", wishlists.size());
        
        return "user/wishlist";
    }

    // Toggle thêm/xóa yêu thích (AJAX - trả về JSON)
    @PostMapping("/wishlist/toggle")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> toggleWishlist(
            @RequestParam Long productId,
            HttpSession session) {

        Map<String, Object> result = new HashMap<>();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            result.put("success", false);
            result.put("requireLogin", true);
            return ResponseEntity.ok(result);
        }

        Product product = productRepository.findById(productId).orElse(null);
        if (product == null) {
            result.put("success", false);
            return ResponseEntity.ok(result);
        }

        boolean alreadyWishlisted = wishlistRepository.existsByUserIdAndProductId(user.getId(), productId);

        if (alreadyWishlisted) {
            wishlistRepository.deleteByUserIdAndProductId(user.getId(), productId);
            result.put("wishlisted", false);
            result.put("message", "Đã xóa khỏi danh sách yêu thích");
        } else {
            Wishlist wishlist = new Wishlist();
            wishlist.setUser(user);
            wishlist.setProduct(product);
            wishlistRepository.save(wishlist);
            result.put("wishlisted", true);
            result.put("message", "Đã thêm vào danh sách yêu thích");
        }

        // CẬP NHẬT: Đếm số lượng, đồng thời lưu vào session và trả về qua AJAX
        long count = wishlistRepository.findByUserIdOrderByAddedAtDesc(user.getId()).size();
        session.setAttribute("wishlistCount", (int) count);
        
        result.put("success", true);
        result.put("wishlistCount", count); // Đồng bộ key tên biến trả về font-end
        return ResponseEntity.ok(result);
    }

    // Xóa khỏi wishlist (từ trang wishlist)
    @PostMapping("/wishlist/remove")
    public String removeFromWishlist(@RequestParam Long productId, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        wishlistRepository.deleteByUserIdAndProductId(user.getId(), productId);
        
        // CẬP NHẬT: Trừ bớt số lượng trong session sau khi xóa trực tiếp
        long count = wishlistRepository.findByUserIdOrderByAddedAtDesc(user.getId()).size();
        session.setAttribute("wishlistCount", (int) count);
        
        return "redirect:/wishlist";
    }
}