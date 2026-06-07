package com.example.shopnoithat.repository;

import com.example.shopnoithat.entity.ProductReview;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface ProductReviewRepository extends JpaRepository<ProductReview, Long> {
    
    // Tìm các đánh giá dựa theo ID sản phẩm và sắp xếp cái mới nhất lên đầu
    List<ProductReview> findByProductIdOrderByIdDesc(Long productId);
}