package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.CartItem;
import com.example.shopnoithat.entity.Order;
import com.example.shopnoithat.entity.OrderDetail;
import com.example.shopnoithat.entity.Product;
import com.example.shopnoithat.entity.User;
import com.example.shopnoithat.enums.OrderStatus;
import com.example.shopnoithat.repository.OrderRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class OrderService {

    @Autowired
    private OrderRepository orderRepository;

    public List<Order> findAll() {
        return orderRepository.findAll();
    }

    public Optional<Order> findById(Long id) {
        return orderRepository.findById(id);
    }

    public Order save(Order order) {
        return orderRepository.save(order);
    }

    public void deleteById(Long id) {
        orderRepository.deleteById(id);
    }

    public long count() {
        return orderRepository.count();
    }

    /**
     * Xử lý đặt hàng — phiên bản cũ (giữ để tương thích nếu có nơi khác gọi)
     */
    public Order processCheckout(User user, String address, String paymentMethod,
                                 List<CartItem> cart, Double discount) {
        return processCheckout(user, address, paymentMethod, cart, discount, null, null);
    }

    /**
     * Xử lý đặt hàng — phiên bản mới có lưu tọa độ bản đồ
     */
    public Order processCheckout(User user, String address, String paymentMethod,
                                 List<CartItem> cart, Double discount,
                                 Double latitude, Double longitude) {
        Order order = new Order();
        order.setUser(user);
        order.setOrderDate(new java.util.Date());
        order.setShippingAddress(address);

        // ── Lưu tọa độ (nếu người dùng đã chọn trên bản đồ) ──────────
        if (latitude != null && longitude != null) {
            order.setLatitude(latitude);
            order.setLongitude(longitude);
        }
        // ──────────────────────────────────────────────────────────────

        double total = 0;
        for (CartItem item : cart) {
            total += item.getSubTotal();
        }

        if (discount != null && discount > 0) {
            total -= discount;
        }

        if (total < 0) {
            total = 0;
        }

        order.setTotalAmount(total);

        if (!"cod".equals(paymentMethod) && !"bank".equals(paymentMethod)) {
            paymentMethod = "cod";
        }
        order.setPaymentMethod(paymentMethod);

        if ("cod".equals(paymentMethod)) {
            order.setStatus("Chờ giao hàng");
        } else {
            order.setStatus("Chờ thanh toán");
        }

        return orderRepository.save(order);
    }

    public List<Order> findByUserId(Long userId) {
        return orderRepository.findByUserId(userId);
    }

    /**
     * BỔ SUNG HÀM NÀY: Để khớp hoàn toàn với câu lệnh gọi trong OrderController của bạn
     * Hàm này sẽ lấy danh sách đơn hàng thực tế dưới DB lên thay vì trả về null
     */
    public List<Order> getOrdersByUserId(Long userId) {
        if (userId == null) {
            return Collections.emptyList();
        }
        return orderRepository.findByUserId(userId);
    }

    public List<Order> getRecentOrders(int limit) {
        return orderRepository.findAll().stream()
                .filter(o -> o.getOrderDate() != null)
                .sorted((o1, o2) -> o2.getOrderDate().compareTo(o1.getOrderDate()))
                .limit(limit)
                .toList();
    }

    public List<Map.Entry<Product, Integer>> getTopProducts(int limit) {
        Map<Product, Integer> productSales = orderRepository.findAll().stream()
                .filter(order -> order.getOrderDetails() != null)
                .flatMap(order -> order.getOrderDetails().stream())
                .collect(Collectors.groupingBy(
                        OrderDetail::getProduct,
                        Collectors.summingInt(OrderDetail::getQuantity)
                ));

        return productSales.entrySet().stream()
                .sorted(Map.Entry.<Product, Integer>comparingByValue().reversed())
                .limit(limit)
                .collect(Collectors.toList());
    }
    
    public void updateStatus(Long orderId, String status) {
        Order order = orderRepository.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy đơn"));

        OrderStatus newStatus;
        try {
            newStatus = OrderStatus.valueOf(status);
        } catch (IllegalArgumentException e) {
            throw new RuntimeException("Trạng thái đơn hàng không hợp lệ: " + status);
        }

        OrderStatus oldStatus = order.getStatusEnum();
        if (oldStatus == null) {
            throw new RuntimeException("Đơn hàng không có trạng thái hợp lệ để cập nhật.");
        }
        if (oldStatus == newStatus) {
            return;
        }
        if (!isValidTransition(oldStatus, newStatus)) {
            throw new RuntimeException("Không thể chuyển trạng thái từ " + oldStatus + " sang " + newStatus);
        }

        order.setStatus(status);
        orderRepository.save(order);
    }

    private boolean isValidTransition(OrderStatus oldStatus, OrderStatus newStatus) {
        return switch (oldStatus) {
            case PENDING -> newStatus == OrderStatus.CONFIRMED || newStatus == OrderStatus.CANCELLED;
            case CONFIRMED -> newStatus == OrderStatus.SHIPPING || newStatus == OrderStatus.CANCELLED;
            case SHIPPING -> newStatus == OrderStatus.DELIVERED || newStatus == OrderStatus.CANCELLED;
            default -> false;
        };
    }

    /**
     * Sửa luôn hàm này để nếu Controller cũ gọi cũng không bị trả về null nữa
     */
    public List<Order> findByUser(User user) {
        if (user == null || user.getId() == null) {
            return Collections.emptyList();
        }
        return orderRepository.findByUserId(user.getId());
    }
}