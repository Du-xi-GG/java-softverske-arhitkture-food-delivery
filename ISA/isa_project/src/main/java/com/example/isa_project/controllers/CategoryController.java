package com.example.isa_project.controllers;

import com.example.isa_project.mappers.CategoryMapper;
import com.example.isa_project.models.CategoryModel;
import com.example.isa_project.repositories.ICategoryRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("category")
@RequiredArgsConstructor
@CrossOrigin("*")
public class CategoryController {

    private final ICategoryRepository categoryRepository;

    @GetMapping("get-list")
    public List<CategoryModel> getList() {
        var list = categoryRepository.findAll();
        return CategoryMapper.toModelList(list);
    }

    @PostMapping("create")
    public Object create(@RequestBody com.example.isa_project.entities.Category category) {
        return categoryRepository.save(category);
    }
}