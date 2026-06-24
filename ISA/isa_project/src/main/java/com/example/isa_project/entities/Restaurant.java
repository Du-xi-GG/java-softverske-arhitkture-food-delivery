package com.example.isa_project.entities;

import jakarta.persistence.*;
import lombok.Data;


@Entity
@Table(name = "restaurant")
@Data
public class Restaurant {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "restaurant_id")
    private Integer id;

    @Column(name = "restaurant_name")
    private String restaurantName;

    @Column(name = "restaurant_address")
    private String restaurantAddress;

    @Column(name = "working_hours")
    private String workingHours;

    @Column(name = "rating")
    private String rating;

}
