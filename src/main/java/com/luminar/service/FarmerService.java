package com.luminar.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.luminar.entity.Farmer;
import com.luminar.repository.FarmerRepository;

import java.util.List;
import java.util.Optional;

@Service
public class FarmerService {

    @Autowired
    private FarmerRepository farmerRepository;

    // Register farmer
    public Farmer registerFarmer(Farmer farmer) {

        if (farmerRepository.existsByEmail(farmer.getEmail())) {
            throw new RuntimeException("Email already registered");
        }

        return farmerRepository.save(farmer);
    }

    // Login farmer
    public Optional<Farmer> loginFarmer(String email, String password) {

        Optional<Farmer> farmer = farmerRepository.findByEmail(email);

        if (farmer.isPresent() &&
            farmer.get().getPassword().equals(password)) {

            return farmer;
        }

        return Optional.empty();
    }

    // Get all farmers
    public List<Farmer> getAllFarmers() {
        return farmerRepository.findAll();
    }

    // Get farmer by ID
    public Optional<Farmer> getFarmerById(Long id) {
        return farmerRepository.findById(id);
    }

    // Get farmer by email
    public Optional<Farmer> getFarmerByEmail(String email) {
        return farmerRepository.findByEmail(email);
    }

    // Delete farmer
    public void deleteFarmer(Long id) {
        farmerRepository.deleteById(id);
    }

    // Update farmer
    public Farmer updateFarmer(Farmer farmer) {
        return farmerRepository.save(farmer);
    }
}