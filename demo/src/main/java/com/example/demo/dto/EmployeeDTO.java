// pojo class
package com.example.demo.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
@Data           // Lombok library annotation helps to automatically generate constructor, getter(), setter()
@AllArgsConstructor // from Lombok
@NoArgsConstructor  // from Lombok

public class EmployeeDTO {

   private long id;
    private String name;
    private LocalDate dateOfJoining;

    private boolean isActive;

}

//  No need to write if we are using Lombok
//
//    public long getId() {
//        return id;
//    }
//
//    public void setId(long id) {
//        this.id = id;
//    }
//
//    public String getName() {
//        return name;
//    }
//
//    public void setName(String name) {
//        this.name = name;
//    }
//
//    public LocalDate getDateOfJoining() {
//        return dateOfJoining;
//    }
//
//    public void setDateOfJoining(LocalDate dateOfJoining) {
//        this.dateOfJoining = dateOfJoining;
//    }
//
//    public boolean isActive() {
//        return isActive;
//    }
//
//    public void setActive(boolean active) {
//        isActive = active;
//    }
//
//    public EmployeeDTO(long id, String name, LocalDate dateOfJoining, boolean isActive) {
//        this.id = id;
//        this.name = name;
//        this.dateOfJoining = dateOfJoining;
//        this.isActive = isActive;
//    }

