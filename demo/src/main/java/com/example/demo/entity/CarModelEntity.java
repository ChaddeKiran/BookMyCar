package com.example.demo.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "car_models")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CarModelEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "model_id")
    private Integer modelId;

    @Column(name = "category", length = 255)
    private String category;

    @Column(name = "fuel_type", length = 255)
    private String fuelType;

    @Column(name = "model_name", length = 255)
    private String modelName;

    @Column(name = "package_a")
    private Integer packageA;

    @Column(name = "package_b")
    private Integer packageB;

    @Column(name = "seats")
    private Integer seats;

    @Column(name = "transmission", length = 255)
    private String transmission;
}
