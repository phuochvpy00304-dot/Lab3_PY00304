package com.example.lab3.dao;

import com.example.lab3.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserDAO extends JpaRepository<User, String>{
}

