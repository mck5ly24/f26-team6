package com.example.Fit.District.controller;

import com.example.Fit.District.entity.Provider;
import com.example.Fit.District.service.ProviderService;
import com.example.Fit.District.service.ProviderAuthorizationService;
import com.example.Fit.District.service.ProductService;
import com.example.Fit.District.repository.SubscriptionRepository;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

@Controller
@RequestMapping("/provider")
public class ProviderProfileController {

    private final ProviderService providerService;
    private final ProviderAuthorizationService authorizationService;
    private final ProductService productService;
    private final SubscriptionRepository subscriptionRepository;

    public ProviderProfileController(
            ProviderService providerService,
            ProviderAuthorizationService authorizationService,
            ProductService productService,
            SubscriptionRepository subscriptionRepository) {

        this.providerService = providerService;
        this.authorizationService = authorizationService;
        this.productService = productService;
        this.subscriptionRepository = subscriptionRepository;
    }

    // View provider profile
    @GetMapping("/profile")
    public String showProfile(
            Model model,
            Authentication authentication) {

        if (!authorizationService.hasProviderProfile(authentication)) {
            return "redirect:/provider/register";
        }

        Provider provider =
                authorizationService.getAuthenticatedProvider(authentication);

        model.addAttribute("provider", provider);

        return "provider-profile";
    }

    // Update provider profile
    @PostMapping("/profile")
    public String updateProfile(
            @RequestParam String businessName,
            @RequestParam String contactName,
            @RequestParam String phone,
            @RequestParam String description,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        Provider provider =
                authorizationService.getAuthenticatedProvider(authentication);

        if (businessName.isBlank() || contactName.isBlank()) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Business name and contact name are required.");

            return "redirect:/provider/profile";
        }

        provider.setBusinessName(businessName.trim());
        provider.setContactName(contactName.trim());
        provider.setPhone(phone.trim());
        provider.setDescription(description.trim());

        providerService.updateProvider(provider.getId(), provider)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Provider not found"));

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Profile updated successfully!");

        return "redirect:/provider/profile";
    }

    // Display provider registration page
    @GetMapping("/register")
    public String showRegistration(
            Model model,
            Authentication authentication) {

        if (authorizationService.hasProviderProfile(authentication)) {
            return "redirect:/provider/profile";
        }

        model.addAttribute(
                "providerEmail",
                authorizationService.getAuthorizedEmail(authentication));

        return "provider-register";
    }

    // Create a provider profile
    @PostMapping("/register")
    public String registerProvider(
            @RequestParam String businessName,
            @RequestParam String contactName,
            @RequestParam String phone,
            @RequestParam String description,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        String email =
                authorizationService.getAuthorizedEmail(authentication);

        if (authorizationService.hasProviderProfile(authentication)) {
            return "redirect:/provider/profile";
        }

        if (businessName.isBlank() || contactName.isBlank()) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Business name and contact name are required.");

            return "redirect:/provider/register";
        }

        Provider provider = new Provider();

        provider.setBusinessName(businessName.trim());
        provider.setContactName(contactName.trim());
        provider.setEmail(email);
        provider.setPhone(phone.trim());
        provider.setDescription(description.trim());

        try {
            providerService.createProvider(provider);

        } catch (DataIntegrityViolationException ex) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Unable to create provider profile. The account may already exist.");

            return "redirect:/provider/register";
        }

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Provider profile created successfully!");

        return "redirect:/provider/profile";
    }

    // Delete the authenticated provider's profile
    @PostMapping("/profile/delete")
    public String deleteProfile(
            @RequestParam String confirmation,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        Provider provider =
                authorizationService.getAuthenticatedProvider(authentication);

        // Require explicit confirmation
        if (!"DELETE".equals(confirmation)) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "You must type DELETE to confirm.");

            return "redirect:/provider/profile";
        }

        // Prevent deletion while associated records exist
        boolean hasProducts =
                !productService.getProductsByProvider(
                        provider.getId()).isEmpty();

        boolean hasSubscriptions =
                subscriptionRepository.countByProvider_Id(
                        provider.getId()) > 0;

        if (hasProducts || hasSubscriptions) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Your profile cannot be deleted while products or subscriptions exist.");

            return "redirect:/provider/profile";
        }

        try {

            if (!providerService.deleteProvider(provider.getId())) {

                redirectAttributes.addFlashAttribute(
                        "errorMessage",
                        "Provider profile could not be found.");

                return "redirect:/provider/register";
            }

        } catch (DataIntegrityViolationException ex) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Your profile has associated records and cannot be deleted.");

            return "redirect:/provider/profile";
        }

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Provider profile deleted successfully.");

        return "redirect:/provider/register";
    }
}