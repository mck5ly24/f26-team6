package com.example.Fit.District.repository;

import com.example.Fit.District.entity.Subscription;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SubscriptionRepository
        extends JpaRepository<Subscription, Long> {

    // Load subscriptions and their associated providers
    @EntityGraph(attributePaths = {"provider"})
    List<Subscription> findByCustomer_CustomerId(
            Long customerId);

    // Check for duplicate subscriptions
    boolean existsByCustomer_CustomerIdAndProvider_Id(
            Long customerId, Long providerId);

    long countByProvider_IdAndStatus(
            Long providerId, String status);

    long countByProvider_Id(Long providerId);
}