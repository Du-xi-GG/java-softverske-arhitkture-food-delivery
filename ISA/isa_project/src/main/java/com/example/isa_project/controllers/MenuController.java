package com.example.isa_project.controllers;

import com.example.isa_project.entities.Menu;
import com.example.isa_project.repositories.IMenuRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("menu")
@RequiredArgsConstructor
@CrossOrigin("*")
public class MenuController {

    private final IMenuRepository menuRepository;

    @GetMapping("get-list")
    public List<Menu> getList() {
        return menuRepository.findAll();
    }
}
