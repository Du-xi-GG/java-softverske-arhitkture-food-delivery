package com.example.isa_project.models;


import com.example.isa_project.validator.ContactNumberConstraint;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class UserModel {
    private int user_id;
    @NotBlank
    private String firstName;
    private String lastName;
    @Email
    private String email;
    private String address;
    @ContactNumberConstraint
    private String contactNumber;
}
