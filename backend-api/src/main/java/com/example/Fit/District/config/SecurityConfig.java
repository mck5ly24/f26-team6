
package com.example.Fit.District.config;

import jakarta.servlet.DispatcherType;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.provisioning.InMemoryUserDetailsManager;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.context.annotation.Profile;

@Profile("!demo")
@Configuration
public class SecurityConfig {

    @Bean
    public SecurityFilterChain securityFilterChain(
            HttpSecurity http) throws Exception {

      http
    .csrf(csrf -> csrf
        .ignoringRequestMatchers("/api/**"))

    .authorizeHttpRequests(auth -> auth

        // Allow error dispatches
        .dispatcherTypeMatchers(DispatcherType.ERROR)
        .permitAll()

        // Public customer registration
        .requestMatchers(HttpMethod.GET, "/customers/register")
        .permitAll()

        .requestMatchers(HttpMethod.POST, "/customers/register")
        .permitAll()

        // Public resources
        .requestMatchers(
            "/error",
            "/styles.css",
            "/images/**",
            "/script.js",
            "/favicon.ico")
        .permitAll()

        // Administrator endpoints
        .requestMatchers("/api/admin/**")
        .hasRole("ADMIN")

        // Provider replies
        .requestMatchers(
            HttpMethod.POST,
            "/api/provider-replies/provider/*/review/*")
        .hasAnyRole("PROVIDER", "ADMIN")

        .requestMatchers("/api/provider-replies/**")
        .authenticated()

        // Provider portal
        .requestMatchers("/provider/**")
        .hasRole("PROVIDER")

        // Customer profile
        .requestMatchers("/customers/profile/**")
        .hasRole("USER")

        // Provider management
        .requestMatchers(
            HttpMethod.POST,
            "/api/providers", "/api/providers/")
        .hasRole("ADMIN")

        .requestMatchers(HttpMethod.PUT, "/api/providers/*")
        .hasRole("ADMIN")

        .requestMatchers(HttpMethod.DELETE, "/api/providers/*")
        .hasRole("ADMIN")

        .requestMatchers(HttpMethod.GET, "/api/providers/**")
        .permitAll()

        // Product management
        .requestMatchers(
            HttpMethod.POST,
            "/api/products/provider/*",
            "/api/providers/*/products")
        .hasRole("PROVIDER")

        .requestMatchers(HttpMethod.PUT, "/api/products/*")
        .hasRole("PROVIDER")

        .requestMatchers(HttpMethod.DELETE, "/api/products/*")
        .hasRole("PROVIDER")

        .requestMatchers(HttpMethod.GET, "/api/products/**")
        .permitAll()

        // All other endpoints
        .anyRequest()
        .authenticated())

    .httpBasic(Customizer.withDefaults());
        return http.build();
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    public UserDetailsService userDetailsService(
            PasswordEncoder passwordEncoder,
            @Value("${APP_ADMIN_USERNAME}") String adminUsername,
            @Value("${APP_ADMIN_PASSWORD}") String adminPassword,
            @Value("${APP_USER_USERNAME}") String userUsername,
            @Value("${APP_USER_PASSWORD}") String userPassword,
            @Value("${APP_PROVIDER_USERNAME}") String providerUsername,
            @Value("${APP_PROVIDER_PASSWORD}") String providerPassword) {

        UserDetails admin = User.withUsername(adminUsername)
                .password(passwordEncoder.encode(adminPassword))
                .roles("ADMIN")
                .build();

        UserDetails regularUser = User.withUsername(userUsername)
                .password(passwordEncoder.encode(userPassword))
                .roles("USER")
                .build();

        UserDetails provider = User.withUsername(providerUsername)
                .password(passwordEncoder.encode(providerPassword))
                .roles("PROVIDER")
                .build();

        return new InMemoryUserDetailsManager(
                admin,
                regularUser,
                provider);
    }
}
