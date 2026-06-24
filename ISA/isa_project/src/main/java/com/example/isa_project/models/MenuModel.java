package com.example.isa_project.models;


import lombok.Builder;
import lombok.Data;

import java.math.BigDecimal;

@Data
@Builder
public class MenuModel {
    private String name;
    private BigDecimal price;
}
