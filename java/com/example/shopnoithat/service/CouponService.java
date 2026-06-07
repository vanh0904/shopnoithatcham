package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.Coupon;
import com.example.shopnoithat.repository.CouponRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CouponService {
    @Autowired
    private CouponRepository couponRepository;

    public List<Coupon> findAll() { return couponRepository.findAll(); }
    public Page<Coupon> findAll(Pageable pageable) { return couponRepository.findAll(pageable); }
    public Page<Coupon> findByCodeContainingIgnoreCase(String keyword, Pageable pageable) {
        return couponRepository.findByCodeContainingIgnoreCase(keyword, pageable);
    }
    public Coupon findById(Long id) { return couponRepository.findById(id).orElse(null); }
    public Coupon findByCode(String code) { return couponRepository.findByCode(code); }
    public Coupon save(Coupon coupon) { return couponRepository.save(coupon); }
    public void deleteById(Long id) { couponRepository.deleteById(id); }
}
