package com.example.shipsync;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.security.servlet.SecurityAutoConfiguration;

// Security-a temporarily exclude panrom logic ezhutha
@SpringBootApplication(exclude = { SecurityAutoConfiguration.class }) 
public class ShipsyncApplication {

    public static void main(String[] args) {
        SpringApplication.run(ShipsyncApplication.class, args);
    }
}
