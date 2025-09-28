package com.javatpoint.beans;

import javax.validation.constraints.*;
import org.springframework.web.multipart.MultipartFile;

public class Emp {
    private int id;
    
    @NotBlank(message = "Name is required")
    @Size(min = 2, max = 50, message = "Name must be 2-50 characters")
    private String name;
    
    @NotNull(message = "Salary is required")
    @Min(value = 100, message = "Salary must be at least 100")
    @Max(value = 100000, message = "Salary must be less than 100,000")
    private Double salary;
    
    @NotNull(message = "Photo is required")
    private MultipartFile file;
    
    private String fileName;

    // Getters and setters remain the same
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Double getSalary() {
        return salary;
    }

    public void setSalary(Double salary) {
        this.salary = salary;
    }

    public MultipartFile getFile() {
        return file;
    }

    public void setFile(MultipartFile file) {
        this.file = file;
    }

    public String getFileName() {
        return fileName;
    }

    public void setFileName(String fileName) {
        this.fileName = fileName;
    }
}