package com.example.demo.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "packages", uniqueConstraints = {
    @UniqueConstraint(columnNames = "hours")
})
@Data
@NoArgsConstructor
@AllArgsConstructor
public class PackageEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "package_id")
    private Integer packageId;

    @Column(name = "hours", nullable = false)
    private Integer hours;

    @Column(name = "kilometers", nullable = false)
    private Integer kilometers;
}
