package com.example.isa_project.models;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class RestaurantModel {

    private Integer restaurantId;

    private String restaurantName;

    private String restaurantAddress;

    private String workingHours;

    private String rating;
}