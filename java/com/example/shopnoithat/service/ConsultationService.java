package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.Consultation;
import com.example.shopnoithat.repository.ConsultationRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ConsultationService {
    @Autowired
    private ConsultationRepository consultationRepository;

    public List<Consultation> findAllByOrderByCreatedAtDesc() { return consultationRepository.findAllByOrderByCreatedAtDesc(); }
    public Page<Consultation> findAllByOrderByCreatedAtDesc(Pageable pageable) {
        return consultationRepository.findAllByOrderByCreatedAtDesc(pageable);
    }
    public Page<Consultation> findByNameContainingIgnoreCaseOrPhoneContainingIgnoreCaseOrTypeContainingIgnoreCaseOrStatusContainingIgnoreCase(
            String keyword, Pageable pageable) {
        return consultationRepository.findByNameContainingIgnoreCaseOrPhoneContainingIgnoreCaseOrTypeContainingIgnoreCaseOrStatusContainingIgnoreCase(
                keyword, keyword, keyword, keyword, pageable);
    }
    public Consultation findById(Long id) { return consultationRepository.findById(id).orElse(null); }
    public Consultation save(Consultation consultation) { return consultationRepository.save(consultation); }
}
