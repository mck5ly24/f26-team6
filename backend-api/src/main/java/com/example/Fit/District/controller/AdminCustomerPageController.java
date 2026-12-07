package com.example.Fit.District.controller;

import com.example.Fit.District.service.AdminCustomerService;

import org.springframework.http.HttpStatus;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin/customers")
public class AdminCustomerPageController {

    private final AdminCustomerService adminCustomerService;

    public AdminCustomerPageController(
            AdminCustomerService adminCustomerService) {

        this.adminCustomerService = adminCustomerService;
    }

    private void verifyAdmin(Authentication authentication) {

        if (authentication == null ||
                !authentication.isAuthenticated()) {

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

    // Display all customer accounts
    @GetMapping
    public String showCustomers(
            Model model,
            Authentication authentication) {

        verifyAdmin(authentication);

        model.addAttribute(
                "customers",
                adminCustomerService.getAllCustomers());

        return "admin-customers";
    }

    // Suspend a customer account
    @PostMapping("/{id}/suspend")
    public String suspendCustomer(
            @PathVariable Long id,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        verifyAdmin(authentication);

        adminCustomerService.suspendCustomer(id);

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Customer account suspended successfully!");

        return "redirect:/admin/customers";
    }

    // Reactivate a customer account
    @PostMapping("/{id}/activate")
    public String activateCustomer(
            @PathVariable Long id,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

        verifyAdmin(authentication);

        adminCustomerService.activateCustomer(id);

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Customer account reactivated successfully!");

        return "redirect:/admin/customers";
    }
}