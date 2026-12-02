package com.luminar.service;

import java.math.BigDecimal;
import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.luminar.entity.Farmer;
import com.luminar.entity.Flowers;
import com.luminar.entity.Inventory;
import com.luminar.entity.OrderItems;
import com.luminar.entity.Orders;

import com.luminar.repository.FarmerRepository;
import com.luminar.repository.FlowersRepository;
import com.luminar.repository.InventoryRepository;
import com.luminar.repository.OrdersRepository;

@Service
public class OrdersService {

    @Autowired
    private OrdersRepository ordersRepository;

    @Autowired
    private FarmerRepository farmerRepository;

    @Autowired
    private FlowersRepository flowersRepository;

    @Autowired
    private InventoryRepository inventoryRepository;

    // Create new order with multiple flowers
    @Transactional
    public Orders createOrder(
            Orders order,
            List<Long> flowerIds,
            List<BigDecimal> quantities,
            Long farmerId) {

        // Validate submitted flower details
        if (flowerIds == null ||
                quantities == null ||
                flowerIds.isEmpty() ||
                flowerIds.size() != quantities.size()) {

            throw new RuntimeException("Invalid flower details");
        }

        // Prevent duplicate flower selections
        Set<Long> selectedFlowers = new HashSet<>(flowerIds);

        if (selectedFlowers.size() != flowerIds.size()) {
            throw new RuntimeException(
                    "A flower can only be selected once per order");
        }

        // Get farmer
        Farmer farmer = farmerRepository.findById(farmerId)
                .orElseThrow(() ->
                        new RuntimeException("Farmer not found"));

        order.setFarmer(farmer);
        order.setOrderStatus("PENDING");

        BigDecimal total = BigDecimal.ZERO;

        // Process each flower
        for (int i = 0; i < flowerIds.size(); i++) {

            Long flowerId = flowerIds.get(i);

            BigDecimal quantity = quantities.get(i);

            if (quantity == null ||
                    quantity.compareTo(BigDecimal.ZERO) <= 0) {

                throw new RuntimeException("Invalid quantity");
            }

            // Find flower
            Flowers flower = flowersRepository.findById(flowerId)
                    .orElseThrow(() ->
                            new RuntimeException("Flower not found"));

            // Verify flower belongs to logged-in farmer
            if (!flower.getFarmer().getFarmerId().equals(farmerId)) {
                throw new RuntimeException("Invalid flower selection");
            }

            // Find inventory
            Inventory inventory = inventoryRepository
                    .findByFlower_FlowerId(flowerId)
                    .orElseThrow(() ->
                            new RuntimeException("Inventory not found"));

            // Check available stock
            if (inventory.getQuantityAvailable().compareTo(quantity) < 0) {

                throw new RuntimeException(
                        "Insufficient stock for " + flower.getFlowerName());
            }

            // Deduct ordered quantity from inventory
            inventory.setQuantityAvailable(
                    inventory.getQuantityAvailable().subtract(quantity)
            );
            inventoryRepository.save(inventory);

            // Calculate subtotal
            BigDecimal price = flower.getPricePerUnit();

            BigDecimal subtotal = price.multiply(quantity);

            // Create order item
            OrderItems item = new OrderItems();

            item.setFlower(flower);
            item.setQuantity(quantity);
            item.setPricePerUnit(price);
            item.setSubtotal(subtotal);

            // Add item to order
            order.addOrderItem(item);

            // Add subtotal to total
            total = total.add(subtotal);
        }

        // Set final order amount
        order.setTotalAmount(total);

        // Save order and its items
        return ordersRepository.save(order);
    }

    // Get all orders
    public List<Orders> getAllOrders() {

        return ordersRepository.findAll();
    }

    // Get orders belonging to a farmer
    public List<Orders> getOrdersByFarmer(Long farmerId) {

        return ordersRepository.findByFarmer_FarmerId(farmerId);
    }

    // Get order by ID
    public Optional<Orders> getOrderById(Long id) {

        return ordersRepository.findById(id);
    }

    // Update order status
    @Transactional
    public Orders updateOrderStatus(Long id, String status) {

        Orders order = ordersRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("Order not found"));

        String normalizedStatus = status == null ? "" : status.trim().toUpperCase();

        if (normalizedStatus.equals("ACCEPTED")) {
            normalizedStatus = "PACKED";
        } else if (normalizedStatus.equals("PACKING")) {
            normalizedStatus = "PACKED";
        } else if (normalizedStatus.equals("READY")) {
            normalizedStatus = "SHIPPED";
        } else if (normalizedStatus.equals("COMPLETED")) {
            normalizedStatus = "DELIVERED";
        } else if (normalizedStatus.equals("REJECTED")) {
            normalizedStatus = "CANCELLED";
        }

        List<String> validStatuses = List.of(
                "PENDING",
                "PACKED",
                "SHIPPED",
                "DELIVERED",
                "CANCELLED"
        );

        if (!validStatuses.contains(normalizedStatus)) {
            throw new RuntimeException("Invalid order status");
        }

        order.setOrderStatus(normalizedStatus);

        return ordersRepository.save(order);
    }

    // Delete order
    @Transactional
    public void deleteOrder(Long id) {

        ordersRepository.deleteById(id);
    }
}