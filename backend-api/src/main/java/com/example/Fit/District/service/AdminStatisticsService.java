package com.example.Fit.District.service;

import com.example.Fit.District.entity.Product;
import com.example.Fit.District.entity.Customer;
import com.example.Fit.District.entity.Review;
import com.example.Fit.District.entity.Subscription;

import com.example.Fit.District.repository.ProductRepository;
import com.example.Fit.District.repository.ProviderRepository;
import com.example.Fit.District.repository.CustomerRepository;
import com.example.Fit.District.repository.ReviewRepository;
import com.example.Fit.District.repository.SubscriptionRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class AdminStatisticsService {

    private final ProductRepository productRepository;
    private final ProviderRepository providerRepository;
    private final CustomerRepository customerRepository;
    private final ReviewRepository reviewRepository;
    private final SubscriptionRepository subscriptionRepository;

    public AdminStatisticsService(
            ProductRepository productRepository,
            ProviderRepository providerRepository,
            CustomerRepository customerRepository,
            ReviewRepository reviewRepository,
            SubscriptionRepository subscriptionRepository) {

        this.productRepository = productRepository;
        this.providerRepository = providerRepository;
        this.customerRepository = customerRepository;
        this.reviewRepository = reviewRepository;
        this.subscriptionRepository = subscriptionRepository;
    }

    @Transactional(readOnly = true)
    public Map<String, Long> getPlatformStatistics() {

        Map<String, Long> statistics = new LinkedHashMap<>();

        List<Product> products = productRepository.findAll();
        List<Customer> customers = customerRepository.findAll();
        List<Review> reviews = reviewRepository.findAll();
        List<Subscription> subscriptions =
                subscriptionRepository.findAll();

        // PROVIDER STATISTICS

        statistics.put(
                "totalProviders",
                providerRepository.count());

        // PRODUCT STATISTICS

        statistics.put(
                "totalProducts",
                (long) products.size());

        statistics.put(
                "pendingProducts",
                products.stream()
                        .filter(product ->
                                product.getModerationStatus()
                                        == Product.ModerationStatus.PENDING)
                        .count());

        statistics.put(
                "approvedProducts",
                products.stream()
                        .filter(product ->
                                product.getModerationStatus()
                                        == Product.ModerationStatus.APPROVED)
                        .count());

        statistics.put(
                "rejectedProducts",
                products.stream()
                        .filter(product ->
                                product.getModerationStatus()
                                        == Product.ModerationStatus.REJECTED)
                        .count());

        // CUSTOMER STATISTICS

        statistics.put(
                "totalCustomers",
                (long) customers.size());

        statistics.put(
                "activeCustomers",
                customers.stream()
                        .filter(customer ->
                                "ACTIVE".equalsIgnoreCase(
                                        customer.getAccountStatus()))
                        .count());

        statistics.put(
                "suspendedCustomers",
                customers.stream()
                        .filter(customer ->
                                "SUSPENDED".equalsIgnoreCase(
                                        customer.getAccountStatus()))
                        .count());

        // REVIEW STATISTICS

        statistics.put(
                "totalReviews",
                (long) reviews.size());

        statistics.put(
                "approvedReviews",
                reviews.stream()
                        .filter(review ->
                                review.getModerationStatus()
                                        == Review.ModerationStatus.APPROVED)
                        .count());

        statistics.put(
                "pendingReviews",
                reviews.stream()
                        .filter(review ->
                                review.getModerationStatus()
                                        == Review.ModerationStatus.PENDING)
                        .count());

        statistics.put(
                "removedReviews",
                reviews.stream()
                        .filter(review ->
                                review.getModerationStatus() != null
                                        && "REMOVED".equals(
                                                review.getModerationStatus().name()))
                        .count());

        // SUBSCRIPTION STATISTICS

        statistics.put(
                "activeSubscriptions",
                subscriptions.stream()
                        .filter(subscription ->
                                "ACTIVE".equalsIgnoreCase(
                                        subscription.getStatus()))
                        .count());

        return statistics;
    }
}