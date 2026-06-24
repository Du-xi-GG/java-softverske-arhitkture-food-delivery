package com.example.isa_project.services;

import com.example.isa_project.models.MenuModel;
import com.example.isa_project.models.OrderItemModel;
import com.example.isa_project.models.UserModel;
import com.example.isa_project.models.UserPageModel;
import org.springframework.data.domain.PageRequest;

import java.util.List;

public interface IUserService {
    List<UserModel> findAll();
    UserPageModel findPagedList(PageRequest pageRequest);
    UserModel create(UserModel model);
    UserModel update(UserModel model);
    List<OrderItemModel> findOrderItemAll();
}
