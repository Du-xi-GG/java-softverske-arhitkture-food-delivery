package com.example.isa_project.services;

import com.example.isa_project.mappers.OrderItemMapper;
import com.example.isa_project.mappers.UserMapper;
import com.example.isa_project.models.OrderItemModel;
import com.example.isa_project.models.UserModel;
import com.example.isa_project.models.UserPageModel;
import com.example.isa_project.repositories.IOrderItemRepository;
import com.example.isa_project.repositories.IUserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class UserService implements IUserService {
    private final IUserRepository userRepository;
    private final IOrderItemRepository orderItemRepository;

    @Override
    public List<UserModel> findAll() {
        var result = userRepository.findAll();
        return UserMapper.toModelList(result);
    }

    @Override
    public UserPageModel findPagedList(PageRequest pageRequest) {
        var result = userRepository.findAll(pageRequest);
        return UserMapper.toModelPagedList(result);
    }

    @Override
    public UserModel create(UserModel model) {
        var entity = UserMapper.toEntity(model);
        return UserMapper.toModel(userRepository.save(UserMapper.toEntity(model)));
    }

    @Override
    public UserModel update(UserModel model) {
        var entity = UserMapper.toEntity(model);

        var result = userRepository.save(entity);

        return UserMapper.toModel(result);
    }

    @Override
    public List<OrderItemModel> findOrderItemAll() {
        var result = orderItemRepository.findAll();
        return OrderItemMapper.toModelList(result);
    }

}
