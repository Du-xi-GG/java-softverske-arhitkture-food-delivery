package com.example.isa_project.controllers;

import com.example.isa_project.entities.Restaurant;
import com.example.isa_project.repositories.IRestaurantRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("restaurant")
@RequiredArgsConstructor
@CrossOrigin("*")
public class RestaurantController {

    private final IRestaurantRepository restaurantRepository;

    @GetMapping("get-list")
    public List<Restaurant> getList() {
        return restaurantRepository.findAll();
    }

    @PostMapping("create")
    public Restaurant create(
            @RequestBody Restaurant restaurant
    ) {
        return restaurantRepository.save(restaurant);
    }
}
