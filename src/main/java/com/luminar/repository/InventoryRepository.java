
package com.luminar.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.luminar.entity.Inventory;

public interface InventoryRepository
        extends JpaRepository<Inventory, Long> {

    Optional<Inventory> findByFlower_FlowerId(Long flowerId);

    @Query("SELECT i FROM Inventory i WHERE i.quantityAvailable <= i.reorderLevel")
    List<Inventory> findLowStock();
    List<Inventory> findByFlower_Farmer_FarmerId(Long farmerId);
}
