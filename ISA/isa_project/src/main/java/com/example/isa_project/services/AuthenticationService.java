package com.example.isa_project.services;


import com.example.isa_project.exceptions.user.UserAlreadyExistException;
import com.example.isa_project.mappers.UserMapper;
import com.example.isa_project.models.LoginResponseModel;
import com.example.isa_project.models.LoginUserModel;
import com.example.isa_project.models.RegisterUserModel;
import com.example.isa_project.models.UserModel;
import com.example.isa_project.repositories.IUserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AuthenticationService {
    private final IUserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final AuthenticationManager authenticationManager;
    private final JwtService jwtService;

    public UserModel signup(RegisterUserModel model) {
        var user = UserMapper.toEntity(model, passwordEncoder);
        String pass = model.getPassword();

        var existingUser = userRepository.findByEmail(model.getEmail());

        if (existingUser.isPresent()) {
            throw new UserAlreadyExistException("User with email " + model.getEmail() + " already exists");
        }

        var savedUser = userRepository.save(user);

        return UserMapper.toModel(savedUser);

    }

    public LoginResponseModel authenticate(LoginUserModel model) {
        authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(
                        model.getEmail(),
                        model.getPassword()
                )
        );

        var authenticatedUser = userRepository.findByEmail(model.getEmail())
                .orElseThrow(() -> new UsernameNotFoundException("User with email " + model.getEmail() + " not found"));

        String jwtToken = jwtService.generateToken(authenticatedUser);

        LoginResponseModel loginResponse = new LoginResponseModel();
        loginResponse.setToken(jwtToken);


        return loginResponse;
    }
}
