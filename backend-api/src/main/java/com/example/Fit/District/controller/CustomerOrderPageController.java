package com.example.Fit.District.controller;

import com.example.Fit.District.service.PurchaseOrderService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/customers/orders")
public class CustomerOrderPageController {

    private final PurchaseOrderService orderService;

    // Existing demonstration customer account
    private static final Long CUSTOMER_ID = 6L;

    public CustomerOrderPageController(
            PurchaseOrderService orderService) {

        this.orderService = orderService;
    }

    @GetMapping
    public String viewOrders(Model model) {

        model.addAttribute("orders",
                orderService.getPurchaseHistory(
                        CUSTOMER_ID));

        return "customer-orders";
    }

    @PostMapping("/purchase")
    public String purchase(
            @RequestParam("productId") Long productId,
            @RequestParam("quantity") int quantity,
            RedirectAttributes redirectAttributes) {

        try {

            orderService.purchase(
                    CUSTOMER_ID,
                    productId,
                    quantity);

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Purchase completed successfully!");

            return "redirect:/customers/orders";

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());

            return "redirect:/customers/products";
        }
    }
}