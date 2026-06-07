package com.example.shopnoithat.repository;

import com.example.shopnoithat.entity.Order;
import com.example.shopnoithat.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Date;
import java.util.List;

public interface OrderRepository extends JpaRepository<Order, Long> {

    // BUG FIX: Method này bị thiếu → runtime error khi xem "Đơn hàng của tôi"
    List<Order> findByUserOrderByOrderDateDesc(User user);

    List<Order> findByStatus(String status);

    List<Order> findByOrderDateBetween(Date start, Date end);

    @Query("SELECT o FROM Order o WHERE o.user.id = :userId ORDER BY o.orderDate DESC")
    List<Order> findByUserId(@Param("userId") Long userId);

    @Query("SELECT SUM(o.totalAmount) FROM Order o WHERE o.status IN ('PAID','DELIVERED')")
    Double sumRevenue();

    @Query("SELECT COUNT(o) FROM Order o WHERE o.orderDate >= :since")
    long countRecentOrders(@Param("since") Date since);
    
    
 // CHUẨN JPA: Truy vấn thông qua mối quan hệ Object User
    @Query("SELECT o FROM Order o WHERE o.user = :user")
    List<Order> findByUser(@Param("user") User user);
    
}
