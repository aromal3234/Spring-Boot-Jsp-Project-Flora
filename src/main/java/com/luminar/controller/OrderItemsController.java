
package com.luminar.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.luminar.service.OrderItemsService;
import com.luminar.service.OrdersService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/order-items")
public class OrderItemsController {

    @Autowired
    private OrderItemsService orderItemsService;

    @Autowired
    private OrdersService ordersService;

    // View items in an order
    @GetMapping("/{orderId}")
    public String viewOrderItems(
            @PathVariable Long orderId,
            HttpSession session,
            Model model) {

        Long farmerId = (Long) session.getAttribute("farmerId");

        if (farmerId == null) {
            return "redirect:/login";
        }

        var order = ordersService.getOrderById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found"));

        if (!order.getFarmer().getFarmerId().equals(farmerId)) {
            return "redirect:/orders";
        }

        model.addAttribute(
            "orderItems",
            orderItemsService.getItemsByOrder(orderId)
        );

        model.addAttribute("order", order);

        return "order-items";
    }
}
