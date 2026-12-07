package com.example.Fit.District.controller;

import com.example.Fit.District.service.AdminProductService;
import com.example.Fit.District.service.AdminReviewService;
import com.example.Fit.District.service.AdminStatisticsService;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

@Controller
@RequestMapping("/admin")
public class AdminMvcController {

    private final AdminProductService productService;
    private final AdminReviewService reviewService;
    private final AdminStatisticsService statisticsService;

    public AdminMvcController(
            AdminProductService productService,
            AdminReviewService reviewService,
            AdminStatisticsService statisticsService) {

        this.productService = productService;
        this.reviewService = reviewService;
        this.statisticsService = statisticsService;
    }

    // Verify administrator permissions
    private void verifyAdmin(Authentication authentication) {

        if (authentication == null
                || !authentication.isAuthenticated()) {

            throw new ResponseStatusException(
                    HttpStatus.UNAUTHORIZED,
                    "Authentication required");
        }

        boolean isAdmin = authentication.getAuthorities()
                .stream()
                .anyMatch(authority ->
                        authority.getAuthority().equals("ROLE_ADMIN"));

        if (!isAdmin) {

            throw new ResponseStatusException(
                    HttpStatus.FORBIDDEN,
                    "Administrator access required");
        }
    }

    // Admin dashboard
    @GetMapping("/dashboard")
    public String dashboard(
            Model model,
            Authentication authentication) {

        verifyAdmin(authentication);

        model.addAttribute(
                "statistics",
                statisticsService.getPlatformStatistics());

        model.addAttribute(
                "pendingProductCount",
                productService.getPendingProducts().size());

        model.addAttribute(
                "pendingReviewCount",
                reviewService.getPendingReviews().size());

        return "admin-dashboard";
    }

    // Product moderation page
    @GetMapping("/products")
    public String showProducts(
            Model model,
            Authentication authentication) {

        verifyAdmin(authentication);

        model.addAttribute(
                "products",
                productService.getPendingProducts());

        return "admin-products";
    }

    // Approve product
    @PostMapping("/products/{id}/approve")
    public String approveProduct(
            @PathVariable Long id,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        verifyAdmin(authentication);

        productService.approveProduct(id);

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Product approved successfully!");

        return "redirect:/admin/products";
    }

    // Reject product
    @PostMapping("/products/{id}/reject")
    public String rejectProduct(
            @PathVariable Long id,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        verifyAdmin(authentication);

        productService.rejectProduct(id);

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Product rejected successfully.");

        return "redirect:/admin/products";
    }

    // Review moderation page
    @GetMapping("/reviews")
    public String showReviews(
            Model model,
            Authentication authentication) {

        verifyAdmin(authentication);

        model.addAttribute(
                "reviews",
                reviewService.getAllReviews());

        return "admin-reviews";
    }

    // Approve customer review
    @PostMapping("/reviews/{id}/approve")
    public String approveReview(
            @PathVariable Long id,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        verifyAdmin(authentication);

        reviewService.approveReview(id);

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Review approved successfully!");

        return "redirect:/admin/reviews";
    }

    // Remove customer review
    @PostMapping("/reviews/{id}/remove")
    public String removeReview(
            @PathVariable Long id,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        verifyAdmin(authentication);

        reviewService.removeReview(id);

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Review removed successfully.");

        return "redirect:/admin/reviews";
    }

    // Platform statistics page
    @GetMapping("/statistics")
    public String showStatistics(
            Model model,
            Authentication authentication) {

        verifyAdmin(authentication);

        model.addAttribute(
                "statistics",
                statisticsService.getPlatformStatistics());

        return "admin-statistics";
    }
}