package com.carrental.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Car {
    private int id;
    private String name;
    private String model;
    private String brand;
    private BigDecimal pricePerDay;
    private String fuelType;
    private String transmission;
    private String type;
    private String imagePath;
    private String status;
    private Timestamp createdAt;

    public Car() {
    }

    public Car(int id, String name, String model, String brand, BigDecimal pricePerDay, String fuelType,
            String transmission, String type, String imagePath, String status, Timestamp createdAt) {
        this.id = id;
        this.name = name;
        this.model = model;
        this.brand = brand;
        this.pricePerDay = pricePerDay;
        this.fuelType = fuelType;
        this.transmission = transmission;
        this.type = type;
        this.imagePath = imagePath;
        this.status = status;
        this.createdAt = createdAt;
    }

    public Car(String name, String model, String brand, BigDecimal pricePerDay, String fuelType, String transmission,
            String type, String imagePath, String status) {
        this.name = name;
        this.model = model;
        this.brand = brand;
        this.pricePerDay = pricePerDay;
        this.fuelType = fuelType;
        this.transmission = transmission;
        this.type = type;
        this.imagePath = imagePath;
        this.status = status;
    }

    // Getters and Setters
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

    public String getModel() {
        return model;
    }

    public void setModel(String model) {
        this.model = model;
    }

    public String getBrand() {
        return brand;
    }

    public void setBrand(String brand) {
        this.brand = brand;
    }

    public BigDecimal getPricePerDay() {
        return pricePerDay;
    }

    public void setPricePerDay(BigDecimal pricePerDay) {
        this.pricePerDay = pricePerDay;
    }

    public String getFuelType() {
        return fuelType;
    }

    public void setFuelType(String fuelType) {
        this.fuelType = fuelType;
    }

    public String getTransmission() {
        return transmission;
    }

    public void setTransmission(String transmission) {
        this.transmission = transmission;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
