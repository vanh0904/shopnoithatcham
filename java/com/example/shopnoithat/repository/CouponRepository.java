package com.example.shopnoithat.repository;

import com.example.shopnoithat.entity.Coupon;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CouponRepository extends JpaRepository<Coupon, Long> {
    Coupon findByCode(String code);
    Page<Coupon> findAll(Pageable pageable);
    Page<Coupon> findByCodeContainingIgnoreCase(String code, Pageable pageable);
}
