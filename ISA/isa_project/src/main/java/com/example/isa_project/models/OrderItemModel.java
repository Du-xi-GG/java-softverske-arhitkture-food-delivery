package com.example.isa_project.models;


import lombok.Builder;
import lombok.Data;

import java.util.List;

@Data
@Builder
public class OrderItemModel {
    private Integer id;
    private  Integer order_id;
    private  Integer menu_item_id;
    private Integer quantity;
    private Integer subtotal;
    //private List<MenuModel> menu;
}
