/*
 * package com.example.shopnoithat;
 * 
 * import com.example.shopnoithat.entity.Category; import
 * com.example.shopnoithat.entity.Product; import
 * com.example.shopnoithat.entity.User; import
 * com.example.shopnoithat.repository.CategoryRepository; import
 * com.example.shopnoithat.repository.ProductRepository; import
 * com.example.shopnoithat.repository.UserRepository; import
 * org.springframework.beans.factory.annotation.Autowired; import
 * org.springframework.boot.CommandLineRunner; import
 * org.springframework.security.crypto.password.PasswordEncoder; import
 * org.springframework.stereotype.Component;
 * 
 * import java.util.Arrays;
 * 
 * @Component public class DataSeeder implements CommandLineRunner {
 * 
 * @Autowired private CategoryRepository categoryRepository;
 * 
 * @Autowired private ProductRepository productRepository;
 * 
 * @Autowired private UserRepository userRepository;
 * 
 * @Autowired private PasswordEncoder passwordEncoder;
 * 
 * @Override public void run(String... args) throws Exception {
 * 
 * // ── Seed Admin ──────────────────────────────────────────────── User admin
 * = userRepository.findByUsername("admin").orElse(null);
 * 
 * if (admin == null) { admin = new User(); admin.setUsername("admin");
 * admin.setPassword(passwordEncoder.encode("admin123"));
 * admin.setRole("ROLE_ADMIN"); admin.setFullName("Quản Trị Viên");
 * admin.setEmail("admin@nhaxinh.com"); admin.setLocked(false);
 * userRepository.save(admin);
 * 
 * } else { // Nếu password chưa hash → hash lại String pwd =
 * admin.getPassword(); if (pwd != null && !pwd.startsWith("$2")) {
 * admin.setPassword(passwordEncoder.encode(pwd)); userRepository.save(admin); }
 * // Đảm bảo role đúng if (!"ROLE_ADMIN".equals(admin.getRole())) {
 * admin.setRole("ROLE_ADMIN"); userRepository.save(admin); } }
 * 
 * // ── Seed Categories & Products ──────────────────────────────── if
 * (categoryRepository.count() == 0) {
 * 
 * Category sofa = save(new Category(), "Sofa"); Category table = save(new
 * Category(), "Bàn"); Category chair = save(new Category(), "Ghế"); Category
 * bed = save(new Category(), "Giường"); Category decor = save(new Category(),
 * "Trang trí");
 * 
 * // Sofa product("Sofa Băng Cao Cấp", 15_000_000.0,
 * "https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=800",
 * "Sofa băng bọc da thật, thiết kế hiện đại, êm ái.", sofa, 30);
 * product("Sofa Góc Chữ L", 22_000_000.0,
 * "https://images.unsplash.com/photo-1493663284031-b7e3aefcae8e?w=800",
 * "Sofa góc tối ưu không gian phòng khách, màu xám thanh lịch.", sofa, 20);
 * product("Sofa Đơn Thư Giãn", 8_500_000.0,
 * "https://images.unsplash.com/photo-1540574163026-643ea20d25b5?w=800",
 * "Sofa đơn đọc sách, khung gỗ sồi chắc chắn.", sofa, 50);
 * product("Sofa Vải Nỉ Hiện Đại", 12_000_000.0,
 * "https://images.unsplash.com/photo-1505693314120-0d443867891c?w=800",
 * "Sofa vải nỉ cao cấp, dễ dàng vệ sinh.", sofa, 25); // Bàn
 * product("Bàn Ăn Gỗ Sồi", 9_500_000.0,
 * "https://images.unsplash.com/photo-1533090481720-856c6e3c1fdc?w=800",
 * "Bàn ăn 6 ghế gỗ sồi tự nhiên, mặt bàn nguyên khối.", table, 40);
 * product("Bàn Trà Mặt Kính", 4_200_000.0,
 * "https://images.unsplash.com/photo-1577140917170-285929fb55b7?w=800",
 * "Bàn trà phòng khách mặt kính cường lực, chân kim loại.", table, 60);
 * product("Bàn Làm Việc Gỗ Thông", 3_500_000.0,
 * "https://images.unsplash.com/photo-1518455027359-f3f8164ba6bd?w=800",
 * "Bàn làm việc tối giản, có ngăn kéo tiện lợi.", table, 45);
 * product("Bàn Trang Điểm LED", 5_800_000.0,
 * "https://images.unsplash.com/photo-1595515106969-1ce29566ff1c?w=800",
 * "Bàn trang điểm kèm gương LED sang trọng.", table, 35); // Ghế
 * product("Ghế Ăn Bọc Nỉ", 1_200_000.0,
 * "https://images.unsplash.com/photo-1567538096630-e0c55bd6374c?w=800",
 * "Ghế ăn êm ái, chân sắt sơn tĩnh điện.", chair, 100);
 * product("Ghế Lười Thư Giãn", 2_500_000.0,
 * "https://images.unsplash.com/photo-1505843490538-5133c6c7d0e1?w=800",
 * "Ghế lười hạt xốp, phù hợp mọi không gian.", chair, 80);
 * product("Ghế Gỗ Cổ Điển", 1_800_000.0,
 * "https://images.unsplash.com/photo-1592078615290-033ee584e267?w=800",
 * "Ghế gỗ tự nhiên phong cách vintage.", chair, 70);
 * product("Ghế Xoay Văn Phòng", 3_200_000.0,
 * "https://images.unsplash.com/photo-1505843513577-22bb7d21e455?w=800",
 * "Ghế xoay công thái học bảo vệ cột sống.", chair, 55); // Giường
 * product("Giường Ngủ Bọc Da", 18_500_000.0,
 * "https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=800",
 * "Giường ngủ King size bọc da đầu giường.", bed, 15);
 * product("Giường Gỗ Óc Chó", 25_000_000.0,
 * "https://images.unsplash.com/photo-1540518614846-7eded433c457?w=800",
 * "Giường ngủ gỗ óc chó nguyên khối cao cấp.", bed, 10);
 * product("Giường Tầng Trẻ Em", 11_000_000.0,
 * "https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=800",
 * "Giường tầng an toàn, tiết kiệm diện tích.", bed, 20); // Trang trí
 * product("Đèn Cây Đứng", 2_100_000.0,
 * "https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=800",
 * "Đèn cây trang trí phòng khách ánh sáng vàng.", decor, 60);
 * product("Thảm Trải Sàn Bắc Âu", 3_500_000.0,
 * "https://images.unsplash.com/photo-1544457070-4cd773b4d71e?w=800",
 * "Thảm lông cừu mềm mại họa tiết hình học.", decor, 40);
 * product("Tranh Treo Tường Trừu Tượng",1_500_000.0,
 * "https://images.unsplash.com/photo-1513694203232-719a280e022f?w=800",
 * "Bộ 3 tranh canvas nghệ thuật hiện đại.", decor, 75);
 * product("Lọ Hoa Gốm Sứ", 850_000.0,
 * "https://images.unsplash.com/photo-1578500494198-246f612d3b3d?w=800",
 * "Lọ hoa gốm thủ công tinh xảo.", decor, 90); } }
 * 
 * private Category save(Category c, String name) { c.setName(name); return
 * categoryRepository.save(c); }
 * 
 * private void product(String name, Double price, String image, String desc,
 * Category category, int stock) { Product p = new Product(); p.setName(name);
 * p.setPrice(price); p.setImage(image); p.setDescription(desc);
 * p.setCategory(category); // BUG FIX: Luôn set stock — thiếu stock →
 * NullPointerException p.setStock(stock); p.setMinStock(5);
 * productRepository.save(p); } }
 */