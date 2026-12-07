package com.example.Fit.District.controller;

import com.example.Fit.District.entity.Provider;
import com.example.Fit.District.service.ProviderService;
import com.example.Fit.District.service.ProviderAuthorizationService;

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

    public ProviderProfileController(
            ProviderService providerService,
            ProviderAuthorizationService authorizationService) {

        this.providerService = providerService;
        this.authorizationService = authorizationService;
    }

    @GetMapping("/profile")
    public String showProfile(
            Model model,
            Authentication authentication) {

        Provider provider =
                authorizationService.getAuthenticatedProvider(authentication);

        model.addAttribute("provider", provider);

        return "provider-profile";
    }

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

        provider.setBusinessName(businessName);
        provider.setContactName(contactName);
        provider.setPhone(phone);
        provider.setDescription(description);

        providerService.updateProvider(provider.getId(), provider)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Provider not found"));

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Profile updated successfully!");

        return "redirect:/provider/profile";
    }
}