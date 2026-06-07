package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.Product;
import com.example.shopnoithat.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductService {
    @Autowired
    private ProductRepository productRepository;

    public List<Product> findAll() { return productRepository.findByIsDeletedFalse(); }
    public Page<Product> findAll(Pageable pageable) { return productRepository.findByIsDeletedFalse(pageable); }
    public Product findById(Long id) { return productRepository.findById(id).orElse(null); }
    public List<Product> findByCategoryId(Long categoryId) { return productRepository.findByCategoryIdAndIsDeletedFalse(categoryId); }
    public Page<Product> findByCategoryId(Long categoryId, Pageable pageable) { return productRepository.findByCategoryIdAndIsDeletedFalse(categoryId, pageable); }
    public List<Product> findByNameContainingIgnoreCase(String keyword) { return productRepository.findByNameContainingIgnoreCaseAndIsDeletedFalse(keyword); }
    public Page<Product> findByNameContainingIgnoreCase(String keyword, Pageable pageable) { return productRepository.findByNameContainingIgnoreCaseAndIsDeletedFalse(keyword, pageable); }
    public List<Product> findTop8ByOrderByTotalQuantityDesc() { return productRepository.findTop8ByIsDeletedFalseOrderByTotalQuantityDesc(); }
    public List<Product> findTop8ByOrderByIdDesc() { return productRepository.findTop8ByIsDeletedFalseOrderByIdDesc(); }
    public Product save(Product product) { return productRepository.save(product); }
    public void deleteById(Long id) {
        Product existing = findById(id);
        if (existing != null) {
            existing.setDeleted(true);
            productRepository.save(existing);
        }
    }
    public long count() { return productRepository.countByIsDeletedFalse(); }
}
