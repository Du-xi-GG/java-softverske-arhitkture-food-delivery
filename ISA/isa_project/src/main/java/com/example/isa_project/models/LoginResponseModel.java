package com.example.isa_project.models;

import lombok.Data;

@Data
public class LoginResponseModel {
    private String token;
    private long expiresIn;
}
