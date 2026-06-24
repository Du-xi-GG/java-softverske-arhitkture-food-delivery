package com.example.isa_project.entities;

import com.fasterxml.jackson.annotation.JsonBackReference;
import jakarta.persistence.*;
import lombok.Data;

import java.util.List;

@Entity
@Table(name = "order_item")
@Data
public class OrderItem {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    @Column(name = "order_id")
    private Integer order_id;
    @Column(name = "menu_item_id")
    private Integer menu_id;
    @Column(name = "quantity")
    private Integer quantity;
    //@OneToMany(mappedBy = "menuId")
    //private List<Menu> menu;
}
