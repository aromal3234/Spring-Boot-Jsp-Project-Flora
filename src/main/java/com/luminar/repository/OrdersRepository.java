package com.luminar.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import com.luminar.entity.Orders;

public interface OrdersRepository extends JpaRepository<Orders, Long> {

    List<Orders> findByFarmer_FarmerId(Long farmerId);

    List<Orders> findByFarmer_FarmerIdAndOrderStatus(
            Long farmerId, String orderStatus);
}