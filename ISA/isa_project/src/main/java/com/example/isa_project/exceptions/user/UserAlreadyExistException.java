package com.example.isa_project.exceptions.user;

import com.example.isa_project.exceptions.BaseException;

public class UserAlreadyExistException extends BaseException {
    public UserAlreadyExistException(String message) {
        super(message);
    }
}
