package com.example.demo.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Entity
@Table(name = "customers", uniqueConstraints = {
    @UniqueConstraint(columnNames = "license_no"),
    @UniqueConstraint(columnNames = "contact"),
    @UniqueConstraint(columnNames = "pancard_no"),
    @UniqueConstraint(columnNames = "adhar_card")
})
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CustomerEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "customer_id")
    private Integer customerId;

    @Column(name = "fname", nullable = false, length = 30)
    private String fname;

    @Column(name = "lname", nullable = false, length = 30)
    private String lname;

    @Column(name = "license_no", nullable = false, length = 20)
    private String licenseNo;

    @Column(name = "contact", nullable = false, length = 15)
    private String contact;

    @Column(name = "emergency_contact", nullable = false, length = 15)
    private String emergencyContact;

    @Column(name = "dob", nullable = false)
    private LocalDate dob;

    @Column(name = "reg_date")
    private LocalDate regDate;

    @Column(name = "pancard_no", nullable = false, length = 20)
    private String pancardNo;

    @Column(name = "adhar_card", nullable = false, length = 20)
    private String adharCard;

    @ManyToOne
    @JoinColumn(name = "uid")
    private UserEntity user;

    @Column(name = "area_id")
    private Integer areaId;

    @Column(name = "address", columnDefinition = "text")
    private String address;

    @Column(name = "email_id", length = 45)
    private String emailId;
}
