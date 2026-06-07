package com.example.shopnoithat.service;

import com.example.shopnoithat.entity.User;
import com.example.shopnoithat.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    public List<User> findAll() {
        return userRepository.findAll();
    }

    public Page<User> findAll(Pageable pageable) {
        return userRepository.findAll(pageable);
    }

    public Page<User> findNonAdminUsers(Pageable pageable) {
        return userRepository.findByRoleNotContainingIgnoreCase("ADMIN", pageable);
    }

    public Page<User> searchNonAdminUsers(String keyword, Pageable pageable) {
        return userRepository.findByRoleNotContainingIgnoreCaseAndUsernameContainingIgnoreCaseOrRoleNotContainingIgnoreCaseAndFullNameContainingIgnoreCaseOrRoleNotContainingIgnoreCaseAndEmailContainingIgnoreCase(
                "ADMIN", keyword, "ADMIN", keyword, "ADMIN", keyword, pageable);
    }

    public Page<User> findByUsernameContainingIgnoreCaseOrFullNameContainingIgnoreCaseOrEmailContainingIgnoreCase(
            String keyword, Pageable pageable) {
        return userRepository.findByUsernameContainingIgnoreCaseOrFullNameContainingIgnoreCaseOrEmailContainingIgnoreCase(
                keyword, keyword, keyword, pageable);
    }

    public Optional<User> findById(Long id) {
        return userRepository.findById(id);
    }

    public User save(User user) {
        return userRepository.save(user);
    }

    public void deleteById(Long id) {
        userRepository.deleteById(id);
    }

    public User findByUsername(String username) {
        return userRepository.findByUsername(username).orElse(null);
    }

    public User findByEmail(String email) {
    	return userRepository.findByEmail(email).orElse(null);
    }
    /**
     * BUG FIX: register() cũ gọi findByUsername() rồi so sánh với null nhưng hàm trả Optional
     * → Optional != null luôn true → mọi lần đăng ký đều fail.
     */
    public User register(String username, String password, String fullName, String email) {
        // BUG FIX: Dùng isPresent() đúng cách
        if (userRepository.findByUsername(username).isPresent()) {
            return null; // Username đã tồn tại
        }
        if (userRepository.findByEmail(email).isPresent()) {
            return null; // Email đã tồn tại
        }

        User user = new User();
        user.setUsername(username);
        // Dùng Spring Security PasswordEncoder (BCrypt) — nhất quán với SecurityConfig
        user.setPassword(passwordEncoder.encode(password));
        user.setFullName(fullName);
        user.setEmail(email);
        user.setRole("ROLE_USER"); // BUG FIX: Phải có prefix ROLE_ cho Spring Security
        user.setLocked(false);

        return userRepository.save(user);
    }

    /**
     * Xác thực login qua session (không qua Spring Security filter).
     */
    public User authenticate(String username, String password) {
        User user = userRepository.findByUsername(username).orElse(null);
        if (user == null) return null;
        if (user.isLocked()) return null;

        String stored = user.getPassword();
        if (stored == null || stored.isBlank()) return null;

        // Hỗ trợ mật khẩu BCrypt (cả jbcrypt lẫn Spring)
        if (passwordEncoder.matches(password, stored)) {
            return user;
        }

        // Tương thích ngược: plain text trong DB cũ → hash lại
        if (!stored.startsWith("$2")) {
            if (stored.equals(password)) {
                user.setPassword(passwordEncoder.encode(password));
                userRepository.save(user);
                return user;
            }
        }

        return null;
    }

    public void changePassword(User user, String newPassword) {
        user.setPassword(passwordEncoder.encode(newPassword));
        userRepository.save(user);
    }
}
