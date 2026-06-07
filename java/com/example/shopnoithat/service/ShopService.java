package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.Shop;
import com.example.shopnoithat.repository.ShopRepository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ShopService {

    private final ShopRepository shopRepository;

    // Constructor Injection
    public ShopService(ShopRepository shopRepository) {
        this.shopRepository = shopRepository;
    }

    // Lấy toàn bộ danh sách shop
    public List<Shop> getAllShops() {
        return shopRepository.findAll();
    }

    public Page<Shop> findAll(Pageable pageable) {
        return shopRepository.findAll(pageable);
    }

    public Page<Shop> findByNameContainingIgnoreCaseOrAddressContainingIgnoreCase(
            String keyword, Pageable pageable) {
        return shopRepository.findByNameContainingIgnoreCaseOrAddressContainingIgnoreCase(
                keyword, keyword, pageable);
    }
    

    // Lấy thông tin chi tiết 1 shop theo ID
    public Shop getShopById(Long id) {
        return shopRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy shop với ID: " + id));
    }

    // Lưu hoặc cập nhật shop
    public void save(Shop shop) {
        shopRepository.save(shop);
    }

    // Xóa shop dựa vào ID
    public void deleteById(Long id) {
        shopRepository.deleteById(id);
    }
}
