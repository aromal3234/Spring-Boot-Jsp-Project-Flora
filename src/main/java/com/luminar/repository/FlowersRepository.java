package com.luminar.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import com.luminar.entity.Flowers;

public interface FlowersRepository extends JpaRepository<Flowers, Long> {

    List<Flowers> findByFarmer_FarmerId(Long farmerId);

    List<Flowers> findByFlowerNameContainingIgnoreCase(String flowerName);

    List<Flowers> findByFarmer_FarmerIdAndFlowerNameContainingIgnoreCase(
            Long farmerId, String flowerName);
}