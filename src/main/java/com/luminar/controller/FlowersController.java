package com.luminar.controller;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.luminar.entity.Flowers;
import com.luminar.service.FarmerService;
import com.luminar.service.FlowersService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/flowers")
public class FlowersController {

    @Autowired
    private FlowersService flowersService;

    @Autowired
    private FarmerService farmerService;

    // View all flowers belonging to logged-in farmer
    @GetMapping
    public String viewFlowers(HttpSession session, Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        model.addAttribute(
            "flowers",
            flowersService.getFlowersByFarmer(farmerId)
        );

        return "flowers";
    }

    // Open add flower page
    @GetMapping("/add")
    public String showAddFlowerPage(HttpSession session, Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        List<Flowers> flowers =
                flowersService.getFlowersByFarmer(farmerId);

        model.addAttribute("flowers", flowers);

        return "add-flower";
    }

    // Save flower
    @PostMapping("/save")
    public String saveFlower(
            @ModelAttribute Flowers flower,
            @RequestParam BigDecimal initialStock,
            HttpSession session) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        flower.setFarmer(
                farmerService.getFarmerById(farmerId)
                        .orElseThrow(() -> new RuntimeException("Farmer not found"))
        );
        flowersService.addFlower(flower, initialStock);

        return "redirect:/flowers";
    }

    // Open edit page
    @GetMapping("/edit/{id}")
    public String editFlower(
            @PathVariable Long id,
            HttpSession session,
            Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        Flowers flower = flowersService.getFlowerById(id)
                .orElseThrow(() -> new RuntimeException("Flower not found"));

        if (!flower.getFarmer().getFarmerId().equals(farmerId)) {
            return "redirect:/flowers";
        }

        model.addAttribute("flower", flower);

        return "edit-flower";
    }

    // Update flower
    @PostMapping("/update/{id}")
    public String updateFlower(
            @PathVariable Long id,
            @ModelAttribute Flowers updatedFlower,
            HttpSession session) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        Flowers existing = flowersService.getFlowerById(id)
                .orElseThrow(() -> new RuntimeException("Flower not found"));

        if (!existing.getFarmer().getFarmerId().equals(farmerId)) {
            return "redirect:/flowers";
        }

        flowersService.updateFlower(id, updatedFlower);

        return "redirect:/flowers";
    }

    // Delete flower
    @GetMapping("/delete/{id}")
    public String deleteFlower(
            @PathVariable Long id,
            HttpSession session) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        Flowers flower = flowersService.getFlowerById(id)
                .orElseThrow(() -> new RuntimeException("Flower not found"));

        if (!flower.getFarmer().getFarmerId().equals(farmerId)) {
            return "redirect:/flowers";
        }

        flowersService.deleteFlower(id);

        return "redirect:/flowers";
    }
}