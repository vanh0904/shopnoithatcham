package com.example.shopnoithat.repository;
import com.example.shopnoithat.entity.User;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserRepository extends JpaRepository<User, Long> {
    //User findByUsername(String username);
    Optional<User> findByUsername(String username);
    Optional<User> findByEmail(String email);
    Page<User> findAll(Pageable pageable);
    Page<User> findByUsernameContainingIgnoreCaseOrFullNameContainingIgnoreCaseOrEmailContainingIgnoreCase(
            String username, String fullName, String email, Pageable pageable);
    Page<User> findByRoleNotContainingIgnoreCase(String role, Pageable pageable);
    Page<User> findByRoleNotContainingIgnoreCaseAndUsernameContainingIgnoreCaseOrRoleNotContainingIgnoreCaseAndFullNameContainingIgnoreCaseOrRoleNotContainingIgnoreCaseAndEmailContainingIgnoreCase(
            String role1, String username, String role2, String fullName, String role3, String email, Pageable pageable);
}
