package com.example.shopnoithat.repository;

import com.example.shopnoithat.entity.Product;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ProductRepository extends JpaRepository<Product, Long> {

    // 1. Lấy top 8 sản phẩm bán chạy (chỉ lấy hàng chưa xóa)
    List<Product> findTop8ByIsDeletedFalseOrderByTotalQuantityDesc();

    // 2. Lấy top 8 sản phẩm mới nhất (chỉ lấy hàng chưa xóa)
    List<Product> findTop8ByIsDeletedFalseOrderByIdDesc();

    // 3. Tìm sản phẩm theo danh mục (chỉ lấy hàng chưa xóa)
    List<Product> findByCategoryIdAndIsDeletedFalse(Long categoryId);

    // 4. Tìm kiếm theo tên - không phân trang (chỉ lấy hàng chưa xóa)
    List<Product> findByNameContainingIgnoreCaseAndIsDeletedFalse(String keyword);

    // 5. Phân trang tất cả sản phẩm (Ẩn hoàn toàn sản phẩm đã xóa)
    Page<Product> findByIsDeletedFalse(Pageable pageable);
    
    List<Product> findByIsDeletedFalse();

    // 5a. Đếm sản phẩm chưa xóa
    long countByIsDeletedFalse();

    // 5b. Đếm sản phẩm theo danh mục chưa xóa
    long countByCategoryIdAndIsDeletedFalse(Long categoryId);

    // 6. Tìm kiếm theo tên - có phân trang (chỉ tìm trên hàng chưa xóa)
    Page<Product> findByNameContainingIgnoreCaseAndIsDeletedFalse(String name, Pageable pageable);

    // 7. Tìm theo danh mục - có phân trang (chỉ lấy hàng chưa xóa)
    Page<Product> findByCategoryIdAndIsDeletedFalse(Long categoryId, Pageable pageable);
}