package com.example.isa_project.repositories;

import com.example.isa_project.entities.Menu;
import org.springframework.data.jpa.repository.JpaRepository;

public interface IMenuRepository extends JpaRepository<Menu, Integer> {
}
