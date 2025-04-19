package com.example.demo.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.Arrays;
import java.util.Objects;
import java.util.Date;

@Entity
@Table(name = "cars", uniqueConstraints = {
    @UniqueConstraint(columnNames = "rc_no")
})
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CarEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "car_id")
    private Integer carId;

    @ManyToOne
    @JoinColumn(name = "model_id", nullable = false)
    private CarModelEntity carModel;

    @ManyToOne
    @JoinColumn(name = "host_id")
    private HostEntity host;

    @ManyToOne
    @JoinColumn(name = "fuel_id")
    private FuelTypeEntity fuelType;

    @Column(name = "mileage", nullable = false, precision = 5, scale = 2)
    private BigDecimal mileage;

    @Column(name = "price_per_hour", nullable = false, precision = 5, scale = 2)
    private BigDecimal pricePerHour;

    @Column(name = "color", length = 30)
    private String color;

    @Column(name = "rc_no", nullable = false, length = 20)
    private String rcNo;

    @Column(name = "reg_date")
    private java.sql.Date regDate;

    @Column(name = "insurance_type", length = 30)
    private String insuranceType;

    @Column(name = "insurance_exp_date")
    private java.sql.Date insuranceExpDate;

    @Column(name = "music_system")
    private Boolean musicSystem;

    @Column(name = "ac")
    private Boolean ac;

    @Lob
    @Column(name = "car_image")
    private byte[] carImage;

    @Column(name = "status", columnDefinition = "int default 0")
    private Integer status;

    @Lob
    @Column(name = "car_img")
    private byte[] carImg;

    // Note: Check constraint on status between 0 and 2 is not enforced by JPA
}
