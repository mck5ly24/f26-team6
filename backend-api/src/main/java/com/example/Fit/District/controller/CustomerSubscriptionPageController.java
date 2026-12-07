package com.example.Fit.District.controller;

import com.example.Fit.District.service.ProviderService;
import com.example.Fit.District.service.SubscriptionService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/customers/subscriptions")
public class CustomerSubscriptionPageController {

    private final SubscriptionService subscriptionService;
    private final ProviderService providerService;

    // Temporary demo customer
    private static final Long CUSTOMER_ID = 6L;

    public CustomerSubscriptionPageController(
            SubscriptionService subscriptionService,
            ProviderService providerService) {

        this.subscriptionService = subscriptionService;
        this.providerService = providerService;
    }

    @GetMapping
    public String viewSubscriptions(Model model) {

        model.addAttribute("providers",
                providerService.getAllProviders());

        model.addAttribute("subscriptions",
                subscriptionService.getCustomerSubscriptions(
                        CUSTOMER_ID));

        return "customer-subscriptions";
    }

    @PostMapping("/subscribe")
    public String subscribe(
            @RequestParam("providerId") Long providerId,
            RedirectAttributes redirectAttributes) {

        try {
            subscriptionService.subscribe(
                    CUSTOMER_ID, providerId);

            redirectAttributes.addFlashAttribute(
                    "success", "Subscription successful!");

        } catch (ResponseStatusException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getReason());
        }

        return "redirect:/customers/subscriptions";
    }

    @PostMapping("/unsubscribe")
    public String unsubscribe(
            @RequestParam("subscriptionId") Long subscriptionId,
            RedirectAttributes redirectAttributes) {

        boolean belongsToCustomer = subscriptionService
                .getCustomerSubscriptions(CUSTOMER_ID)
                .stream()
                .anyMatch(s -> s.getSubscriptionId()
                        .equals(subscriptionId));

        if (belongsToCustomer) {
            subscriptionService.deleteSubscription(
                    subscriptionId);

            redirectAttributes.addFlashAttribute(
                    "success", "Subscription removed.");
        } else {
            redirectAttributes.addFlashAttribute(
                    "error", "Subscription not found.");
        }

        return "redirect:/customers/subscriptions";
    }
}