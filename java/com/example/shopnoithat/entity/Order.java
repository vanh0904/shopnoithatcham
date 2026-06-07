package com.example.shopnoithat.entity;

import com.example.shopnoithat.enums.OrderStatus;
import jakarta.persistence.*;

import java.util.Date;
import java.util.List;

@Entity
@Table(name = "orders")
public class Order {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // ✅ user
    @ManyToOne(fetch = FetchType.LAZY) // Thêm Lazy để tối ưu hiệu năng tải dữ liệu
    @JoinColumn(name = "user_id", referencedColumnName = "id", nullable = false) 
    private User user;

    // ✅ tổng tiền
    private Double totalAmount;

    // ✅ GIỮ STRING (để không lỗi DB cũ)
    private String status;

    private Date orderDate;

    @Column(name = "shipping_address")
    private String shippingAddress;

    @Column(name = "shop_address_id")
    private Long shopAddressId;

    @Column(name = "shop_address_name", length = 255)
    private String shopAddressName;

    private String paymentMethod;

    private Double shippingFee = 0.0;

    @Column(name = "latitude")
    private Double latitude;

    @Column(name = "longitude")
    private Double longitude;

    @Column(name = "tracking_number")
    private String trackingNumber;

    @Column(name = "receiver_province_id")
    private Integer receiverProvinceId;

    @Column(name = "receiver_district_id")
    private Integer receiverDistrictId;

    @Column(name = "receiver_ward_id")
    private Integer receiverWardId;

    @Column(name = "shipping_service")
    private String shippingService;

    // ✅ order details
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, fetch = FetchType.EAGER)
    private List<OrderDetail> orderDetails;

    
    
    // ============================
    // ✅ BASIC GET SET
    // ============================

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }

    public Double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(Double totalAmount) { this.totalAmount = totalAmount; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Date getOrderDate() { return orderDate; }
    public void setOrderDate(Date orderDate) { this.orderDate = orderDate; }

    public String getShippingAddress() { return shippingAddress; }
    public void setShippingAddress(String shippingAddress) { this.shippingAddress = shippingAddress; }

    public Long getShopAddressId() { return shopAddressId; }
    public void setShopAddressId(Long shopAddressId) { this.shopAddressId = shopAddressId; }

    public String getShopAddressName() { return shopAddressName; }
    public void setShopAddressName(String shopAddressName) { this.shopAddressName = shopAddressName; }

    public String getPaymentMethod() { return paymentMethod; }
    public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }

    public Double getShippingFee() { return shippingFee; }
    public void setShippingFee(Double shippingFee) { this.shippingFee = shippingFee; }

    public Double getLatitude() { return latitude; }
    public void setLatitude(Double latitude) { this.latitude = latitude; }

    public Double getLongitude() { return longitude; }
    public void setLongitude(Double longitude) { this.longitude = longitude; }

    public String getTrackingNumber() { return trackingNumber; }
    public void setTrackingNumber(String trackingNumber) { this.trackingNumber = trackingNumber; }

    public Integer getReceiverProvinceId() { return receiverProvinceId; }
    public void setReceiverProvinceId(Integer receiverProvinceId) { this.receiverProvinceId = receiverProvinceId; }

    public Integer getReceiverDistrictId() { return receiverDistrictId; }
    public void setReceiverDistrictId(Integer receiverDistrictId) { this.receiverDistrictId = receiverDistrictId; }

    public Integer getReceiverWardId() { return receiverWardId; }
    public void setReceiverWardId(Integer receiverWardId) { this.receiverWardId = receiverWardId; }

    public String getShippingService() { return shippingService; }
    public void setShippingService(String shippingService) { this.shippingService = shippingService; }

    public List<OrderDetail> getOrderDetails() { return orderDetails; }
    public void setOrderDetails(List<OrderDetail> orderDetails) { this.orderDetails = orderDetails; }

    // ============================
    // ✅ ENUM SUPPORT (QUAN TRỌNG)
    // ============================

    @Transient
    public OrderStatus getStatusEnum() {
        if (this.status == null) return null;
        try {
            return OrderStatus.valueOf(this.status);
        } catch (Exception e) {
            return null; // tránh crash nếu DB có giá trị lạ
        }
    }

    public void setStatusEnum(OrderStatus status) {
        this.status = status.name();
    }

    // ============================
    // ✅ HIỂN THỊ TIẾNG VIỆT
    // ============================

    @Transient
    public String getStatusText() {
        if (status == null) return "";

        try {
            return switch (status) {
                case "PENDING" -> "Chờ xác nhận";
                case "CONFIRMED" -> "Đã xác nhận";
                case "SHIPPING" -> "Đang giao";
                case "DELIVERED" -> "Đã giao";
                case "CANCELLED" -> "Đã hủy";
                default -> status;
            };
        } catch (Exception e) {
            return status;
        }
    }
}
