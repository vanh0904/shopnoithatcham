package com.example.shopnoithat.repository;

import com.example.shopnoithat.entity.Category;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategoryRepository extends JpaRepository<Category, Long> {
    Page<Category> findAll(Pageable pageable);
    Page<Category> findByNameContainingIgnoreCase(String name, Pageable pageable);
}
