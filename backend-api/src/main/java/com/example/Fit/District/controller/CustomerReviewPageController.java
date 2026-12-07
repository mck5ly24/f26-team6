package com.example.Fit.District.controller;

import com.example.Fit.District.entity.Product;
import com.example.Fit.District.entity.Review;
import com.example.Fit.District.service.ProductService;
import com.example.Fit.District.service.ReviewService;
import com.example.Fit.District.repository.ReviewRepository;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/customers/reviews")
public class CustomerReviewPageController {

    private final ProductService productService;
    private final ReviewService reviewService;
    private final ReviewRepository reviewRepository;

    private static final Long CUSTOMER_ID = 6L;

    public CustomerReviewPageController(
            ProductService productService,
            ReviewService reviewService,
            ReviewRepository reviewRepository) {

        this.productService = productService;
        this.reviewService = reviewService;
        this.reviewRepository = reviewRepository;
    }

    @GetMapping
    public String viewReviews(Model model) {

        model.addAttribute("products",
                productService.getAllProducts()
                    .stream()
                    .filter(product ->
                        product.getModerationStatus()
                            == Product.ModerationStatus.APPROVED)
                    .toList());

        model.addAttribute("reviews",
                reviewRepository
                    .findByCustomerCustomerId(CUSTOMER_ID));

        return "customer-reviews";
    }

    @PostMapping("/submit")
    public String submitReview(
            @RequestParam("productId") Long productId,
            @RequestParam("rating") int rating,
            @RequestParam("comment") String comment,
            RedirectAttributes redirectAttributes) {

        boolean approvedProduct = productService
                .getAllProducts()
                .stream()
                .anyMatch(product ->
                    product.getId().equals(productId)
                    && product.getModerationStatus()
                        == Product.ModerationStatus.APPROVED);

        if (!approvedProduct || comment.length() > 2000) {

            redirectAttributes.addFlashAttribute(
                    "error", "Invalid product or review.");

            return "redirect:/customers/reviews";
        }

        try {

            Review review = new Review();

            review.setRating(rating);
            review.setComment(comment);

            reviewService.createReview(
                    CUSTOMER_ID,
                    productId,
                    review);

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Review submitted! Awaiting administrator approval.");

        } catch (ResponseStatusException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getReason());
        }

        return "redirect:/customers/reviews";
    }
}