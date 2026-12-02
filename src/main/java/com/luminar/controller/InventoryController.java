package com.luminar.controller;

import java.math.BigDecimal;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.luminar.service.InventoryService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/inventory")
public class InventoryController {

    @Autowired
    private InventoryService inventoryService;

    // View inventory
    @GetMapping
    public String viewInventory(
            HttpSession session,
            Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        model.addAttribute(
            "inventoryList",
            inventoryService.getInventoryByFarmer(farmerId)
        );

        return "inventory";
    }

    // Open stock update page
    @GetMapping("/update/{id}")
    public String showUpdateStockPage(
            @PathVariable Long id,
            HttpSession session,
            Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        var inventory = inventoryService.getInventoryById(id)
                .orElseThrow(() -> new RuntimeException("Inventory not found"));

        if (!inventory.getFlower().getFarmer().getFarmerId().equals(farmerId)) {
            return "redirect:/inventory";
        }

        model.addAttribute("inventory", inventory);

        return "update-stock";
    }

    // Update flower quantity
    @PostMapping("/update")
    public String updateInventory(
            @RequestParam Long inventoryId,
            @RequestParam BigDecimal quantity,
            HttpSession session) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        var inventory = inventoryService.getInventoryById(inventoryId)
                .orElseThrow(() -> new RuntimeException("Inventory not found"));

        if (!inventory.getFlower().getFarmer().getFarmerId().equals(farmerId)) {
            return "redirect:/inventory";
        }

        inventoryService.updateQuantity(inventory.getFlower().getFlowerId(), quantity);

        return "redirect:/inventory";
    }
}