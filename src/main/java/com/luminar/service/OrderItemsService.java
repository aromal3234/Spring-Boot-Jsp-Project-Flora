
package com.luminar.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.luminar.entity.OrderItems;
import com.luminar.repository.OrderItemsRepository;

@Service
public class OrderItemsService {

    @Autowired
    private OrderItemsRepository orderItemsRepository;

    // Add order item
    public OrderItems addOrderItem(OrderItems item) {
        return orderItemsRepository.save(item);
    }

    // Get items by order
    public List<OrderItems> getItemsByOrder(Long orderId) {
        return orderItemsRepository.findByOrder_OrderId(orderId);
    }

    // Get items by flower
    public List<OrderItems> getItemsByFlower(Long flowerId) {
        return orderItemsRepository.findByFlower_FlowerId(flowerId);
    }

    // Delete order item
    public void deleteOrderItem(Long id) {
        orderItemsRepository.deleteById(id);
    }
}
