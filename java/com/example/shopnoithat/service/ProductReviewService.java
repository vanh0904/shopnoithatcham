package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.ProductReview;
import com.example.shopnoithat.repository.ProductReviewRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class ProductReviewService {

    @Autowired
    private ProductReviewRepository reviewRepository;

    public List<ProductReview> getReviewsByProductId(Long productId) {
        return reviewRepository.findByProductIdOrderByIdDesc(productId);
    }

    // ── BỔ SUNG THÊM HÀM NÀY ĐỂ HẾT LỖI Ở CONTROLLER ──
    public void saveReview(ProductReview review) {
        reviewRepository.save(review);
    }
}