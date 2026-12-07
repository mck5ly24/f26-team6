package com.example.Fit.District.controller;

import com.example.Fit.District.entity.Product;
import com.example.Fit.District.service.ProductService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class CustomerProductPageController {

    private final ProductService productService;

    public CustomerProductPageController(
            ProductService productService) {
        this.productService = productService;
    }

    @GetMapping("/customers/products")
    public String browseProducts(Model model) {

        model.addAttribute("products",
                productService.getAllProducts()
                    .stream()
                    .filter(product ->
                        product.getModerationStatus()
                            == Product.ModerationStatus.APPROVED)
                    .toList());

        return "customer-products";
    }
}