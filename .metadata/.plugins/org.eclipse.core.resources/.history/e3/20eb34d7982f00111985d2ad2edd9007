package com.example.shipsync.repository;

import com.example.shipsync.model.ShipmentBean;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface ShipmentRepository extends JpaRepository<ShipmentBean, Long> {
    // Tracking ID vachu search panna custom method
    Optional<ShipmentBean> findByTrackingNumber(String trackingNumber);
}
