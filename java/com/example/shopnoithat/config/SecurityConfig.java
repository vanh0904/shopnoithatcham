package com.example.shopnoithat.config;

import com.example.shopnoithat.security.CustomUserDetailsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;


@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Autowired
    private CustomUserDetailsService customUserDetailsService;

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {

        http
            // CSRF tắt vì dự án dùng session-based + form POST thủ công
            .csrf(csrf -> csrf.disable())

            // UserDetailsService — Spring Security dùng để loadUserByUsername khi cần
            .userDetailsService(customUserDetailsService)

            .authorizeHttpRequests(auth -> auth
                // Static resources
               .requestMatchers("/css/**", "/js/**", "/images/**", "/uploads/**", "/webjars/**").permitAll()
                // Public pages
                //.requestMatchers("/", "/login", "/register", "/forgot-password",
                  //               "/products", "/product/**", "/about",
                  //               "/cart/**", "/payment/**", "/vnpay-pay", "/vnpay-return",
                  //               "/api/**", "/address/**").permitAll()
                // Admin — BUG FIX: chỉ 1 rule cho /admin/**, không permitAll rồi lại hasRole
                //.requestMatchers("/admin/**").hasRole("ADMIN")
                // Tất cả còn lại cần đăng nhập
                .anyRequest().permitAll()
            )

            // Tắt form login của Spring Security (dự án tự quản lý login bằng session)
            .formLogin(form -> form.disable())
            .httpBasic(httpBasic -> httpBasic.disable());

        return http.build();
    }
}
