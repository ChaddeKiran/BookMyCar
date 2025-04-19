package com.example.demo.configuration;
import com.example.demo.DB;
import com.example.demo.DevDB;
import com.example.demo.ProdDB;
import org.modelmapper.ModelMapper;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class AppConfig {


    @Bean
    public DB getDBBean(){
        return new DevDB();  // Change to ProdDB() if needed
    }

    @Bean
    @ConditionalOnProperty(name = "project.mode", havingValue = "development" )
    public DB getDevDBBean(){    // loosely coupled
        return new DevDB();
    }

    @Bean
    @ConditionalOnProperty(name = "project.mode", havingValue = "production" )
    public DB getProdDBBean(){  // loosly coupled
        return new ProdDB();
    }

    @Bean
    public ModelMapper getModelMapper(){
        return new ModelMapper();
    }
}
