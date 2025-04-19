package com.example.demo.controller;

import com.example.demo.dto.EmployeeDTO;
import com.example.demo.services.EmployeeService;
import jakarta.websocket.server.PathParam;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;

//@Controller   // Not Working
@RestController
@RequestMapping(path = "/employee")
public class EmployeeController {

    private final EmployeeService employeeService;

    public EmployeeController(EmployeeService employeeService) {
        this.employeeService = employeeService;
    }


    @GetMapping(path = "/{id}")
    public EmployeeDTO getEmployeeById(@PathVariable("id") Long employee_id){
        return employeeService.getEmployeeById(employee_id);
    }

//    @PostMapping   //(path = "/create_employee/{id}")
//    public EmployeeDTO createEmployees(@PathVariable("id") Long employee_id ){
//       return new EmployeeDTO(employee_id,"Kiran Chadde", LocalDate.of(2024,02,06),true);
//    }

//    @GetMapping(path = "/add_employee")
//    public void createEmployee(@PathParam("name") String employeeName, @PathParam("date") LocalDate localDate, @PathParam("isactive") boolean isActive ){
//          employeeService.createEmployee(employeeName,localDate,isActive);
////        return "Hi " + name+" your salary = "+salary .toString();
//    }
    @PostMapping
    public EmployeeDTO createEmployee(@RequestBody EmployeeDTO employeeDTO){
        return employeeService.createEmployee(employeeDTO);
//        return employeeDTO;
//        return "Hi ";
    }


}
