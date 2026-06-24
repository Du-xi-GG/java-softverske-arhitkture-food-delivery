package com.example.isa_project.mappers;

import com.example.isa_project.entities.Menu;
import com.example.isa_project.models.MenuModel;

import java.util.ArrayList;
import java.util.List;

public class MenuMapper {

    public static MenuModel toModel(Menu entity) {
        return MenuModel.builder()
                .name(entity.getName())
                .build();
    }

    public static List<MenuModel> toModelList(List<Menu> entities) {
        var list = new ArrayList<MenuModel>();

        for (var entity : entities) {
            list.add(toModel(entity));
        }

        return list;
    }
}
