package com.example.isa_project.mappers;

import com.example.isa_project.entities.Restaurant;
import com.example.isa_project.models.RestaurantModel;

import java.util.ArrayList;
import java.util.List;

public class RestaurantMapper {

    public static RestaurantModel toModel(Restaurant entity) {
        return RestaurantModel.builder()
                .restaurantId(entity.getId())
                .restaurantName(entity.getRestaurantName())
                .restaurantAddress(entity.getRestaurantAddress())
                .workingHours(entity.getWorkingHours())
                .rating(entity.getRating())
                .build();
    }

    public static List<RestaurantModel> toModelList(List<Restaurant> entities) {

        var list = new ArrayList<RestaurantModel>();

        for (var entity : entities) {
            list.add(toModel(entity));
        }

        return list;
    }
}
