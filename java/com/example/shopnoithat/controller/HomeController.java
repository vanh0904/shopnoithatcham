package com.example.shopnoithat.controller;

import com.example.shopnoithat.service.CategoryService;
import com.example.shopnoithat.service.ProductService;
import com.example.shopnoithat.service.ConsultationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.shopnoithat.entity.Consultation;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class HomeController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;
    
    @Autowired
    private ConsultationService consultationService;

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("featuredProducts", productService.findTop8ByOrderByTotalQuantityDesc());
        model.addAttribute("categories", categoryService.findAll());
        return "user/index";
    }

    @GetMapping("/collections")
    public String collections(Model model) {
        model.addAttribute("categories", categoryService.findAll());
        return "user/collection";
    }

    @GetMapping("/about")
    public String about(Model model) {
        model.addAttribute("categories", categoryService.findAll());
        return "user/about";
    }
}
