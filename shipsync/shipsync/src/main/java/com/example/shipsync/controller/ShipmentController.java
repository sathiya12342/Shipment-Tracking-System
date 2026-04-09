package com.example.shipsync.controller;

import com.example.shipsync.model.ShipmentBean;
import com.example.shipsync.service.ShipmentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/shipments")
@CrossOrigin("*") // React port-kku permission tharom
public class ShipmentController {

    @Autowired
    private ShipmentService shipmentService;

    @PostMapping("/add")
    public ShipmentBean addShipment(@RequestBody ShipmentBean shipment) {
        return shipmentService.createShipment(shipment);
    }

    @GetMapping("/all")
    public List<ShipmentBean> getAll() {
        return shipmentService.getAllShipments();
    }
}