package com.example.Fit.District.repository;

import com.example.Fit.District.entity.PurchaseOrder;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface PurchaseOrderRepository
        extends JpaRepository<PurchaseOrder, Long> {

    List<PurchaseOrder> findByCustomerIdOrderByOrderDateDesc(
            Long customerId);
}