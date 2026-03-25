package com.crud.service;

import com.crud.model.User;

import java.util.List;

public interface UserService {
    void addUser(User user);

    User getUser(Long id);

    List<User> listUsers();

    void updateUser(User user);

    void deleteUser(Long id);
}
