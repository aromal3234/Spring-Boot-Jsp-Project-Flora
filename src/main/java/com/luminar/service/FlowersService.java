package com.luminar.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.luminar.entity.Flowers;
import com.luminar.entity.Inventory;
import com.luminar.entity.OrderItems;
import com.luminar.repository.FlowersRepository;
import com.luminar.repository.InventoryRepository;
import com.luminar.repository.OrderItemsRepository;

@Service
public class FlowersService {

    @Autowired
    private FlowersRepository flowersRepository;

    @Autowired
    private InventoryRepository inventoryRepository;

    @Autowired
    private OrderItemsRepository orderItemsRepository;

    // Add flower
    @Transactional
    public Flowers addFlower(Flowers flower, BigDecimal initialStock) {

        if (initialStock == null ||
                initialStock.compareTo(BigDecimal.ZERO) < 0) {

            throw new RuntimeException("Invalid initial stock");
        }

        Flowers savedFlower = flowersRepository.save(flower);

        Inventory inventory = new Inventory();

        inventory.setFlower(savedFlower);
        inventory.setQuantityAvailable(initialStock);

        inventoryRepository.save(inventory);

        return savedFlower;
    }

    // Get all flowers
    public List<Flowers> getAllFlowers() {
        return flowersRepository.findAll();
    }

    // Get flowers by farmer
    public List<Flowers> getFlowersByFarmer(Long farmerId) {
        return flowersRepository.findByFarmer_FarmerId(farmerId);
    }

    // Get flower by ID
    public Optional<Flowers> getFlowerById(Long id) {
        return flowersRepository.findById(id);
    }

    // Search flowers
    public List<Flowers> searchFlowers(String name) {
        return flowersRepository
                .findByFlowerNameContainingIgnoreCase(name);
    }

    // Update flower
    public Flowers updateFlower(Long id, Flowers updatedFlower) {

        Flowers flower = flowersRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Flower not found"));

        flower.setFlowerName(updatedFlower.getFlowerName());
        flower.setDescription(updatedFlower.getDescription());
        flower.setPricePerUnit(updatedFlower.getPricePerUnit());
        flower.setUnit(updatedFlower.getUnit());
        flower.setImageUrl(updatedFlower.getImageUrl());

        return flowersRepository.save(flower);
    }

    // Delete flower
    @Transactional
    public void deleteFlower(Long id) {
        Flowers flower = flowersRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Flower not found"));

        if (flower.getInventory() != null) {
            inventoryRepository.delete(flower.getInventory());
        }

        List<OrderItems> orderItems = orderItemsRepository.findByFlower_FlowerId(id);
        if (!orderItems.isEmpty()) {
            orderItemsRepository.deleteAll(orderItems);
        }

        flowersRepository.delete(flower);
    }
}