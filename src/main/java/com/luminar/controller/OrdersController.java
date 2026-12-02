package com.luminar.controller;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.luminar.entity.Flowers;
import com.luminar.entity.Orders;
import com.luminar.service.FlowersService;
import com.luminar.service.OrdersService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/orders")
public class OrdersController {

    @Autowired
    private OrdersService ordersService;

    @Autowired
    private FlowersService flowersService;

    // View all orders
    @GetMapping
    public String viewOrders(HttpSession session, Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        model.addAttribute(
                "orders",
                ordersService.getOrdersByFarmer(farmerId)
        );

        return "orders";
    }

    // Open create order page
    @GetMapping("/add")
    public String addOrderPage(HttpSession session, Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        List<Flowers> flowers =
                flowersService.getFlowersByFarmer(farmerId);

        model.addAttribute("flowers", flowers);
        model.addAttribute("order", new Orders());

        return "add-order";
    }

    // Save new order
    @PostMapping("/save")
    public String saveOrder(
            @ModelAttribute Orders order,
            @RequestParam(required = false) List<Long> flowerIds,
            @RequestParam(required = false) List<BigDecimal> quantities,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        try {
            ordersService.createOrder(
                    order,
                    flowerIds,
                    quantities,
                    farmerId
            );
            return "redirect:/orders";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    e.getMessage()
            );
            return "redirect:/orders/add";
        }
    }

    // Open order details
    @GetMapping("/details/{id}")
    public String viewOrderDetails(
            @PathVariable Long id,
            HttpSession session,
            Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        Orders order = ordersService.getOrderById(id)
                .orElseThrow(() ->
                        new RuntimeException("Order not found"));

        if (!order.getFarmer().getFarmerId().equals(farmerId)) {
            return "redirect:/orders";
        }

        model.addAttribute("order", order);
        model.addAttribute("orderItems", order.getOrderItems());

        return "order-details";
    }

    // Open update order status page
    @GetMapping("/status/{id}")
    public String updateStatusPage(
            @PathVariable Long id,
            HttpSession session,
            Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        Orders order = ordersService.getOrderById(id)
                .orElseThrow(() ->
                        new RuntimeException("Order not found"));

        if (!order.getFarmer().getFarmerId().equals(farmerId)) {
            return "redirect:/orders";
        }

        model.addAttribute("order", order);

        return "update-order-status";
    }

    // Update order status
    @PostMapping("/status/{id}")
    public String updateStatus(
            @PathVariable Long id,
            @RequestParam String status,
            HttpSession session) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        Orders order = ordersService.getOrderById(id)
                .orElseThrow(() ->
                        new RuntimeException("Order not found"));

        if (!order.getFarmer().getFarmerId().equals(farmerId)) {
            return "redirect:/orders";
        }

        ordersService.updateOrderStatus(id, status);

        return "redirect:/orders";
    }

    // Delete order
    @PostMapping("/delete/{id}")
    public String deleteOrder(
            @PathVariable Long id,
            HttpSession session) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        Orders order = ordersService.getOrderById(id)
                .orElseThrow(() ->
                        new RuntimeException("Order not found"));

        if (!order.getFarmer().getFarmerId().equals(farmerId)) {
            return "redirect:/orders";
        }

        ordersService.deleteOrder(id);

        return "redirect:/orders";
    }
}