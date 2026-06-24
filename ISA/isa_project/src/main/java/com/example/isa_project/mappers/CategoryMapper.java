package com.example.isa_project.mappers;

import com.example.isa_project.entities.Category;
import com.example.isa_project.models.CategoryModel;

import java.util.List;
import java.util.stream.Collectors;

public class CategoryMapper {

    public static CategoryModel toModel(Category entity) {
        if (entity == null) return null;

        return CategoryModel.builder()
                .id(entity.getId())
                .name(entity.getName())
                .build();
    }

    public static List<CategoryModel> toModelList(List<Category> entities) {
        if (entities == null) return List.of();

        return entities.stream()
                .map(CategoryMapper::toModel)
                .collect(Collectors.toList());
    }
}