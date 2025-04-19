package com.example.demo.services;

import com.example.demo.controller.EmployeeController;
import com.example.demo.dto.EmployeeDTO;
import com.example.demo.entity.EmployeeEntity;
import com.example.demo.repository.EmployeeRepository;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class EmployeeService {
  // from EmployeeRepository to get data to send EmployeeDTO

//  @Autowired : allows developer to change the value of employeeRepository in future it is not a good practice

    final EmployeeRepository employeeRepository;      // dependencies injuction using constructor
    final ModelMapper modelMapper;
    public EmployeeService(EmployeeRepository employeeRepository, ModelMapper modelMapper) {     // constructor injection
        this.employeeRepository = employeeRepository;
        this.modelMapper = modelMapper;
    }


    public EmployeeDTO getEmployeeById(Long id){
        EmployeeEntity employeeEntity = employeeRepository.getById(id);
        return new EmployeeDTO(employeeEntity.getId(), employeeEntity.getName(), employeeEntity.getDateOfJoining(), employeeEntity.isActive());
//        return modelMapper.map(employeeEntity, EmployeeDTO.class);
    }

  public EmployeeDTO createEmployee(EmployeeDTO employeeDTO) {
      // To store the data in entity i need to convert employeeDTO data -->  employeeEntity
      // we can go with above approach or we can go with advanced technique
      // modelMapper  : used to convert data or map from one form to another
      EmployeeEntity employeeEntity =  modelMapper.map(employeeDTO, EmployeeEntity.class);   // tightcoupling
//      employeeRepository.save(employeeEntity)  save data in database and return employeeEntity object
      employeeRepository.save(employeeEntity)      ;
      return modelMapper.map(employeeEntity, EmployeeDTO.class);
  }
}
