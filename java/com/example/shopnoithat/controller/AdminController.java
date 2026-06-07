package com.example.shopnoithat.controller;

import com.example.shopnoithat.entity.Consultation;
import com.example.shopnoithat.entity.Coupon;
import com.example.shopnoithat.entity.Order;
import com.example.shopnoithat.entity.OrderDetail;
import com.example.shopnoithat.entity.Product;
import com.example.shopnoithat.entity.User;
import com.example.shopnoithat.entity.Shop;
import com.example.shopnoithat.service.AuthService;
import com.example.shopnoithat.service.CategoryService;
import com.example.shopnoithat.service.ChatMessageService;
import com.example.shopnoithat.service.ConsultationService;
import com.example.shopnoithat.service.CouponService;
import com.example.shopnoithat.service.OrderService;
import com.example.shopnoithat.service.ProductService;
import com.example.shopnoithat.service.ShopService;
import com.example.shopnoithat.service.UserService;
import com.example.shopnoithat.service.AuthService.AuthResult;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.Page;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/admin")
public class AdminController {
	
	@Autowired
	private PasswordEncoder passwordEncoder;
	
    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;

    @Autowired
    private OrderService orderService;

    @Autowired
    private UserService userService;

    @Autowired
    private ConsultationService consultationService;

    @Autowired
    private CouponService couponService;

    @Autowired
    private ChatMessageService chatMessageService;
    
    @Autowired
    private ShopService shopService;

    @GetMapping("/shop-addresses")
    public String shopAddresses(Model model,
                                @RequestParam(defaultValue = "1") int page,
                                @RequestParam(required = false) String keyword) {
        final int PAGE_SIZE = 7;
        int pageIndex = Math.max(page - 1, 0);

        org.springframework.data.domain.Page<Shop> pageData;
        if (keyword != null && !keyword.trim().isEmpty()) {
            pageData = shopService.findByNameContainingIgnoreCaseOrAddressContainingIgnoreCase(
                    keyword.trim(), org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
        } else {
            pageData = shopService.findAll(org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
        }

        model.addAttribute("shopAddresses", pageData.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", pageData.getTotalPages());
        model.addAttribute("totalItems", pageData.getTotalElements());
        model.addAttribute("keyword", keyword);
        return "admin/shop-addresses";
    }

    @GetMapping("/shop-addresses/add")
    public String showAddShopAddressForm(Model model) {
        model.addAttribute("shopAddress", new Shop());
        return "admin/shop-address-form";
    }

    @PostMapping("/shop-addresses/save")
    public String saveShopAddress(@ModelAttribute Shop shopAddress) {
        shopService.save(shopAddress);
        return "redirect:/admin/shop-addresses";
    }

    @GetMapping("/shop-addresses/edit/{id}")
    public String showEditShopAddressForm(@PathVariable Long id, Model model) {
        model.addAttribute("shopAddress", shopService.getShopById(id));
        return "admin/shop-address-form";
    }

    @GetMapping("/shop-addresses/delete/{id}")
    public String deleteShopAddress(@PathVariable Long id) {
        shopService.deleteById(id);
        return "redirect:/admin/shop-addresses";
    }

    @Autowired
    private AuthService authService;
    
    @Autowired
    private com.example.shopnoithat.service.ViettelPostService viettelPostService;

    private final String uploadDir = "D:/shopnoithat_uploads/images/";
    

    // ── Giao hàng Viettel Post ────────────────────────────────────────
    
    @GetMapping("/orders/create-viettel-order/{id}")
    public String createViettelOrder(
            @PathVariable Long id,
            @RequestParam(required = false) Long shopId,
            RedirectAttributes redirectAttributes
    ) {
    	Shop shop = shopService.getShopById(shopId);
        Order order = orderService.findById(id).orElse(null);
        if (order == null) return "redirect:/admin/orders";
        if (shop == null) {
        	return "redirect:/admin/orders/" + id;
        }
        if (!"CONFIRMED".equals(order.getStatus()) && !"Đã xác nhận".equals(order.getStatus())) {
            return "redirect:/admin/orders/" + id;
        }

        try {
            long moneyCollection = "cod".equals(order.getPaymentMethod())
                    ? Math.round(order.getTotalAmount()) : 0;

            StringBuilder productNames = new StringBuilder();
            if (order.getOrderDetails() != null) {
                for (OrderDetail detail : order.getOrderDetails()) {
                    if (detail == null || detail.getProduct() == null) continue;
                    if (productNames.length() > 0) productNames.append(", ");
                    productNames.append(detail.getProduct().getName());
                }
            }

            Integer receiverWardId = order.getReceiverWardId();
            if (receiverWardId == null) {
                redirectAttributes.addFlashAttribute("error", "Mã phường người nhận chưa xác định");
                return "redirect:/admin/orders/detail/" + id;
            }

            System.out.println("===== DIA CHI ORDER =====");
            System.out.println(order.getShippingAddress());

            String result = viettelPostService.createViettelOrder(
                    String.valueOf(order.getId()),                          // orderNumber
                    shop,
                    order.getUser().getFullName(),                          // receiverFullName
                    order.getUser().getPhone(),                             // receiverPhone
                    order.getShippingAddress() != null                      // receiverAddress
                            ? order.getShippingAddress()
                            : "1 Lê Lợi, Phường Phú Hội, Thành phố Huế",
                    order.getReceiverProvinceId(),                          // receiverProvince
                    order.getReceiverDistrictId(),                          // receiverDistrict
                    receiverWardId,                                         // receiverWard
                    productNames.toString(),                                // productName
                    Math.round(order.getTotalAmount()),                     // orderValue
                    moneyCollection,                                        // moneyCollection
                    order.getShippingService()                              // serviceCode
            );

            System.out.println("VIETTEL RESULT: " + result);

            if (result != null && !result.isBlank()
                    && (result.trim().startsWith("{") || result.trim().startsWith("["))) {
                try {
                    ObjectMapper mapper = new ObjectMapper();
                    JsonNode root = mapper.readTree(result);
                    if (root.has("data") && root.path("data").has("ORDER_NUMBER")) {
                        order.setTrackingNumber(root.path("data").path("ORDER_NUMBER").asText());
                        order.setStatus("SHIPPING");
                        orderService.save(order);
                    }
                } catch (Exception ex) {
                    System.err.println("Viettel response parse error: " + result);
                    ex.printStackTrace();
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return "redirect:/admin/orders/" + id;
    }

    @GetMapping("/chat")
	public String liveChat(@RequestParam(required = false) String session, Model model) {
		List<String> sessions = chatMessageService.findActiveSessions();
		model.addAttribute("sessions", sessions);
		model.addAttribute("sessionNames", chatMessageService.getSessionNames(sessions));
		if (session != null) {
			model.addAttribute("currentSession", session);
		}
		return "admin/chat";
	}
    @GetMapping("/login")
    public String login(Model model, HttpSession session) {

        // Nếu đã đăng nhập là ADMIN → về dashboard, không cần đăng nhập lại
        User adminUser = (User) session.getAttribute("adminUser");
        if (adminUser != null) return "redirect:/admin/dashboard";

        // Nếu đang đăng nhập là USER thường → chặn, đẩy về đúng cổng
        User user = (User) session.getAttribute("user");
        if (user != null) {
            // User thường không được vào trang admin login
            return "redirect:/";
        }

        addCaptchaIfNeeded(session, model);
        return "admin/login";
    }
    @PostMapping("/doLogin")
    public String doLogin(
            @RequestParam String username,
            @RequestParam String password,
            @RequestParam(required = false) String captcha,
            HttpSession session,
            Model model) {

        int failedAttempts = getFailedAttempts(session);

        // Kiểm tra CAPTCHA trước nếu đã sai >= 3 lần
        if (failedAttempts >= 3) {
            if (!authService.verifyCaptcha(captcha, session)) {
                failedAttempts++;
                session.setAttribute("failedAttempts", failedAttempts);
                model.addAttribute("error", "Captcha không đúng!");
                addCaptcha(session, model);
                return "admin/login";
            }
        }

        AuthResult result = authService.authenticate(username, password);

        if (result != AuthResult.SUCCESS) {
            failedAttempts++;
            session.setAttribute("failedAttempts", failedAttempts);
            model.addAttribute("error", errorMessage(result));
            addCaptchaIfNeeded(session, model);
            return "admin/login";
        }

        User user = authService.findUser(username);

        // Kiểm tra role ADMIN — user thường không được vào cổng này
        if (!"ROLE_ADMIN".equals(user.getRole())) {
            failedAttempts++;
            session.setAttribute("failedAttempts", failedAttempts);
            model.addAttribute("error", "Bạn không có quyền truy cập trang quản trị!");
            addCaptchaIfNeeded(session, model);
            return "admin/login";
        }

        // Đăng nhập thành công — chỉ set adminUser, KHÔNG set "user"
        session.setAttribute("adminUser", user);
        session.setAttribute("failedAttempts", 0);
        session.removeAttribute("captchaAnswer");
        return "redirect:/admin/dashboard";
    }
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/admin/login";
    }

    @GetMapping({ "", "/dashboard" })
	public String dashboard(Model model) {
		model.addAttribute("totalProducts", productService.count());
		model.addAttribute("totalOrders", orderService.count());
		model.addAttribute("totalUsers",
				userService.findAll().stream().filter(u -> !"ADMIN".equals(u.getRole())).count());

		model.addAttribute("recentOrders",
				orderService.findAll().stream().filter(o -> o != null && o.getOrderDate() != null)
						.sorted((o1, o2) -> o2.getOrderDate().compareTo(o1.getOrderDate())).limit(5).toList());

		Map<Product, Integer> productSales = orderService.findAll().stream()
				.filter(order -> order != null && order.getOrderDetails() != null)
				.flatMap(order -> order.getOrderDetails().stream()).filter(detail -> detail != null)
				.filter(detail -> detail.getProduct() != null).collect(Collectors.groupingBy(OrderDetail::getProduct,
						Collectors.summingInt(d -> d.getQuantity() != null ? d.getQuantity() : 0)));

		List<Map.Entry<Product, Integer>> topProducts = productSales.entrySet().stream()
				.sorted(Map.Entry.<Product, Integer>comparingByValue().reversed()).limit(10)
				.collect(Collectors.toList());

		model.addAttribute("topProducts", topProducts);

		List<Product> allProducts = productService.findAll();
		Map<Product, Integer> allProductSales = new HashMap<>();
		for (Product p : allProducts) {
			if (p != null) {
				allProductSales.put(p, productSales.getOrDefault(p, 0));
			}
		}

		List<Map.Entry<Product, Integer>> slowProducts = allProductSales.entrySet().stream()
				.sorted(Map.Entry.comparingByValue()).limit(10).collect(Collectors.toList());

		model.addAttribute("slowProducts", slowProducts);

		return "admin/dashboard";
	}

    @GetMapping("/slow-products")
	public String slowProducts(Model model,
							  @RequestParam(defaultValue = "1") int page,
							  @RequestParam(required = false) String keyword) {
		final int PAGE_SIZE = 7;
		int pageIndex = Math.max(page - 1, 0);
		
		Map<Product, Integer> productSales = orderService.findAll().stream()
				.filter(order -> order != null && order.getOrderDetails() != null)
				.flatMap(order -> order.getOrderDetails().stream()).filter(detail -> detail != null)
				.filter(detail -> detail.getProduct() != null).collect(Collectors.groupingBy(OrderDetail::getProduct,
						Collectors.summingInt(d -> d.getQuantity() != null ? d.getQuantity() : 0)));

		List<Product> allProducts = productService.findAll();
		Map<Product, Integer> allProductSales = new HashMap<>();
		for (Product p : allProducts) {
			if (p != null) {
				allProductSales.put(p, productSales.getOrDefault(p, 0));
			}
		}

		List<Map.Entry<Product, Integer>> slowProducts = allProductSales.entrySet().stream()
				.sorted(Map.Entry.comparingByValue())
				.filter(entry -> keyword == null || keyword.trim().isEmpty() || 
						entry.getKey().getName().toLowerCase().contains(keyword.trim().toLowerCase()))
				.collect(Collectors.toList());

		int totalItems = slowProducts.size();
		int totalPages = (totalItems + PAGE_SIZE - 1) / PAGE_SIZE;
		int startIndex = pageIndex * PAGE_SIZE;
		int endIndex = Math.min(startIndex + PAGE_SIZE, totalItems);

		List<Map.Entry<Product, Integer>> pagedSlowProducts = slowProducts.subList(startIndex, endIndex);

		model.addAttribute("slowProducts", pagedSlowProducts);
		model.addAttribute("currentPage", page);
		model.addAttribute("totalPages", totalPages);
		model.addAttribute("totalItems", totalItems);
		model.addAttribute("keyword", keyword);
		return "admin/slow-products";
	}

    @GetMapping("/products")
	public String products(Model model, 
						   @RequestParam(defaultValue = "1") int page,
						   @RequestParam(required = false) String keyword) {
		final int PAGE_SIZE = 7;
		int pageIndex = Math.max(page - 1, 0);
		
		Page<Product> pageData;
		if (keyword != null && !keyword.trim().isEmpty()) {
			pageData = productService.findByNameContainingIgnoreCase(keyword.trim(), 
				org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
		} else {
			pageData = productService.findAll(org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
		}
		
		model.addAttribute("products", pageData.getContent());
		model.addAttribute("currentPage", page);
		model.addAttribute("totalPages", pageData.getTotalPages());
		model.addAttribute("totalItems", pageData.getTotalElements());
		model.addAttribute("keyword", keyword);
		return "admin/product";
	}

    @GetMapping("/products/add")
	public String showAddProductForm(Model model) {
		model.addAttribute("categories", categoryService.findAll());
		return "admin/product-form";
	}

    @PostMapping("/products/save")
    public String saveProduct(@ModelAttribute Product product,
                              @RequestParam("basePrice") Double basePrice,
                              @RequestParam(value = "salePrice", required = false) Double salePrice,
                              @RequestParam(name = "imageFile", required = false) MultipartFile imageFile) {

        // --- LOGIC SWAP GIÁ THÔNG MINH ---
        if (salePrice != null && salePrice > 0 && salePrice < basePrice) {
            // Nếu có nhập giá khuyến mại và nó nhỏ hơn giá gốc
            product.setBeforeSalePrice(basePrice); // Giá gốc nhảy vào cột before_sale_price
            product.setPrice(salePrice);           // Giá sau giảm nhảy vào cột price (Giá bán thực tế)
            product.setIsOnSale(true);             // Tự động bật chế độ sale
        } else {
            // Trường hợp không sale (hoặc nhập giá sale bậy bạ lớn hơn giá gốc)
            product.setPrice(basePrice);           // Giá bán thực tế bằng giá gốc
            product.setBeforeSalePrice(0.0);
            product.setIsOnSale(false);            // Tắt chế độ sale
        }

        // --- Xử lý hình ảnh giữ nguyên ---
        if (imageFile != null && !imageFile.isEmpty()) {
            try {
                String originalFilename = StringUtils.cleanPath(imageFile.getOriginalFilename());
                String extension = "";
                int dotIndex = originalFilename.lastIndexOf('.');
                if (dotIndex >= 0) {
                    extension = originalFilename.substring(dotIndex);
                }
                String fileName = UUID.randomUUID().toString() + extension;
                Path uploadPath = Paths.get(uploadDir);
                if (!Files.exists(uploadPath)) {
                    Files.createDirectories(uploadPath);
                }
                Path filePath = uploadPath.resolve(fileName);
                imageFile.transferTo(filePath.toFile());
                product.setImage("/images/" + fileName);
            } catch (IOException e) {
                e.printStackTrace();
            }
        } else if (product.getId() != null) {
            Product existing = productService.findById(product.getId());
            if (existing != null) {
                product.setImage(existing.getImage());
            }
        }

        productService.save(product);
        return "redirect:/admin/products";
    }
    
    @GetMapping("/products/edit/{id}")
	public String showEditProductForm(@PathVariable Long id, Model model) {
		model.addAttribute("product", productService.findById(id));
		model.addAttribute("categories", categoryService.findAll());
		return "admin/product-form";
	}

    @GetMapping("/products/delete/{id}")
	public String deleteProduct(@PathVariable Long id) {
		productService.deleteById(id);
		return "redirect:/admin/products";
	}

    @GetMapping("/categories")
	public String categories(Model model,
					   @RequestParam(defaultValue = "1") int page,
					   @RequestParam(required = false) String keyword) {
		final int PAGE_SIZE = 7;
		int pageIndex = Math.max(page - 1, 0);

		org.springframework.data.domain.Page<com.example.shopnoithat.entity.Category> pageData;
		if (keyword != null && !keyword.trim().isEmpty()) {
			pageData = categoryService.findByNameContainingIgnoreCase(keyword.trim(),
					org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
		} else {
			pageData = categoryService.findAll(org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
		}

		model.addAttribute("categories", pageData.getContent());
		model.addAttribute("currentPage", page);
		model.addAttribute("totalPages", pageData.getTotalPages());
		model.addAttribute("totalItems", pageData.getTotalElements());
		model.addAttribute("keyword", keyword);
		return "admin/category";
	}
    @GetMapping("/categories/add")
	public String showAddCategoryForm() {
		return "admin/category-form";
	}

    @PostMapping("/categories/save")
	public String saveCategory(@ModelAttribute com.example.shopnoithat.entity.Category category) {
		categoryService.save(category);
		return "redirect:/admin/categories";
	}

    @GetMapping("/categories/edit/{id}")
	public String showEditCategoryForm(@PathVariable Long id, Model model) {
		model.addAttribute("category", categoryService.findById(id));
		return "admin/category-form";
	}

    @GetMapping("/categories/delete/{id}")
    public String deleteCategory(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        if (!categoryService.canDelete(id)) {
            redirectAttributes.addFlashAttribute("deleteError", "Danh mục không thể xóa vì vẫn còn sản phẩm thuộc danh mục này.");
        } else {
            categoryService.deleteById(id);
            redirectAttributes.addFlashAttribute("successMessage", "Xóa danh mục thành công!");
        }
        
        return "redirect:/admin/categories"; 
    }

    @GetMapping("/orders")
	public String orders(Model model) {
		model.addAttribute("orders", orderService.findAll());
		return "admin/order";
	}

    @GetMapping("/orders/{id}")
	public String orderDetail(@PathVariable Long id, Model model) {
		com.example.shopnoithat.entity.Order order = orderService.findById(id).orElse(null);
		if (order != null) {
			// Khởi tạo chi tiết đơn hàng để tránh null hoặc lỗi lazy loading khi render JSP
			if (order.getOrderDetails() != null) {
				order.getOrderDetails().size();
			}
			model.addAttribute("order", order);
			model.addAttribute("shops", shopService.getAllShops());
			return "admin/order-detail";
		}
		return "redirect:/admin/orders";
	}
    @GetMapping("/orders/update-status/{id}")
	public String updateOrderStatus(@PathVariable Long id, @RequestParam String status, Model model) {
		com.example.shopnoithat.entity.Order order = orderService.findById(id).orElse(null);
		if (order != null) {
			try {
				orderService.updateStatus(id, status);
			} catch (RuntimeException e) {
				// Không chặn người dùng, chỉ chuyển hướng về danh sách đơn khi không hợp lệ
				System.err.println("Không thể cập nhật trạng thái đơn hàng: " + e.getMessage());
			}
			com.example.shopnoithat.entity.Order orderd = orderService.findById(id).orElse(null);
			if (orderd != null) {
				// Khởi tạo chi tiết đơn hàng để tránh null hoặc lỗi lazy loading khi render JSP
				if (orderd.getOrderDetails() != null) {
					orderd.getOrderDetails().size();
				}
				model.addAttribute("order", orderd);
				model.addAttribute("shops", shopService.getAllShops());
				return "admin/order-detail";
			}
		}
		return "redirect:/admin/orders";
	}

    @GetMapping("/users")
	public String users(Model model,
			      @RequestParam(defaultValue = "1") int page,
			      @RequestParam(required = false) String keyword) {
		final int PAGE_SIZE = 7;
		int pageIndex = Math.max(page - 1, 0);

		org.springframework.data.domain.Page<User> pageData;
		if (keyword != null && !keyword.trim().isEmpty()) {
			pageData = userService.searchNonAdminUsers(keyword.trim(),
					org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
		} else {
			pageData = userService.findNonAdminUsers(org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
		}

		model.addAttribute("users", pageData.getContent());
		model.addAttribute("currentPage", page);
		model.addAttribute("totalPages", pageData.getTotalPages());
		model.addAttribute("totalItems", pageData.getTotalElements());
		model.addAttribute("keyword", keyword);
		return "admin/user";
	}
    @GetMapping("/users/toggle-lock/{id}")
	public String toggleUserLock(@PathVariable Long id) {
		User user = userService.findById(id).orElse(null);

		if (user != null && !"ADMIN".equals(user.getRole())) {
			user.setLocked(!user.isLocked());
			userService.save(user);
		}
		return "redirect:/admin/users";
	}

    @GetMapping("/consultations")
	public String consultations(Model model,
				      @RequestParam(defaultValue = "1") int page,
				      @RequestParam(required = false) String keyword) {
		final int PAGE_SIZE = 7;
		int pageIndex = Math.max(page - 1, 0);

		org.springframework.data.domain.Page<Consultation> pageData;
		if (keyword != null && !keyword.trim().isEmpty()) {
			pageData = consultationService.findByNameContainingIgnoreCaseOrPhoneContainingIgnoreCaseOrTypeContainingIgnoreCaseOrStatusContainingIgnoreCase(
					keyword.trim(), org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
		} else {
			pageData = consultationService.findAllByOrderByCreatedAtDesc(org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
		}

		model.addAttribute("consultations", pageData.getContent());
		model.addAttribute("currentPage", page);
		model.addAttribute("totalPages", pageData.getTotalPages());
		model.addAttribute("totalItems", pageData.getTotalElements());
		model.addAttribute("keyword", keyword);
		return "admin/consultation";
	}

    @GetMapping("/consultations/update-status/{id}")
	public String updateConsultationStatus(@PathVariable Long id, @RequestParam String status) {
		Consultation consultation = consultationService.findById(id);
		if (consultation != null) {
			consultation.setStatus(status);
			consultationService.save(consultation);
		}
		return "redirect:/admin/consultations";
	}

    @GetMapping("/coupons")
	public String coupons(Model model,
			      @RequestParam(defaultValue = "1") int page,
			      @RequestParam(required = false) String keyword) {
		final int PAGE_SIZE = 7;
		int pageIndex = Math.max(page - 1, 0);

		org.springframework.data.domain.Page<Coupon> pageData;
		if (keyword != null && !keyword.trim().isEmpty()) {
			pageData = couponService.findByCodeContainingIgnoreCase(keyword.trim(),
					org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
		} else {
			pageData = couponService.findAll(org.springframework.data.domain.PageRequest.of(pageIndex, PAGE_SIZE));
		}

		model.addAttribute("coupons", pageData.getContent());
		model.addAttribute("currentPage", page);
		model.addAttribute("totalPages", pageData.getTotalPages());
		model.addAttribute("totalItems", pageData.getTotalElements());
		model.addAttribute("keyword", keyword);
		return "admin/coupon";
	}

    @GetMapping("/coupons/add")
	public String showAddCouponForm() {
		return "admin/coupon-form";
	}

	@PostMapping("/coupons/save")
	public String saveCoupon(@ModelAttribute Coupon coupon,
			@RequestParam("expiryDateStr") @DateTimeFormat(pattern = "yyyy-MM-dd") Date expiryDate) {
		coupon.setExpiryDate(expiryDate);
		couponService.save(coupon);
		return "redirect:/admin/coupons";
	}

	@GetMapping("/coupons/edit/{id}")
	public String showEditCouponForm(@PathVariable Long id, Model model) {
		model.addAttribute("coupon", couponService.findById(id));
		return "admin/coupon-form";
	}

	@GetMapping("/coupons/delete/{id}")
	public String deleteCoupon(@PathVariable Long id) {
		couponService.deleteById(id);
		return "redirect:/admin/coupons";
	}
	
	// ── HELPER (đặt ở cuối AdminController) ──────────────────────────

	private int getFailedAttempts(HttpSession session) {
	    Integer val = (Integer) session.getAttribute("failedAttempts");
	    return val == null ? 0 : val;
	}

	private void addCaptchaIfNeeded(HttpSession session, Model model) {
	    if (getFailedAttempts(session) >= 3) {
	        addCaptcha(session, model);
	    }
	}

	private void addCaptcha(HttpSession session, Model model) {
	    model.addAttribute("showCaptcha", true);
	    model.addAttribute("captchaQuestion", authService.generateCaptcha(session));
	}

	private String errorMessage(AuthService.AuthResult result) {
	    return switch (result) {
	        case ACCOUNT_LOCKED -> "Tài khoản của bạn đã bị khóa!";
	        default -> "Tên đăng nhập hoặc mật khẩu không đúng!";
	    };
	}
}