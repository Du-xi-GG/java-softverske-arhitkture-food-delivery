package com.example.isa_project.mappers;

import com.example.isa_project.entities.User;
import com.example.isa_project.models.RegisterUserModel;
import com.example.isa_project.models.UserModel;
import com.example.isa_project.models.UserPageModel;
import org.springframework.data.domain.Page;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.ArrayList;
import java.util.List;

public class UserMapper {

    public static User toEntity(UserModel model) {
        User user = new User();
        user.setUser_id(model.getUser_id() == 0 ? null : model.getUser_id());
        user.setFirstName(model.getFirstName());
        user.setLastName(model.getLastName());
        user.setEmail(model.getEmail());
        user.setAddress(model.getAddress());
        user.setContactNumber(model.getContactNumber());
        return user;
    }

    public static User toEntity(RegisterUserModel model, PasswordEncoder passwordEncoder) {
        User user = new User();
        user.setEmail(model.getEmail());
        user.setPassword(passwordEncoder.encode(model.getPassword()));
        return user;
    }

    public static UserModel toModel(User entity) {
        return UserModel.builder()
                .user_id(entity.getUser_id())
                .email(entity.getEmail())
                .firstName(entity.getFirstName())
                .lastName(entity.getLastName())
                .address(entity.getAddress())
                .contactNumber(entity.getContactNumber())
                .build();
    }

    public static List<UserModel> toModelList(List<User> entities) {
        var list = new ArrayList<UserModel>();
        for (var entity : entities) {
            list.add(toModel(entity));
        }
        return list;
    }

    public static UserPageModel toModelPagedList(Page<User> pageEntity) {
        return UserPageModel.builder()
                .users(toModelList(pageEntity.getContent()))
                .totalPages(pageEntity.getTotalPages())
                .totalElements(pageEntity.getTotalElements())
                .build();
    }
}
