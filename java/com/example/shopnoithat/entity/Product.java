package com.example.shopnoithat.entity;

import jakarta.persistence.*;
import java.util.List;
import org.hibernate.annotations.Formula;

@Entity
@Table(name = "product")
public class Product {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;

    @Column(columnDefinition = "TEXT")
    private String description;

    private Double price;

    @Column(name = "before_sale_price")
    private Double beforeSalePrice;

    @Column(name = "is_on_sale", columnDefinition = "BIT(1) DEFAULT b'0'")
    private Boolean isOnSale = false;

    private String image;

    private Integer stock = 0;

    private Integer minStock = 5;
    
    @Formula("(SELECT COALESCE(SUM(od.quantity), 0) FROM order_details od WHERE od.product_id = id)")
    private Integer totalQuantity;
    
    @Column(name = "is_deleted")
    private boolean isDeleted = false; // false: đang bán, true: đã xóa mềm

    @ManyToOne
    @JoinColumn(name = "category_id")
    private Category category;

    @OneToMany(mappedBy = "product")
    private List<OrderDetail> orderDetails;

    public Product() {
    }

    // --- GETTERS & SETTERS CHUẨN CHO SPRING BINDING ---
    
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Double getPrice() {
        return price != null ? price : 0.0;
    }

    public void setPrice(Double price) {
        this.price = price;
    }

    public Double getBeforeSalePrice() {
        return beforeSalePrice != null ? beforeSalePrice : 0.0;
    }

    public void setBeforeSalePrice(Double beforeSalePrice) {
        this.beforeSalePrice = beforeSalePrice;
    }

    // Getter và Setter chuẩn theo cấu trúc thuộc tính isOnSale
    public Boolean getIsOnSale() {
        return isOnSale != null ? isOnSale : false;
    }

    public void setIsOnSale(Boolean isOnSale) {
        this.isOnSale = isOnSale;
    }

    // Hàm bổ trợ (Helper) để phục vụ JSTL ${product.isOnSale()} ngoài JSP và hàm tính % giảm giá
    public Boolean isOnSale() {
        return getIsOnSale();
    }

    public String getImage() {
        return image != null ? image : "";
    }

    public void setImage(String image) {
        this.image = image;
    }

    public Integer getStock() {
        return stock != null ? stock : 0;
    }

    public void setStock(Integer stock) {
        this.stock = stock;
    }

    public Integer getMinStock() {
        return minStock != null ? minStock : 5;
    }

    public void setMinStock(Integer minStock) {
        this.minStock = minStock;
    }

    public boolean isDeleted() {
        return isDeleted;
    }

    public void setDeleted(boolean isDeleted) {
        this.isDeleted = isDeleted;
    }
    
    public Integer getTotalQuantity() {
        return totalQuantity;
    }

    public void setTotalQuantity(Integer totalQuantity) {
        this.totalQuantity = totalQuantity;
    }

    public Category getCategory() {
        return category;
    }

    public void setCategory(Category category) {
        this.category = category;
    }

    public List<OrderDetail> getOrderDetails() {
        return orderDetails;
    }

    public void setOrderDetails(List<OrderDetail> orderDetails) {
        this.orderDetails = orderDetails;
    }

    // --- CÁC HÀM LOGIC TRANSIENT ---

    @Transient
    public String getStockStatus() {
        if (getStock() <= 0) {
            return "HET_HANG";
        }
        if (getStock() <= getMinStock()) {
            return "SAP_HET";
        }
        return "CON_HANG";
    }

    @Transient
    public boolean isOutOfStock() {
        return getStock() <= 0;
    }

    @Transient
    public Integer getDiscountPercent() {
        if (isOnSale() && beforeSalePrice != null && beforeSalePrice > 0 && price != null) {
            return Math.round((float) ((beforeSalePrice - price) / beforeSalePrice * 100));
        }
        return 0;
    }
}