package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.Category;
import com.example.shopnoithat.repository.CategoryRepository;
import com.example.shopnoithat.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CategoryService {
    @Autowired
    private CategoryRepository categoryRepository;

    @Autowired
    private ProductRepository productRepository;

    public List<Category> findAll() { return categoryRepository.findAll(); }
    public Page<Category> findAll(Pageable pageable) { return categoryRepository.findAll(pageable); }
    public Page<Category> findByNameContainingIgnoreCase(String keyword, Pageable pageable) {
        return categoryRepository.findByNameContainingIgnoreCase(keyword, pageable);
    }
    public Category findById(Long id) { return categoryRepository.findById(id).orElse(null); }
    public Category save(Category category) { return categoryRepository.save(category); }
    public boolean canDelete(Long id) {
        return id != null && productRepository.countByCategoryIdAndIsDeletedFalse(id) == 0;
    }
    public void deleteById(Long id) {
        if (canDelete(id)) {
            categoryRepository.deleteById(id);
        }
    }
    public long count() { return categoryRepository.count(); }
}
