package com.example.Fit.District.service;

import com.example.Fit.District.entity.Product;
import com.example.Fit.District.entity.Customer;
import com.example.Fit.District.entity.PurchaseOrder;
import com.example.Fit.District.repository.PurchaseOrderRepository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;

@Service
public class PurchaseOrderService {

    private final PurchaseOrderRepository orderRepository;
    private final EntityManager entityManager;

    public PurchaseOrderService(
            PurchaseOrderRepository orderRepository,
            EntityManager entityManager) {

        this.orderRepository = orderRepository;
        this.entityManager = entityManager;
    }

    @Transactional
    public PurchaseOrder purchase(
            Long customerId,
            Long productId,
            int quantity) {

        if (quantity <= 0) {
            throw new IllegalArgumentException(
                    "Quantity must be at least one.");
        }

        Customer customer = entityManager.find(
                Customer.class, customerId);

        if (customer == null ||
                !"ACTIVE".equals(customer.getAccountStatus())) {

            throw new IllegalArgumentException(
                    "Customer account is not active.");
        }

        Product product = entityManager.find(
                Product.class,
                productId,
                LockModeType.PESSIMISTIC_WRITE);

        if (product == null) {
            throw new IllegalArgumentException(
                    "Product not found.");
        }

        if (product.getModerationStatus()
                != Product.ModerationStatus.APPROVED) {

            throw new IllegalArgumentException(
                    "Product is not available.");
        }

        if (product.getStockQuantity() < quantity) {
            throw new IllegalArgumentException(
                    "Insufficient inventory.");
        }

        BigDecimal total = product.getPrice()
                .multiply(BigDecimal.valueOf(quantity));

        product.setStockQuantity(
                product.getStockQuantity() - quantity);

        PurchaseOrder order = new PurchaseOrder(
                customerId,
                productId,
                product.getName(),
                quantity,
                total);

        return orderRepository.save(order);
    }

    public List<PurchaseOrder> getPurchaseHistory(
            Long customerId) {

        return orderRepository
                .findByCustomerIdOrderByOrderDateDesc(
                        customerId);
    }
}