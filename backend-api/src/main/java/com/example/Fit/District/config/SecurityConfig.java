package com.example.Fit.District.config;

import jakarta.servlet.DispatcherType;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;
import org.springframework.core.annotation.Order;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.provisioning.InMemoryUserDetailsManager;
import org.springframework.security.web.SecurityFilterChain;

@Profile("!demo")
@Configuration
public class SecurityConfig {

    // API authentication for terminal testing
    @Bean
    @Order(1)
    public SecurityFilterChain apiSecurityFilterChain(
            HttpSecurity http) throws Exception {

        http
                .securityMatcher("/api/**")

                .csrf(csrf -> csrf.disable())

                .sessionManagement(session -> session
                        .sessionCreationPolicy(
                                SessionCreationPolicy.STATELESS))

                .authorizeHttpRequests(auth -> auth

                        // Administrator API
                        .requestMatchers("/api/admin/**")
                        .hasRole("ADMIN")

                        // Provider replies
                        .requestMatchers(
                                HttpMethod.POST,
                                "/api/provider-replies/provider/*/review/*")
                        .hasAnyRole("PROVIDER", "ADMIN")

                        .requestMatchers("/api/provider-replies/**")
                        .authenticated()

                        // Provider management
                        .requestMatchers(
                                HttpMethod.POST,
                                "/api/providers",
                                "/api/providers/")
                        .hasRole("ADMIN")

                        .requestMatchers(
                                HttpMethod.PUT,
                                "/api/providers/*")
                        .hasRole("ADMIN")

                        .requestMatchers(
                                HttpMethod.DELETE,
                                "/api/providers/*")
                        .hasRole("ADMIN")

                        // Provider customer activity
                        .requestMatchers(
                                HttpMethod.GET,
                                "/api/providers/*/customer-activity")
                        .hasRole("PROVIDER")

                        // Product management
                        .requestMatchers(
                                HttpMethod.POST,
                                "/api/products/provider/*",
                                "/api/providers/*/products")
                        .hasRole("PROVIDER")

                        .requestMatchers(
                                HttpMethod.PUT,
                                "/api/products/*")
                        .hasRole("PROVIDER")

                        .requestMatchers(
                                HttpMethod.DELETE,
                                "/api/products/*")
                        .hasRole("PROVIDER")

                        // Public provider and product listings
                        .requestMatchers(
                                HttpMethod.GET,
                                "/api/providers/**",
                                "/api/products/**")
                        .permitAll()

                        // All other API endpoints
                        .anyRequest()
                        .authenticated())

                .httpBasic(Customizer.withDefaults());

        return http.build();
    }

    // Website authentication
    @Bean
    @Order(2)
    public SecurityFilterChain securityFilterChain(
            HttpSecurity http) throws Exception {

        http

                // Website authorization
                .authorizeHttpRequests(auth -> auth

                        .dispatcherTypeMatchers(DispatcherType.ERROR)
                        .permitAll()

                        // Public login and static resources
                        .requestMatchers(
                                "/",
                                "/login",
                                "/error",
                                "/styles.css",
                                "/css/**",
                                "/js/**",
                                "/images/**",
                                "/script.js",
                                "/favicon.ico")
                        .permitAll()

                        // Public customer registration
                        .requestMatchers(
                                HttpMethod.GET,
                                "/customers/register")
                        .permitAll()

                        .requestMatchers(
                                HttpMethod.POST,
                                "/customers/register")
                        .permitAll()

                        // Administrator portal
                        .requestMatchers("/admin/**")
                        .hasRole("ADMIN")

                        // Provider portal
                        .requestMatchers("/provider/**")
                        .hasRole("PROVIDER")

                        // Customer portal
                        .requestMatchers("/customers/**")
                        .hasRole("USER")

                        .anyRequest()
                        .authenticated())

                // Custom website login
                .formLogin(form -> form

                        .loginPage("/login")

                        .loginProcessingUrl("/login")

                        .failureUrl("/login?error")

                        .successHandler(
                                (request, response, authentication) -> {

                            String destination = "/login";

                            boolean isAdmin = authentication
                                    .getAuthorities()
                                    .stream()
                                    .anyMatch(authority ->
                                            authority.getAuthority()
                                                    .equals("ROLE_ADMIN"));

                            boolean isProvider = authentication
                                    .getAuthorities()
                                    .stream()
                                    .anyMatch(authority ->
                                            authority.getAuthority()
                                                    .equals("ROLE_PROVIDER"));

                            boolean isCustomer = authentication
                                    .getAuthorities()
                                    .stream()
                                    .anyMatch(authority ->
                                            authority.getAuthority()
                                                    .equals("ROLE_USER"));

                            if (isAdmin) {

                                destination = "/admin/dashboard";

                            } else if (isProvider) {

                                destination = "/provider/dashboard";

                            } else if (isCustomer) {

                                // Temporary demo customer destination
                                destination = "/customers/profile/6";
                            }

                            response.sendRedirect(
                                    request.getContextPath()
                                            + destination);
                        })

                        .permitAll())

                // Secure website logout
                .logout(logout -> logout

                        .logoutUrl("/logout")

                        .logoutSuccessUrl("/login?logout")

                        .invalidateHttpSession(true)

                        .clearAuthentication(true)

                        .deleteCookies("JSESSIONID")

                        .permitAll());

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