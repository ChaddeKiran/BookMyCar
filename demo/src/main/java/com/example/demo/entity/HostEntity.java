package com.example.demo.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Entity
@Table(name = "hosts", uniqueConstraints = {
    @UniqueConstraint(columnNames = "email_id"),
    @UniqueConstraint(columnNames = "contact"),
    @UniqueConstraint(columnNames = "pancard_number"),
    @UniqueConstraint(columnNames = "adharcard_number")
})
@Data
@NoArgsConstructor
@AllArgsConstructor
public class HostEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "host_id")
    private Integer hostId;

    @ManyToOne
    @JoinColumn(name = "uid")
    private UserEntity user;

    @Column(name = "fname", nullable = false, length = 30)
    private String fname;

    @Column(name = "lname", nullable = false, length = 30)
    private String lname;

    @Column(name = "area_id")
    private Integer areaId;

    @Column(name = "email_id", nullable = false, length = 30)
    private String emailId;

    @Column(name = "contact", nullable = false, length = 15)
    private String contact;

    @Column(name = "dob")
    private LocalDate dob;

    @Column(name = "pancard_number", nullable = false, length = 20)
    private String pancardNumber;

    @Column(name = "adharcard_number", nullable = false, length = 20)
    private String adharcardNumber;

    @Column(name = "upi_id", nullable = false, length = 40)
    private String upiId;

    @Column(name = "reg_date")
    private LocalDate regDate;

    @Column(name = "address", columnDefinition = "text")
    private String address;
}
