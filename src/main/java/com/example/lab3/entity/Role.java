package com.example.lab3.entity;


import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Data
@Table(name = "Roles")
public class Role {
    @Id
    private String id;
    private String name;
    @OneToMany(mappedBy = "role")
    private List<UserRole> userRoles;
}
