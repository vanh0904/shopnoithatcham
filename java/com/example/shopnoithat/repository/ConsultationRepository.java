package com.example.shopnoithat.repository;

import com.example.shopnoithat.entity.Consultation;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ConsultationRepository extends JpaRepository<Consultation, Long> {
    List<Consultation> findAllByOrderByCreatedAtDesc();
    Page<Consultation> findAllByOrderByCreatedAtDesc(Pageable pageable);
    Page<Consultation> findByNameContainingIgnoreCaseOrPhoneContainingIgnoreCaseOrTypeContainingIgnoreCaseOrStatusContainingIgnoreCase(
            String name, String phone, String type, String status, Pageable pageable);
}
