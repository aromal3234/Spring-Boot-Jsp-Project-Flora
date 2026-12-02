package com.luminar.controller;

import java.math.BigDecimal;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.luminar.entity.Farmer;
import com.luminar.entity.Inventory;
import com.luminar.entity.Orders;
import com.luminar.service.FarmerService;
import com.luminar.service.FlowersService;
import com.luminar.service.InventoryService;
import com.luminar.service.OrdersService;

import jakarta.servlet.http.HttpSession;

@Controller
public class FarmerController {

    @Autowired
    private FarmerService farmerService;

    @Autowired
    private FlowersService flowersService;

    @Autowired
    private InventoryService inventoryService;

    @Autowired
    private OrdersService ordersService;

    // Open login page
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    // Open registration page
    @GetMapping("/register")
    public String registerPage(Model model) {
        model.addAttribute("farmer", new Farmer());
        return "register";
    }

    // Register farmer
    @PostMapping("/register")
    public String registerFarmer(
            @ModelAttribute Farmer farmer,
            Model model) {

        try {
            farmerService.registerFarmer(farmer);
            return "redirect:/login";

        } catch (RuntimeException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("farmer", farmer);
            return "register";
        }
    }

    // Login farmer
    @PostMapping("/login")
    public String loginFarmer(
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session,
            Model model) {

        Optional<Farmer> farmer =
                farmerService.loginFarmer(email, password);

        if (farmer.isPresent()) {

            session.setAttribute(
                "farmerId",
                farmer.get().getFarmerId()
            );

            session.setAttribute(
                "farmerName",
                farmer.get().getFarmerName()
            );

            return "redirect:/dashboard";
        }

        model.addAttribute("error", "Invalid email or password");
        return "login";
    }

    // Dashboard
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {

        if (session.getAttribute("farmerId") == null) {
            return "redirect:/login";
        }

        Long farmerId = (Long) session.getAttribute("farmerId");

        List<com.luminar.entity.Flowers> flowers =
                flowersService.getFlowersByFarmer(farmerId);
        List<Inventory> inventoryList =
                inventoryService.getInventoryByFarmer(farmerId);
        List<Orders> orders =
                ordersService.getOrdersByFarmer(farmerId);

        BigDecimal availableStock = inventoryList.stream()
                .map(Inventory::getQuantityAvailable)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        long pendingOrders = orders.stream()
                .filter(order -> "PENDING".equalsIgnoreCase(order.getOrderStatus()))
                .count();

        List<Orders> recentOrders = orders.stream()
                .sorted(Comparator.comparing(Orders::getOrderDate, Comparator.nullsLast(Comparator.reverseOrder())))
                .limit(5)
                .collect(Collectors.toList());

        model.addAttribute("farmerName", session.getAttribute("farmerName"));
        model.addAttribute("totalFlowers", flowers.size());
        model.addAttribute("availableStock", availableStock);
        model.addAttribute("totalOrders", orders.size());
        model.addAttribute("pendingOrders", pendingOrders);
        model.addAttribute("recentOrders", recentOrders);

        return "dashboard";
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/login";
    }
    @GetMapping("/change-password")
    public String showChangePasswordPage(HttpSession session) {
        if (session.getAttribute("farmerId") == null) {
            return "redirect:/login";
        }

        return "changepassword";
    }

    @PostMapping("/change-password")
    public String changePassword(
            @RequestParam String currentPassword,
            @RequestParam String newPassword,
            @RequestParam String confirmPassword,
            HttpSession session,
            Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        Farmer farmer = farmerService.getFarmerById(farmerId)
                .orElseThrow(() -> new RuntimeException("Farmer not found"));

        if (!farmer.getPassword().equals(currentPassword)) {
            model.addAttribute("error", "Current password is incorrect");
            return "changepassword";
        }

        if (!newPassword.equals(confirmPassword)) {
            model.addAttribute("error", "New passwords do not match");
            return "changepassword";
        }

        farmer.setPassword(newPassword);
        farmerService.updateFarmer(farmer);

        model.addAttribute("success", "Password changed successfully");
        return "changepassword";
    }

    // Profile page
    @GetMapping("/profile")
    public String profilePage(HttpSession session, Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        Farmer farmer = farmerService.getFarmerById(farmerId)
                .orElseThrow(() -> new RuntimeException("Farmer not found"));

        model.addAttribute("farmer", farmer);
        return "profile";
    }

    // Edit profile page
    @GetMapping("/profile/edit")
    public String editProfilePage(HttpSession session, Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        Farmer farmer = farmerService.getFarmerById(farmerId)
                .orElseThrow(() -> new RuntimeException("Farmer not found"));

        model.addAttribute("farmer", farmer);
        return "edit-profile";
    }

    // Update profile
    @PostMapping("/profile/update")
    public String updateProfile(
            @RequestParam String name,
            @RequestParam String email,
            @RequestParam String phone,
            @RequestParam(required = false) String farmName,
            @RequestParam(required = false) String location,
            HttpSession session,
            Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        Farmer farmer = farmerService.getFarmerById(farmerId)
                .orElseThrow(() -> new RuntimeException("Farmer not found"));

        farmer.setFarmerName(name);
        farmer.setEmail(email);
        farmer.setPhone(phone);
        farmer.setFarmName(farmName);
        farmer.setAddress(location);

        farmerService.updateFarmer(farmer);

        session.setAttribute("farmerName", farmer.getFarmerName());
        return "redirect:/profile";
    }

    @GetMapping("/")
    public String home(HttpSession session) {
        if (session.getAttribute("farmerId") != null) {
            return "redirect:/dashboard";
        }
        return "redirect:/login";
    }

    @GetMapping("/forgot-password")
    public String forgotPasswordPage() {
        return "forgot-password";
    }

    @PostMapping("/forgot-password")
    public String forgotPassword(@RequestParam String email, Model model) {
        Optional<Farmer> farmer = farmerService.getFarmerByEmail(email.trim());

        if (farmer.isPresent()) {
            model.addAttribute("success", "Password reset instructions will be sent to the registered email.");
        } else {
            model.addAttribute("error", "No account found for this email address.");
        }

        return "forgot-password";
    }

}