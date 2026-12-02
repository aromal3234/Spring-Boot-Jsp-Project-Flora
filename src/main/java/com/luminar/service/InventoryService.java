package com.luminar.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.luminar.entity.Inventory;
import com.luminar.repository.InventoryRepository;

@Service
public class InventoryService {

    @Autowired
    private InventoryRepository inventoryRepository;

    // Get all inventory
    public List<Inventory> getAllInventory() {
        return inventoryRepository.findAll();
    }

    // Get inventory by flower ID
    public Optional<Inventory> getInventoryByFlowerId(Long flowerId) {
        return inventoryRepository.findByFlower_FlowerId(flowerId);
    }

    // Update quantity
    public Inventory updateQuantity(Long flowerId, BigDecimal quantity) {

        if (quantity.compareTo(BigDecimal.ZERO) < 0) {
            throw new RuntimeException("Quantity cannot be negative");
        }

        Inventory inventory = inventoryRepository
                .findByFlower_FlowerId(flowerId)
                .orElseThrow(() -> new RuntimeException("Inventory not found"));

        inventory.setQuantityAvailable(quantity);

        return inventoryRepository.save(inventory);
    }

    // Get low-stock inventory
    public List<Inventory> getLowStockInventory() {
        return inventoryRepository.findLowStock();
    }
    public List<Inventory> getInventoryByFarmer(Long farmerId) {
        return inventoryRepository.findByFlower_Farmer_FarmerId(farmerId);
    }

    // Get inventory by ID
    public Optional<Inventory> getInventoryById(Long id) {
        return inventoryRepository.findById(id);
    }
}