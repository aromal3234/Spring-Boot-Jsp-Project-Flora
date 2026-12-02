package com.luminar.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import com.luminar.entity.OrderItems;

public interface OrderItemsRepository extends JpaRepository<OrderItems, Long> {

    List<OrderItems> findByOrder_OrderId(Long orderId);

    List<OrderItems> findByFlower_FlowerId(Long flowerId);
}