package com.example.demo.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "fuel_types", uniqueConstraints = {
    @UniqueConstraint(columnNames = "fuel_type")
})
@Data
@NoArgsConstructor
@AllArgsConstructor
public class FuelTypeEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "fuel_id")
    private Integer fuelId;

    @Column(name = "fuel_type", nullable = false, length = 10)
    private String fuelType;
}
