package com.example.shopnoithat.controller;

import com.example.shopnoithat.entity.Product;
import com.example.shopnoithat.entity.ProductReview;
import com.example.shopnoithat.entity.User; // Bổ sung import Entity User nếu chưa có
import com.example.shopnoithat.service.CategoryService;
import com.example.shopnoithat.service.ProductService;
import com.example.shopnoithat.service.ProductReviewService; 
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping; // Bổ sung annotation xử lý Form POST
import org.springframework.web.bind.annotation.RequestParam;
import jakarta.servlet.http.HttpSession; // Bổ sung HttpSession để lấy thông tin đăng nhập

import java.util.List;
import java.util.stream.Collectors;

@Controller
public class ProductController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;

    @Autowired
    private ProductReviewService productReviewService; 

    @GetMapping("/products")
    public String list(@RequestParam(required = false) Long categoryId, 
                       @RequestParam(required = false) String keyword, 
                       @RequestParam(required = false) String priceRange,
                       @RequestParam(required = false) String sort,
                       @RequestParam(defaultValue = "1") int page,
                       Model model) {
        final int PAGE_SIZE = 9;
        int pageIndex = Math.max(page - 1, 0);
        
        List<Product> products;
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            products = productService.findByNameContainingIgnoreCase(keyword.trim());
            model.addAttribute("searchKeyword", keyword);
        } else if (categoryId != null) {
            products = productService.findByCategoryId(categoryId);
            model.addAttribute("categoryId", categoryId);
        } else {
            products = productService.findAll();
        }

        // Filter by priceRange
        if ("under5".equals(priceRange)) {
            products = products.stream().filter(p -> p.getPrice() < 5000000).collect(Collectors.toList());
        } else if ("5to10".equals(priceRange)) {
            products = products.stream().filter(p -> p.getPrice() >= 5000000 && p.getPrice() <= 10000000).collect(Collectors.toList());
        } else if ("over10".equals(priceRange)) {
            products = products.stream().filter(p -> p.getPrice() > 10000000).collect(Collectors.toList());
        }

        // Sort
        if ("priceAsc".equals(sort)) {
            products.sort(java.util.Comparator.comparing(Product::getPrice));
        } else if ("priceDesc".equals(sort)) {
            products.sort(java.util.Comparator.comparing(Product::getPrice).reversed());
        } else {
            products.sort(java.util.Comparator.comparing(Product::getId).reversed());
        }

        // Tính phân trang
        int totalItems = products.size();
        int totalPages = (totalItems + PAGE_SIZE - 1) / PAGE_SIZE;
        int startIndex = pageIndex * PAGE_SIZE;
        int endIndex = Math.min(startIndex + PAGE_SIZE, totalItems);
        
        List<Product> pagedProducts = products.subList(startIndex, endIndex);

        model.addAttribute("products", pagedProducts);
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("totalItems", totalItems);
        model.addAttribute("priceRange", priceRange);
        model.addAttribute("sort", sort);
        return "user/product-list";
    }

    @GetMapping("/product/{id}")
    public String detail(@PathVariable Long id, Model model) {
        Product product = productService.findById(id);
        model.addAttribute("product", product);
        System.out.println(product.getIsOnSale());
        if (product != null) {
            java.util.List<ProductReview> reviews = productReviewService.getReviewsByProductId(id);
            model.addAttribute("reviews", reviews);

            java.util.List<Product> similarProducts = new java.util.ArrayList<>();
            if (product.getCategory() != null) {
                similarProducts = productService.findByCategoryId(product.getCategory().getId())
                    .stream()
                    .filter(p -> !p.getId().equals(id))
                    .limit(4)
                    .collect(java.util.stream.Collectors.toList());
            }
            
            if (similarProducts.isEmpty()) {
                similarProducts = productService.findAll().stream()
                    .filter(p -> !p.getId().equals(id))
                    .limit(4)
                    .collect(java.util.stream.Collectors.toList());
            }
            model.addAttribute("similarProducts", similarProducts);
        }
        
        model.addAttribute("categories", categoryService.findAll());
        return "user/product-detail";
    }

    // ── BỔ SUNG: Hàm hứng dữ liệu Đánh Giá gửi lên từ Form (Giải quyết lỗi 405) ──
    @PostMapping("/product/review")
    public String handleAddReview(@RequestParam("productId") Long productId,
                                  @RequestParam("rating") int rating,
                                  @RequestParam("comment") String comment,
                                  HttpSession session) {
        
        // 1. Kiểm tra session xem user đã đăng nhập chưa
        User currentUser = (User) session.getAttribute("user");
        if (currentUser == null) {
            return "redirect:/login"; // Nếu chưa đăng nhập thì đẩy ra trang login
        }

        // 2. Tạo đối tượng review và set thông tin
        ProductReview newReview = new ProductReview();
        Product product = productService.findById(productId);
        
        if (product != null) {
            newReview.setProduct(product);
            newReview.setUser(currentUser);
            newReview.setRating(rating);
            newReview.setComment(comment);
            
            // 3. Gọi service để lưu xuống cơ sở dữ liệu
            productReviewService.saveReview(newReview); 
        }

        // 4. Quay trở lại trang chi tiết sản phẩm sau khi lưu thành công
        return "redirect:/product/" + productId;
    }
}