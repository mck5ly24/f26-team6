package com.example.Fit.District.controller;

import com.example.Fit.District.entity.Provider;
import com.example.Fit.District.service.ProviderAuthorizationService;
import com.example.Fit.District.service.ProviderCustomerActivityService;
import com.example.Fit.District.service.ProviderReplyService;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;

@Controller
@RequestMapping("/provider")
public class ProviderReviewsController {

    private final ProviderAuthorizationService authorizationService;
    private final ProviderCustomerActivityService activityService;
    private final ProviderReplyService replyService;

    public ProviderReviewsController(
            ProviderAuthorizationService authorizationService,
            ProviderCustomerActivityService activityService,
            ProviderReplyService replyService) {

        this.authorizationService = authorizationService;
        this.activityService = activityService;
        this.replyService = replyService;
    }

    @GetMapping("/reviews")
    public String showReviews(
            Model model,
            Authentication authentication) {

        Provider provider =
                authorizationService.getAuthenticatedProvider(authentication);

        model.addAttribute("provider", provider);

        model.addAttribute(
                "reviews",
                activityService.getCustomerActivity(provider.getId()));

        model.addAttribute(
                "replies",
                replyService.getRepliesByProvider(provider.getId()));

        return "provider-reviews";
    }

    @PostMapping("/reviews/{reviewId}/reply")
    public String replyToReview(
            @PathVariable Long reviewId,
            @RequestParam String message,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        Provider provider =
                authorizationService.getAuthenticatedProvider(authentication);

        boolean ownsReview = activityService
                .getCustomerActivity(provider.getId())
                .stream()
                .anyMatch(review -> review.reviewId().equals(reviewId));

        if (!ownsReview) {
            throw new ResponseStatusException(
                    HttpStatus.FORBIDDEN,
                    "You cannot reply to this review");
        }

        if (message.isBlank()) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Please enter a reply.");

            return "redirect:/provider/reviews";
        }

        replyService.createReply(
                provider.getId(),
                reviewId,
                message.trim());

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Reply posted successfully!");

        return "redirect:/provider/reviews";
    }
}