package com.example.shipsync.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.CrossOrigin;

@RestController
@CrossOrigin("*")
public class Controller {

    @GetMapping("/test")
    public String testServer() {
        return "Backend is running successfully!";
    }
}