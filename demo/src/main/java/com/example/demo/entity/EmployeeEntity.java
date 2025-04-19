package com.example.demo.entity;
import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Entity
@Table(name = "Employee")
@Data
@AllArgsConstructor
@NoArgsConstructor

public class EmployeeEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;

    private String name;
//    @Version
    @Version  // Enables optimistic locking
    private int version;
    @Version
    private LocalDate dateOfJoining;
    @JsonProperty("isActive")
    private boolean isActive;

}
