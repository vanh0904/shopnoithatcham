package com.example.shopnoithat.controller;

import com.example.shopnoithat.entity.*;
import com.example.shopnoithat.service.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Controller
public class OrderController {

    @Autowired private OrderService     orderService;
    @Autowired private CategoryService  categoryService;
    @Autowired private ProductService   productService;
    @Autowired private ShopService shopService;
    @Autowired private VNPayService     vnPayService;
    @Autowired private CouponService    couponService;
    @Autowired private GmailService 	gmailService;
    @Autowired private com.example.shopnoithat.service.NotificationService notificationService;

    // ── HIỂN THỊ CHECKOUT ─────────────────────────────────────────────
    @GetMapping("/checkout")
    public String checkout(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Map<Long, Integer> cartMap = (Map<Long, Integer>) session.getAttribute("cart");
        if (cartMap == null || cartMap.isEmpty()) return "redirect:/cart";

        List<CartItem> cart = buildCartItems(cartMap);
        double total = cart.stream().mapToDouble(CartItem::getSubTotal).sum();

        Double discount = (Double) session.getAttribute("discount");
        if (discount == null) discount = 0.0;
        double finalTotal = Math.max(0, total - discount);

        model.addAttribute("cart",          cart);
        model.addAttribute("total",         total);
        model.addAttribute("discount",      discount);
        model.addAttribute("finalTotal",    finalTotal);
        model.addAttribute("shops", shopService.getAllShops());
        model.addAttribute("categories",    categoryService.findAll());

        return "user/checkout";
    }

    // ── BUY NOW (POST từ trang chi tiết sản phẩm) ────────────────────
    @PostMapping("/checkout/buy-now")
    public String buyNow(
            @RequestParam Long productId,
            @RequestParam(required = false, defaultValue = "1") Integer quantity,
            HttpSession session) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Product product = productService.findById(productId);
        if (product == null || product.getStock() == null || product.getStock() <= 0) {
            return "redirect:/product/" + productId;
        }

        @SuppressWarnings("unchecked")
        Map<Long, Integer> cartMap = (Map<Long, Integer>) session.getAttribute("cart");
        if (cartMap == null) {
            cartMap = new HashMap<>();
            session.setAttribute("cart", cartMap);
        }

        quantity = Math.max(1, quantity == null ? 1 : quantity);
        quantity = Math.min(quantity, product.getStock());

        cartMap.put(productId, cartMap.getOrDefault(productId, 0) + quantity);
        session.setAttribute("cart", cartMap);

        return "redirect:/checkout";
    }

    @PostMapping("/checkout")
    public String processCheckout(
            @RequestParam(defaultValue = "cod") String paymentMethod,
            @RequestParam(required = false) String shippingAddress,   // số nhà, tên đường
            @RequestParam(required = false) String city,              // tỉnh / thành phố
            @RequestParam(required = false) String district,          // quận / huyện
            @RequestParam(required = false) String ward,              // phường / xã
            @RequestParam(required = false) String receiverName,
            @RequestParam(required = false) String receiverPhone,
            @RequestParam(required = false) Double latitude,
            @RequestParam(required = false) Double longitude,
            @RequestParam(required = false) Long shopAddressId,
            @RequestParam(required = false) Integer receiverProvinceId,
            @RequestParam(required = false) Integer receiverDistrictId,
            @RequestParam(required = false) Integer receiverWardId,
            @RequestParam(required = false) String shippingService,
            @RequestParam(required = false) Double shippingFee,
            HttpSession session,
            HttpServletRequest request) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Map<Long, Integer> cartMap = (Map<Long, Integer>) session.getAttribute("cart");
        if (cartMap == null || cartMap.isEmpty()) return "redirect:/cart";

        List<CartItem> cart = buildCartItems(cartMap);

        double total = cart.stream().mapToDouble(CartItem::getSubTotal).sum();

        Double discount = (Double) session.getAttribute("discount");
        if (discount == null) discount = 0.0;
        total = Math.max(0, total - discount);

        double fee = (shippingFee != null) ? shippingFee : 0.0;
        total += fee;

        // ── Ghép địa chỉ đầy đủ: "143 Trường Chinh, Phường 2, Quận 3, TP.HCM" ──
        String fullAddress = buildFullAddress(shippingAddress, ward, district, city);

        System.out.println("====== DEBUG CHECKOUT ADDRESS ======");
        System.out.println("shippingAddress (số nhà) : [" + shippingAddress + "]");
        System.out.println("ward                     : [" + ward + "]");
        System.out.println("district                 : [" + district + "]");
        System.out.println("city                     : [" + city + "]");
        System.out.println("fullAddress lưu DB       : [" + fullAddress + "]");
        System.out.println("receiverProvinceId       : " + receiverProvinceId);
        System.out.println("receiverDistrictId       : " + receiverDistrictId);
        System.out.println("receiverWardId           : " + receiverWardId);
        System.out.println("====================================");

        Order order = new Order();
        order.setUser(user);
        order.setOrderDate(new Date());
        order.setStatus("PENDING");
        order.setPaymentMethod(paymentMethod);
        order.setTotalAmount(total);
        order.setShippingFee(fee);
        order.setShippingAddress(fullAddress);        // ← địa chỉ đầy đủ
        if (shopAddressId != null) {
            try {
                Shop selectedShop = shopService.getShopById(shopAddressId);
                order.setShopAddressId(selectedShop.getId());
                order.setShopAddressName(selectedShop.getName() + " - " + selectedShop.getAddress());
            } catch (Exception ignored) {
            }
        }
        order.setLatitude(latitude);
        order.setLongitude(longitude);
        order.setReceiverProvinceId(receiverProvinceId);
        order.setReceiverDistrictId(receiverDistrictId);
        order.setReceiverWardId(receiverWardId);
        order.setShippingService(shippingService);

        List<OrderDetail> details = new ArrayList<>();
        for (CartItem item : cart) {
            OrderDetail d = new OrderDetail();
            d.setOrder(order);
            d.setProduct(item.getProduct());
            d.setQuantity(item.getQuantity());
            d.setPrice(item.getProduct().getPrice());
            details.add(d);

            if ("cod".equals(paymentMethod)) {
                Product p = item.getProduct();
                int newStock = Math.max(0, p.getStock() - item.getQuantity());
                p.setStock(newStock);
                productService.save(p);
            }
        }

        order.setOrderDetails(details);
        Order saved = orderService.save(order);

        // Tạo thông báo cho admin khi có đơn hàng mới
        try {
            String title = "Đơn hàng mới #" + saved.getId();
            String content = String.format("Khách hàng %s vừa đặt đơn hàng #%d - Tổng %,.0f VNĐ",
                user.getFullName(), saved.getId(), saved.getTotalAmount());
            notificationService.create(title, content, "NEW_ORDER", saved.getId(), null);
        } catch (Exception ignored) {}

        session.removeAttribute("cart");
        session.removeAttribute("discount");
        session.removeAttribute("couponCode");

        if ("vnpay".equals(paymentMethod)) {
            String paymentUrl = vnPayService.createPaymentUrl(saved, request);
            return "redirect:" + paymentUrl;
        }

        return "redirect:/order-success?id=" + saved.getId();
    }
    
    @GetMapping("/order/detail/{id}")
    public String orderDetail(@PathVariable Long id, Model model, HttpSession session) {
        // 1. Kiểm tra đăng nhập (Bảo mật: Không cho xem đơn hàng nếu chưa đăng nhập)
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }

        // 2. Tìm kiếm đơn hàng theo ID từ Database
        Order order = orderService.findById(id).orElse(null);
        if (order == null) {
            return "redirect:/"; // Nếu không tìm thấy đơn hàng, quay về trang chủ
        }

        // 3. (Tùy chọn bảo mật bổ sung) Kiểm tra xem đơn hàng này có phải của User đang đăng nhập hay không
        // Nếu hệ thống phân quyền Admin riêng, bạn có thể bổ sung kiểm tra điều kiện này
        if (!order.getUser().getId().equals(user.getId())) {
            return "redirect:/403"; // Không có quyền xem đơn hàng của người khác
        }

        // 4. Tính toán số tiền hàng (Tạm tính)
        double itemsTotal = 0;
        if (order.getOrderDetails() != null) {
            for (OrderDetail detail : order.getOrderDetails()) {
                itemsTotal += detail.getPrice() * detail.getQuantity();
            }
        }

        // 5. Truyền dữ liệu sang file JSP
        model.addAttribute("order", order);
        model.addAttribute("itemsTotal", itemsTotal);
        model.addAttribute("categories", categoryService.findAll()); // Để hiển thị menu danh mục nếu cần

        // Trả về file jsp nằm trong thư mục: /WEB-INF/views/user/order-detail.jsp
        return "user/order-detail"; 
    }
    // ── SUCCESS PAGE ──────────────────────────────────────────────────
    @GetMapping("/order-success")
    public String orderSuccess(@RequestParam Long id, Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }

        Order order = orderService.findById(id).orElse(null);
        if (order == null) {
            return "redirect:/";
        }

        // Nội dung mail được gom lại bằng Text Block (Java 15+) giúp code sạch hơn rất nhiều
        String subject = "Đặt hàng thành công";
        String content = String.format("""
                Xin chào %s,
                
                Bạn đã đặt hàng thành công.
                Mã đơn hàng: #%d
                Tổng tiền: %,.0f VNĐ
                
                Cảm ơn bạn đã mua hàng!
                """, 
                user.getFullName(), 
                order.getId(), 
                order.getTotalAmount()
        );

        // Gửi mail (Nên xử lý bất đồng bộ ở đây)
        gmailService.sendMail(user.getEmail(), subject, content);

        // Đẩy dữ liệu ra giao diện
        model.addAttribute("orderId", order.getId());
        model.addAttribute("order", order);
        model.addAttribute("categories", categoryService.findAll());

        return "user/order-success";
    }

    // ── DANH SÁCH ĐƠN HÀNG CỦA KHÁCH ────────────────────────────────
    @GetMapping("/purchase-history")
    public String myOrders(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        List<Order> userOrders = orderService.getOrdersByUserId(user.getId());

        System.out.println("====== KIỂM TRA ĐỒNG BỘ CHUẨN ======");
        System.out.println("User: " + user.getFullName() + " (ID: " + user.getId() + ")");
        System.out.println("Số đơn hàng: " + (userOrders != null ? userOrders.size() : 0));
        System.out.println("====================================");

        if (userOrders != null && !userOrders.isEmpty()) {
            userOrders.sort((o1, o2) -> o2.getId().compareTo(o1.getId()));
        } else {
            userOrders = new ArrayList<>();
        }

        model.addAttribute("orders",     userOrders);
        model.addAttribute("categories", categoryService.findAll());

        return "user/my-orders";
    }
    
    @GetMapping("/my-orders")
    public String purchaseHistory(HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        List<Order> orders = orderService.getOrdersByUserId(user.getId());

        if (orders == null) orders = new ArrayList<>();

        List<Order> processingOrders = orders.stream()
                .filter(o -> {
                    String s = o.getStatus();
                    return s.equals("PENDING")
                            || s.equals("Chờ xử lý")
                            || s.equals("Chờ giao hàng")
                            || s.equals("Đang giao hàng")
                            || s.equals("Chờ thanh toán MoMo");
                })
                .sorted((a, b) -> b.getId().compareTo(a.getId()))
                .toList();

        model.addAttribute("orders", processingOrders);
        model.addAttribute("categories", categoryService.findAll());

        return "user/purchase-history";
    }
    
    // ── CHI TIẾT / THEO DÕI ĐƠN HÀNG ────────────────────────────────
    @GetMapping("/my-orders/{id}")
    public String myOrderDetail(@PathVariable String id, HttpSession session, Model model) {

        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Order order = null;
        List<Order> userOrders = orderService.findByUser(user);

        if ("latest".equals(id)) {
            if (userOrders != null && !userOrders.isEmpty()) {
                order = userOrders.get(0);
                for (Order o : userOrders) {
                    if (o.getId() > order.getId()) order = o;
                }
            }
        } else {
            try {
                Long orderId = Long.parseLong(id);
                order = orderService.findById(orderId).orElse(null);
            } catch (NumberFormatException e) {
                if (userOrders != null && !userOrders.isEmpty()) {
                    order = userOrders.get(0);
                }
            }
        }

        // Fallback giao diện khi không tìm thấy đơn
        if (order == null) {
            order = new Order();
            order.setId(888L);
            order.setUser(user);
            order.setOrderDate(new java.util.Date());
            order.setStatus("Đang giao hàng");
            order.setPaymentMethod("cod");
            order.setTotalAmount(2148101.0);
            order.setShippingAddress("123 Đường ABC, Quận 1, TP.HCM");
            order.setOrderDetails(new java.util.ArrayList<>());
        }

        model.addAttribute("order",      order);
        model.addAttribute("categories", categoryService.findAll());

        return "user/track-order";
    }

    // ── FALLBACK URLs ─────────────────────────────────────────────────
    @GetMapping("/orders")
    public String ordersFallback(HttpSession session, Model model) {
        return myOrders(session, model);
    }

    @GetMapping("/orders/{id}")
    public String orderDetailFallback(@PathVariable String id, HttpSession session, Model model) {
        return myOrderDetail(id, session, model);
    }

    // ── HELPERS ───────────────────────────────────────────────────────

    /**
     * Ghép địa chỉ đầy đủ từ các thành phần.
     * Kết quả: "143 Trường Chinh, Phường 2, Quận 3, TP. Hồ Chí Minh"
     */
    private String buildFullAddress(String detail, String ward,
                                    String district, String city) {
        StringBuilder sb = new StringBuilder();
        if (detail   != null && !detail.isBlank())   sb.append(detail.trim()).append(", ");
        if (ward     != null && !ward.isBlank())     sb.append(ward.trim()).append(", ");
        if (district != null && !district.isBlank()) sb.append(district.trim()).append(", ");
        if (city     != null && !city.isBlank())     sb.append(city.trim());

        String result = sb.toString().replaceAll(",\\s*$", "").trim();
        return result.isEmpty() ? "Chưa cập nhật địa chỉ" : result;
    }

    @SuppressWarnings("unchecked")
    private List<CartItem> buildCartItems(Map<Long, Integer> cartMap) {
        List<CartItem> list = new ArrayList<>();
        for (Map.Entry<Long, Integer> entry : cartMap.entrySet()) {
            Product product = productService.findById(entry.getKey());
            if (product != null) {
                list.add(new CartItem(product, entry.getValue()));
            }
        }
        return list;
    }
}