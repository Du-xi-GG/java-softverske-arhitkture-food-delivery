package com.example.isa_project.mappers;

import com.example.isa_project.entities.OrderItem;
import com.example.isa_project.models.OrderItemModel;

import java.util.ArrayList;
import java.util.List;

public class OrderItemMapper {

    public static OrderItemModel toModel(OrderItem entity) {
        return OrderItemModel.builder()
                .id(entity.getId())
                .order_id(entity.getOrder_id())
                .menu_item_id(entity.getMenu_id())
                .quantity(entity.getQuantity())
                .build();
    }
    public static List<OrderItemModel> toModelList(List<OrderItem> entities){
        var list = new ArrayList<OrderItemModel>();
        for (var entity: entities){
            list.add(toModel(entity));
        }
        return list;
    }
}
