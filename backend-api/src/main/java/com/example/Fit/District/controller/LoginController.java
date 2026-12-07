package com.example.Fit.District.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class LoginController {

    @GetMapping("/login")
    public String showLoginPage(
            @RequestParam(required = false) String error,
            @RequestParam(required = false) String logout,
            Model model) {

        if (error != null) {

            model.addAttribute(
                    "errorMessage",
                    "Invalid username or password. Please try again.");
        }

        if (logout != null) {

            model.addAttribute(
                    "successMessage",
                    "You have been logged out successfully.");
        }

        return "login";
    }
}