package com.example.shopnoithat.entity;

import jakarta.persistence.*;
import java.io.Serializable;
import java.util.List;
import org.hibernate.annotations.Formula;

@Entity
@Table(name = "categories")
public class Category implements Serializable {
    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String name;

    @Formula("(SELECT CASE WHEN COUNT(*) = 0 THEN 1 ELSE 0 END FROM product p WHERE p.category_id = id)")
    private Boolean canDelete;

    @OneToMany(mappedBy = "category", cascade = CascadeType.ALL)
    private List<Product> products;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public Boolean getCanDelete() { return canDelete != null ? canDelete : false; }
    public boolean isCanDelete() { return getCanDelete(); }
    public List<Product> getProducts() { return products; }
    public void setProducts(List<Product> products) { this.products = products; }
}
