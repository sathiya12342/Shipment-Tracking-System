package com.example.shipsync.service;

import com.example.shipsync.model.ShipmentBean;
import com.example.shipsync.repository.ShipmentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
public class ShipmentService {

    @Autowired
    private ShipmentRepository shipmentRepository;

    public ShipmentBean createShipment(ShipmentBean shipment) {
        // Logic: Generating Unique Tracking ID
        String trackingId = "SYNC-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
        shipment.setTrackingNumber(trackingId);
        
        // Logic: Setting Default values
        shipment.setStatus("IN_TRANSIT");
        shipment.setCreatedAt(LocalDateTime.now());
        shipment.setEstimatedDelivery(LocalDateTime.now().plusDays(5)); // 5 days delivery logic
        
        return shipmentRepository.save(shipment);
    }

    public List<ShipmentBean> getAllShipments() {
        return shipmentRepository.findAll();
    }
}