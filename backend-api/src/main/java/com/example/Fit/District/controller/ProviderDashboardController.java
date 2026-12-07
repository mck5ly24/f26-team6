package com.example.Fit.District.controller;

import com.example.Fit.District.entity.Provider;
import com.example.Fit.District.entity.Product;
import com.example.Fit.District.repository.SubscriptionRepository;
import com.example.Fit.District.service.ProductService;
import com.example.Fit.District.service.ProviderAuthorizationService;
import com.example.Fit.District.service.ProviderCustomerActivityService;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/provider")
public class ProviderDashboardController {

    private final ProductService productService;
    private final ProviderAuthorizationService authorizationService;
    private final ProviderCustomerActivityService activityService;
    private final SubscriptionRepository subscriptionRepository;

    public ProviderDashboardController(
            ProductService productService,
            ProviderAuthorizationService authorizationService,
            ProviderCustomerActivityService activityService,
            SubscriptionRepository subscriptionRepository) {

        this.productService = productService;
        this.authorizationService = authorizationService;
        this.activityService = activityService;
        this.subscriptionRepository = subscriptionRepository;
    }

    @GetMapping("/dashboard")
    public String dashboard(
            Model model,
            Authentication authentication) {

        Provider provider =
                authorizationService.getAuthenticatedProvider(authentication);

        var products =
                productService.getProductsByProvider(provider.getId());

        var activity =
                activityService.getCustomerActivity(provider.getId());

        long activeSubscribers =
                subscriptionRepository.countByProvider_IdAndStatus(
                        provider.getId(), "ACTIVE");

        double averageRating = activity.stream()
                .mapToInt(review -> review.rating())
                .average()
                .orElse(0.0);

        model.addAttribute("provider", provider);
        model.addAttribute("totalProducts", products.size());
        model.addAttribute("activeSubscribers", activeSubscribers);
        model.addAttribute("totalReviews", activity.size());
        model.addAttribute("averageRating", averageRating);
        model.addAttribute("activity", activity);

        return "provider-dashboard";
    }
}